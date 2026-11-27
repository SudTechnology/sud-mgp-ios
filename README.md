[English](README_en.md)

## 怎么选择使用哪个版本 SDK？

标准 版本 SDK 更轻量化但极小部分游戏不支持, pro 版本 SDK 支持全部游戏； [详细支持游戏列表](https://docs.sud.tech/zh-CN/app/Client/StartUp.html)

## 安装方式：

### 1. 通过 CocoaPods 安装

在工程目录中的`Podfile`文件中键入以下依赖项：

#### 依赖 标准版本 SudGIP SDK

```ruby
pod 'SudGIP', '~> 1.6.10'
pod 'SudGIPWrapper'
```

##### 依赖 pro 版本 SudGIP SDK

```ruby
pod 'SudGIP-pro', '~> 1.6.10'
pod 'SudGIPWrapper-pro'
```

### 2. 通过 Swift Package Manager 安装

通过 SPM 安装标准版 `SudGIP` SDK，支持 iOS 11.0 及以上。

1. 在 Xcode 中选择 **File > Add Package Dependencies…**，输入 `https://github.com/SudTechnology/sud-mgp-ios.git`。
2. 将 **Dependency Rule** 设为 **Exact Version**，输入 `1.6.10`，点击 **Add Package**。
3. 将 `SudGIP` 产品添加到 App target。

Swift 中导入 SDK

```swift
import SudGIP
```

Objective-C 中导入 SDK

```objc
#import <SudGIP/SudGIP.h>
```

从 CocoaPods 或手动集成切换时，先移除同一个 App target 中原有的 `SudGIP`，避免重复链接。通过 CocoaPods 使用 `SudGIPWrapper` 的项目请按上方指引一起安装 SDK 和 Wrapper，因为该 Pod 会自动引入 `SudGIP`。

### 3. 手动方式集成：

#### 下载 [SudGIP](https://github.com/SudTechnology/sud-mgp-ios/releases)

#### 下载 [SudGIPWrapper](https://github.com/SudTechnology/SudMGPWrapper)

###### 手动集成详细步骤请看 [QuickStart](https://github.com/SudTechnology/hello-sud-plus-ios/blob/master/project/Example/QuickStart/README.md)

### ASR 语音识别依赖（可选，v1.6.0 以上版本）

#### 说明：

- 只有部分游戏，如你画我猜等需要通过语音命中答案时才需依赖该库
- 请参照以下 pod 依赖指令

```ruby
pod 'SudASR', "~> 1.6.3"
```

### 4. 支持系统版本

- iOS 11.0 及以上

### 5. SDK 集成后 IPA 大小情况

不同版本 SDK 集成后对 IPA 包体大小的影响如下：

| SDK 版本 | 集成后 IPA 增量大小 |
| --- | --- |
| SudGIP 标准版本 | 约 1.5MB |
| SudGIP-pro 版本 | 约 43MB |

> 说明：以上大小为参考值，实际 IPA 大小可能会受工程配置、编译方式、资源压缩、Bitcode、架构裁剪等因素影响。

## 集成 Demo

### [QuickStart](https://github.com/SudTechnology/hello-sud-plus-ios/blob/master/project/Example/QuickStart/README.md)
