# Neovim 配置

主要用来浏览文件和搜索内容。保留 Neovim 自带的语法高亮、分屏、终端和基本编辑功能，使用 TokyoNight Night 配色。首次在新环境启动时，lazy.nvim 会安装所需插件。

| 快捷键 | 功能 |
| --- | --- |
| `F3` | 打开或关闭文件树 |
| `Space s f` | 查找文件 |
| `Space s g` | 搜索文件内容（需要 `rg`） |
| `Space s w` | 搜索光标下的词（需要 `rg`） |
| `Space s .` | 打开最近文件 |
| `Space Space` | 切换已打开的缓冲区 |
| `Space /` | 模糊搜索当前缓冲区 |
| `Space b d` | 关闭当前缓冲区 |

文件树和 Telescope 在第一次使用时加载。
