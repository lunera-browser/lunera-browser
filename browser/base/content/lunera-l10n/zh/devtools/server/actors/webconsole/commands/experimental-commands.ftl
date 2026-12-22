# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    开启或关闭 JavaScript 跟踪器。
    
    跟踪器会显示页面调用的所有函数。
    
      支持以下参数：
        --logMethod 设为“console”表示记录到 Web 控制台（默认），设为“stdout”表示记录到标准输出。
    
        --return 可选标志，传入后在函数返回时也记录日志。
    
        --values 可选标志，传入后记录函数调用参数以及返回值（启用返回帧时）。
    
        --on-next-interaction 可选标志，设置后跟踪器仅在下一次 mousedown 或 keydown 事件时启动。
    
        --dom-mutations 可选标志，设置后跟踪器会记录所有 DOM 变动。
                        传入值时，可用逗号分隔的列表限定变动类型：
                         - “add”仅跟踪新增的 DOM 节点，
                         - “attributes”仅跟踪属性发生变化的 DOM 节点，
                         - “remove”仅跟踪被移除的 DOM 节点。
    
        --max-depth 可选标志，将跟踪记录限制在参数指定的深度内。
    
        --max-records 可选标志，记录指定数量的顶层帧后自动停止跟踪器。
    
        --prefix 可选字符串，记录在所有跟踪日志之前。
    
        --help 或 --usage 显示此消息。

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
