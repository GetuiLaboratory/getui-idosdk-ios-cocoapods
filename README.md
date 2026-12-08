# getui-idosdk-ios-cocoapods

GCIDO iOS SDK CocoaPods 集成库


## Swift Package Manager 配置

在 Xcode 中添加以下远程包，选择包含本次 SPM 配置更新的 `master` 分支，
并将 `GTCountSDK` product 添加到应用 target：

```text
https://github.com/GetuiLaboratory/getui-idosdk-ios-cocoapods.git
```

当前二进制版本为 GCIDOSDK 2.1.4.0（模块名 `GTCountSDK`）。包自动依赖
远程 GTCommonSDK 的 `main` 分支，无需先手动添加 GTC。
`Package.resolved` 会记录已解析的提交；后续通过 Xcode 的
Update to Latest Package Versions 获取 GTC 更新。

保留原有 `import GTCountSDK` 或 `#import <GTCountSDK/GTCountSDK.h>`，
应用 target 保留 `-ObjC`。系统库由包配置；按 podspec 将
`AppTrackingTransparency` 设为 Optional（弱链接）。
SDK 初始化仍按原有集成流程配置。
