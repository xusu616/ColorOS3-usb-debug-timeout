# OPPO R7 USB 调试超时修复

适用于已经安装 Magisk 的 OPPO R7。已核对的固件版本为 `R7_11_C.01_160623`（ColorOS 3.0、Android 5.1），手机上的 Magisk 版本为 24.3。

## 安装和停用

在 Magisk 的「模块 → 从本地安装」中选择 `oppo-r7-usb-debug-timeout-v1.0.0.zip`，然后重启手机。需要时在开发者选项里开启 USB 调试。换用未授权的电脑时，可能需要在手机上确认其 RSA 指纹。

如需恢复原来的超时行为，在 Magisk 中停用或移除该模块，再重启。启动脚本仅覆盖本次启动的内存属性。

## 原理

这版 ROM 的 SystemUI 通过 `AdbHelper` 安排 600 秒的 `ACTION_CLOSE_ADB` 闹钟。安排闹钟及处理关闭广播时，都会读取 `persist.sys.adb.engineermode`。模块在 Magisk 的启动服务阶段将该属性设为 `0`，让 SystemUI 跳过自动关闭逻辑。USB 调试开关仍由开发者选项控制。

这个值也让 ROM 对普通的新 ADB 客户端走 RSA 确认流程。固件里的 `UsbDebuggingManager` 同样读取该属性。

`module.prop` 和 `service.sh` 是模块源码，ZIP 可从 Magisk 应用直接安装。
