# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = 允许此网站打开 { $scheme } 链接吗？
permission-dialog-description-file = 允许此文件打开 { $scheme } 链接吗？
permission-dialog-description-host = 允许 { $host } 打开 { $scheme } 链接吗？
permission-dialog-description-extension = 允许扩展 { $extension } 打开 { $scheme } 链接吗？
permission-dialog-description-app = 允许此网站用 { $appName } 打开 { $scheme } 链接吗？
permission-dialog-description-host-app = 允许 { $host } 用 { $appName } 打开 { $scheme } 链接吗？
permission-dialog-description-file-app = 允许此文件用 { $appName } 打开 { $scheme } 链接吗？
permission-dialog-description-extension-app = 允许扩展 { $extension } 用 { $appName } 打开 { $scheme } 链接吗？
permission-dialog-description-system-app = 要用 { $appName } 打开 { $scheme } 链接吗？
permission-dialog-description-system-noapp = 要打开 { $scheme } 链接吗？
wallet-custom-scheme-warning-heading =
    .heading = 允许此网站打开您的数字钱包吗？
wallet-custom-scheme-warning-host-app = 打开 <strong>{ $scheme }</strong> 链接将允许 <strong>{ $host }</strong> 通过 <strong>{ $appName }</strong> 请求您的真实身份。仅在您信任此网站时继续。
wallet-custom-scheme-warning-app = 打开 <strong>{ $scheme }</strong> 链接将允许此网站通过 <strong>{ $appName }</strong> 请求您的真实身份。仅在您信任此网站时继续。
wallet-custom-scheme-warning-host = 打开 <strong>{ $scheme }</strong> 链接将允许 <strong>{ $host }</strong> 向您的数字钱包请求您的真实身份。仅在您信任此网站时继续。
wallet-custom-scheme-warning = 打开 <strong>{ $scheme }</strong> 链接将允许此网站向您的数字钱包请求您的真实身份。仅在您信任此网站时继续。
permission-dialog-remember = 始终允许 <strong>{ $host }</strong> 打开 <strong>{ $scheme }</strong> 链接
permission-dialog-remember-file = 始终允许此文件打开 <strong>{ $scheme }</strong> 链接
permission-dialog-remember-extension = 始终允许此扩展打开 <strong>{ $scheme }</strong> 链接
permission-dialog-btn-open-link =
    .label = 打开链接
    .accessKey = O
permission-dialog-btn-choose-app =
    .label = 选择应用程序
    .accessKey = A
permission-dialog-unset-description = 您需要选择一个应用程序。
permission-dialog-set-change-app-link = 选择其他应用程序。
chooser-window =
    .title = 选择应用程序
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = 打开链接
    .buttonaccesskeyaccept = O
chooser-dialog-description = 选择用于打开 { $scheme } 链接的应用程序。
chooser-dialog-remember = 始终用此应用程序打开 <strong>{ $scheme }</strong> 链接
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] 可在 { -brand-short-name } 的选项中更改。
       *[other] 可在 { -brand-short-name } 的首选项中更改。
    }
choose-other-app-description = 选择其他应用程序
choose-app-btn =
    .label = 选择…
    .accessKey = C
choose-other-app-window-title = 其他应用程序…
choose-dialog-privatebrowsing-disabled = 在隐私窗口中已停用

### en-US

## Permission Dialog
## Variables:
##  $host (string) - The hostname that is initiating the request
##  $scheme (string) - The type of link that's being opened.
##  $appName (string) - Name of the application that will be opened.
##  $extension (string) - Name of extension that initiated the request

## Please keep the emphasis around the hostname and scheme (ie the
## `<strong>` HTML tags). Please also keep the hostname as close to the start
## of the sentence as your language's grammar allows.
## Variables:
##  $host (string) - The hostname that is initiating the request
##  $scheme (string) - The type of link that's being opened.

##

## Chooser dialog
## Variables:
##  $scheme (string) - The type of link that's being opened.
