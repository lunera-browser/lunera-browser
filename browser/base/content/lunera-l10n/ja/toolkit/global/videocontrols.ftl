# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

videocontrols-buffer-bar-label = 読み込み中:
videocontrols-volume-control =
    .aria-label = 音量
videocontrols-closed-caption-button =
    .aria-label = 字幕
videocontrols-play-button =
    .aria-label = 再生
videocontrols-pause-button =
    .aria-label = 一時停止
videocontrols-mute-button =
    .aria-label = ミュート
videocontrols-unmute-button =
    .aria-label = ミュート解除
videocontrols-enterfullscreen-button =
    .aria-label = 全画面表示
videocontrols-exitfullscreen-button =
    .aria-label = 全画面表示を終了
videocontrols-casting-button-label =
    .aria-label = 画面にキャスト
videocontrols-closed-caption-off =
    .offlabel = オフ
videocontrols-picture-in-picture-label = ピクチャーインピクチャー
videocontrols-picture-in-picture-toggle-label2 = この動画を別ウィンドウで表示
videocontrols-picture-in-picture-explainer3 = 画面が増えると便利です。ほかの作業をしながらこの動画を再生できます。
videocontrols-error-aborted = 動画の読み込みが中止されました。
videocontrols-error-network = ネットワークエラーのため、動画の再生が中止されました。
videocontrols-error-decode = ファイルが壊れているため、動画を再生できません。
videocontrols-error-src-not-supported = この動画形式または MIME タイプには対応していません。
videocontrols-error-no-source = 対応する形式と MIME タイプの動画が見つかりません。
videocontrols-error-generic = 不明なエラーのため、動画の再生が中止されました。
videocontrols-status-picture-in-picture = この動画はピクチャーインピクチャーで再生中です。
videocontrols-scrubber-position-and-duration =
    .aria-label = 再生位置
    .aria-valuetext = { $position } / { $duration }

### en-US

# This message shows the current position and total video duration
#
# Variables:
#   $position (String): The current media position
#   $duration (String): The total video duration
#
# For example, when at the 5 minute mark in a 6 hour long video,
# $position would be "5:00" and $duration would be "6:00:00", result
# string would be "5:00 / 6:00:00". Note that $duration is not always
# available. For example, when at the 5 minute mark in an unknown
# duration video, $position would be "5:00" and the string which is
# surrounded by <span> would be deleted, result string would be "5:00".
videocontrols-position-and-duration-labels = { $position }<span data-l10n-name="position-duration-format"> / { $duration }</span>
