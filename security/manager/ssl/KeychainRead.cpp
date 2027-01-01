/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

#include "KeychainRead.h"

#include <utility>

#include "mozilla/AppShutdown.h"
#include "mozilla/Monitor.h"
#include "mozilla/RefPtr.h"
#include "mozilla/TimeStamp.h"
#include "nsISupportsImpl.h"
#include "nsThreadUtils.h"
#include "prthread.h"

using namespace mozilla;

namespace {

const double kLimitMs = 3000;
const double kShutdownCheckMs = 100;

class KeychainRead final {
 public:
  NS_INLINE_DECL_THREADSAFE_REFCOUNTING(KeychainRead)

  explicit KeychainRead(std::function<void()>&& aRead)
      : mRead(std::move(aRead)), mMonitor("KeychainRead::mMonitor") {}

  void Run() {
    mRead();
    mRead = nullptr;
    MonitorAutoLock lock(mMonitor);
    mDone = true;
    lock.NotifyAll();
  }

  bool WaitUntilDone() {
    const TimeStamp deadline =
        TimeStamp::Now() + TimeDuration::FromMilliseconds(kLimitMs);
    MonitorAutoLock lock(mMonitor);
    while (!mDone && TimeStamp::Now() < deadline &&
           !AppShutdown::IsInOrBeyond(ShutdownPhase::AppShutdownConfirmed)) {
      lock.Wait(TimeDuration::FromMilliseconds(kShutdownCheckMs));
    }
    return mDone;
  }

 private:
  ~KeychainRead() = default;

  std::function<void()> mRead;
  Monitor mMonitor;
  bool mDone MOZ_GUARDED_BY(mMonitor) = false;
};

void RunOnThread(void* aArg) {
  NS_SetCurrentThreadName("KeychainRead");
  RefPtr<KeychainRead> read = dont_AddRef(static_cast<KeychainRead*>(aArg));
  read->Run();
}

}  // namespace

bool RunKeychainRead(std::function<void()>&& aRead) {
  RefPtr<KeychainRead> read = new KeychainRead(std::move(aRead));
  // Not an nsThread: those are joined at shutdown, and macOS may never answer.
  KeychainRead* arg = do_AddRef(read).take();
  if (!PR_CreateThread(PR_SYSTEM_THREAD, RunOnThread, arg, PR_PRIORITY_NORMAL,
                       PR_GLOBAL_THREAD, PR_UNJOINABLE_THREAD, 0)) {
    RefPtr<KeychainRead> unused = dont_AddRef(arg);
    return false;
  }
  return read->WaitUntilDone();
}
