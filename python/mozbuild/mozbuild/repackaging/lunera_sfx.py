# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

"""Writes the current Lunera version into the prebuilt self-extractor stub."""

import contextlib
import os
import re
import shutil
import struct
import sys
import tempfile

RT_VERSION = 16
LANG_EN_US = 0x0409
CODEPAGE_UNICODE = 1200


def lunera_version(topsrcdir):
    path = os.path.join(topsrcdir, "browser", "app", "profile", "firefox.js")
    with open(path, encoding="utf-8") as fh:
        match = re.search(
            r'^pref\("lunera\.version", "(\d+(?:\.\d+){1,3})"\);', fh.read(), re.M
        )
    if not match:
        raise Exception("lunera.version not found in %s" % path)
    return match.group(1)


def _pad(data):
    return data + b"\0" * (-len(data) % 4)


def _block(key, value=b"", value_length=0, is_text=1, children=()):
    head = _pad(b"\0" * 6 + key.encode("utf-16-le") + b"\0\0")
    body = head + value
    for child in children:
        body = _pad(body) + child
    return struct.pack("<HHH", len(body), value_length, is_text) + body[6:]


def version_resource(version):
    numbers = [int(n) for n in version.split(".")]
    numbers += [0] * (4 - len(numbers))
    high = numbers[0] << 16 | numbers[1]
    low = numbers[2] << 16 | numbers[3]
    fixed = struct.pack(
        "<13I",
        0xFEEF04BD,
        0x00010000,
        high,
        low,
        high,
        low,
        0x3F,
        0,
        0x00040004,
        1,
        0,
        0,
        0,
    )
    strings = [
        _block(key, (text + "\0").encode("utf-16-le"), len(text) + 1)
        for key, text in (
            ("CompanyName", "Lunera"),
            ("FileDescription", "Lunera Browser Setup"),
            ("FileVersion", version),
            ("LegalCopyright", "Lunera"),
            ("ProductName", "Lunera Browser"),
            ("ProductVersion", version),
        )
    ]
    translation = struct.pack("<HH", LANG_EN_US, CODEPAGE_UNICODE)
    return _block(
        "VS_VERSION_INFO",
        fixed,
        len(fixed),
        0,
        [
            _block(
                "StringFileInfo",
                children=[_block("040904b0", children=strings)],
            ),
            _block(
                "VarFileInfo",
                children=[_block("Translation", translation, len(translation), 0)],
            ),
        ],
    )


def _update_resource(path, data):
    import ctypes
    from ctypes import wintypes

    kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel32.BeginUpdateResourceW.argtypes = [wintypes.LPCWSTR, wintypes.BOOL]
    kernel32.BeginUpdateResourceW.restype = wintypes.HANDLE
    kernel32.UpdateResourceW.argtypes = [
        wintypes.HANDLE,
        ctypes.c_void_p,
        ctypes.c_void_p,
        wintypes.WORD,
        ctypes.c_char_p,
        wintypes.DWORD,
    ]
    kernel32.UpdateResourceW.restype = wintypes.BOOL
    kernel32.EndUpdateResourceW.argtypes = [wintypes.HANDLE, wintypes.BOOL]
    kernel32.EndUpdateResourceW.restype = wintypes.BOOL

    handle = kernel32.BeginUpdateResourceW(path, False)
    if not handle:
        raise ctypes.WinError(ctypes.get_last_error())
    if not kernel32.UpdateResourceW(
        handle, RT_VERSION, 1, LANG_EN_US, data, len(data)
    ):
        error = ctypes.get_last_error()
        kernel32.EndUpdateResourceW(handle, True)
        raise ctypes.WinError(error)
    if not kernel32.EndUpdateResourceW(handle, False):
        raise ctypes.WinError(ctypes.get_last_error())


@contextlib.contextmanager
def stamped_sfx(topsrcdir, sfx_package):
    folder = os.path.basename(os.path.dirname(os.path.abspath(sfx_package)))
    if folder != "lumen":
        yield sfx_package
        return
    if sys.platform != "win32":
        print("Lunera: the installer version can only be set on Windows.")
        yield sfx_package
        return
    tmpdir = tempfile.mkdtemp(prefix="sfx")
    try:
        stub = os.path.join(tmpdir, os.path.basename(sfx_package))
        shutil.copyfile(sfx_package, stub)
        _update_resource(stub, version_resource(lunera_version(topsrcdir)))
        yield stub
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)
