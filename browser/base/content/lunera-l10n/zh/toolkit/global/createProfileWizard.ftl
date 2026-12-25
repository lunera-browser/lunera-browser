# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = 创建配置文件向导
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] 简介
       *[other] 欢迎使用{ create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } 将您的设置和首选项信息存储在个人配置文件中。
profile-creation-explanation-2 = 如果您与其他用户共用此 { -brand-short-name } 副本,可以使用配置文件将各用户的信息分开保存。为此,每位用户应创建自己的配置文件。
profile-creation-explanation-3 = 即使只有您一人使用此 { -brand-short-name } 副本,也必须至少有一个配置文件。如果愿意,您可以为自己创建多个配置文件,分别保存不同的设置和首选项。例如,您可以将工作和个人使用的配置文件分开。
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] 要开始创建配置文件,请点击“继续”。
       *[other] 要开始创建配置文件,请点击“下一步”。
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] 结束
       *[other] 完成{ create-profile-window2.title }
    }
profile-creation-intro = 如果创建多个配置文件,可通过名称区分它们。您可以使用此处提供的名称,也可以自行命名。
profile-prompt = 输入新配置文件名称:
    .accesskey = E
profile-default-name =
    .value = 默认用户
profile-directory-explanation = 您的用户设置、首选项和其他用户相关数据将存储在:
create-profile-choose-folder =
    .label = 选择文件夹…
    .accesskey = C
create-profile-use-default =
    .label = 使用默认文件夹
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
