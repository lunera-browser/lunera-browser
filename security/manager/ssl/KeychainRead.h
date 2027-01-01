/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

#ifndef KeychainRead_h
#define KeychainRead_h

#include <functional>

// Runs aRead on a thread of its own and waits a limited time for it, less if
// the browser is shutting down. Returns true if aRead has finished. Otherwise
// aRead keeps running, so it must own everything it uses.
bool RunKeychainRead(std::function<void()>&& aRead);

#endif  // KeychainRead_h
