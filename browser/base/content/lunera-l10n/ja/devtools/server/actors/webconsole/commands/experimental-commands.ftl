# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    JavaScript トレーサーを切り替えます。
    
    トレーサーは、ページが呼び出すすべての関数を表示します。
    
      次の引数に対応しています:
        --logMethod ウェブコンソールに出力する場合は ‘console’ (既定)、標準出力に出力する場合は ‘stdout’ を指定します。
    
        --return 省略可能なフラグです。指定すると、関数から戻るときも記録します。
    
        --values 省略可能なフラグです。指定すると、関数呼び出しの引数と戻り値も記録します (戻りフレームが有効な場合)。
    
        --on-next-interaction 省略可能なフラグです。指定すると、次の mousedown または keydown イベントでトレースを開始します。
    
        --dom-mutations 省略可能なフラグです。指定すると、すべての DOM 変化を記録します。
                        値を指定すると、カンマ区切りの一覧で変化の種類を限定できます:
                         - ‘add’ は DOM ノードの追加のみを追跡します。
                         - ‘attributes’ は属性が変化した DOM ノードのみを追跡します。
                         - ‘remove’ は DOM ノードの削除のみを追跡します。
    
        --max-depth 省略可能なフラグです。引数で指定した深さまでにトレースの記録を制限します。
    
        --max-records 省略可能なフラグです。指定した数の最上位フレームを記録すると、トレーサーを自動的に停止します。
    
        --prefix 省略可能な文字列です。すべてのトレースログの先頭に出力します。
    
        --help または --usage でこのメッセージを表示します。

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
