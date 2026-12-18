# device_board_orangepi (OpenHarmony 7.0 — Orange Pi 5B)

本仓库为 **Orange Pi 5B (RK3588S)** 适配 **OpenHarmony 7.0 (`OpenHarmony-v7.0-Release`)** 的板级仓库（`device/board/orangepi`），配合主入口与补丁仓使用：

- **项目主页 / 详细教程**：https://yangyachao.com/orangepi-5b-ohos7
- **主入口与完整构建/烧录指南**：[yangyachao/orangepi-5b-ohos7](https://github.com/yangyachao/orangepi-5b-ohos7)
- **原中文板级说明**：[README_zh.md](README_zh.md)

## 参考仓库与致谢（References & Acknowledgments）

本仓库基于以下上游开源仓库移植演进，谨向原仓库作者与开源社区致谢：

- **直接上游基线**：[OpenHarmony-DG/device_board_orangepi](https://gitee.com/OpenHarmony-DG/device_board_orangepi)（分支 `OpenHarmony-6.0-Beta1`，commit `ea1d42e`）
- **OpenHarmony 7.0 主干**：[openharmony/manifest](https://gitcode.com/openharmony/manifest)（Tag `OpenHarmony-v7.0-Release`）
- **配套香橙派 OH 内核与烧录工具**：[ohos-porting-communities/linux_5.10_opi](https://gitcode.com/ohos-porting-communities/linux_5.10_opi) / [ohos-porting-communities/rktools](https://gitcode.com/ohos-porting-communities/rktools)

## 开源协议（License）

沿用上游原仓根目录 [LICENSE](LICENSE) 混合协议：用户态模块与板级配置为 **Apache License 2.0**，内核驱动与 HDF 内核子目录为 **GPL-2.0** 或 **GPL-2.0 / BSD-3-Clause** 双许可。
