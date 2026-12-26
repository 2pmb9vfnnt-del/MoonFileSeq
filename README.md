# MoonFileSeq

A pure MoonBit library for inspecting numbered filenames. The library works on
names supplied by the caller and never opens, renames or deletes the source files.

扫描一叠讲义、渲染一段动画、导出一批实验数据时，文件总数相同也可能漏掉编号。
例如，计划扫描 1–4 页，却得到了 `page_001.tif`、`page_002.tif`、
`page_02.tif`、`page_004.tif`。这里第 2 页有两个候选文件，第 3 页需要复核。

## 当前进度 · Prototype

已实现单个文件名的编号提取。批量分组和缺号检查仍在规划中，尚未发布到 Mooncakes。

安装 [MoonBit](https://www.moonbitlang.com/download/) 后在仓库根目录运行

```sh
moon check --deny-warn
moon build
moon test
moon run cmd/main
```

示例程序使用内置文件名。无需文件系统权限或第三方库。

| 输入 | 前缀 | 编号原文 | 后缀 |
| --- | --- | --- | --- |
| 扫描_0002.tif | 扫描_ | 0002 | .tif |
| shot12.v2_0007.exr | shot12.v2_ | 0007 | .exr |
| sample03.csv | sample | 03 | .csv |

`parse_name(name : String) -> NumberedName?` 接收单个文件名。它从最后一个扩展名前向左读取连续的 ASCII 数字。
没有扩展名时从末尾开始。编号以字符串保存，保留前导零和超长编号。
包含路径分隔符、以点结尾或指定位置没有编号时返回 `None`。
例如 `第001页.png` 没有紧邻扩展名的编号，当前会跳过，`clip.mp4` 中的 4 也不会被当成编号。

## 下一步 · Roadmap

- [ ] 按前缀和扩展名分组，按编号数值排序，保留每个输入名。
- [ ] 汇报重复编号、补零宽度差异和未识别项。重复编号仅提示复核，不能证明文件内容相同。
- [ ] 默认只检查观测区间内的空档，支持调用方指定预期起止编号。用区间表示缺号，避免展开巨大空档。
- [ ] 为扫描页、渲染帧、仪器批次提供示例和可复现的测试。

## References and license

[Python fileseq](https://fileseq.readthedocs.io/) is a useful reference for
numbered sequences. This prototype is independently written and does not claim
API compatibility. Licensed under [Apache-2.0](LICENSE).
