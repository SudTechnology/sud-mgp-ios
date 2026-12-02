## How to Choose Which Version of the SDK to Use?

The standard version of the SDK is more lightweight but supports only a small number of games. The pro version of the SDK supports all games. [Detailed list of supported games](https://docs.sud.tech/en-US/app/Client/StartUp.html).

## Installation Methods:

### 1. Install via CocoaPods

In the `Podfile` file in your project directory, type the following dependencies:

#### Dependency for Standard Version SudGIP SDK

```ruby
pod 'SudGIP', '~> 1.6.10'
pod 'SudGIPWrapper'
```

##### Dependency for Pro Version SudGIP SDK

```ruby
pod 'SudGIP-pro', '~> 1.6.10'
pod 'SudGIPWrapper-pro'
```

### 2. Install via Swift Package Manager

#### Standard edition

Use Swift Package Manager to install the standard `SudGIP` SDK on iOS 11.0 or later.

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SudTechnology/sud-mgp-ios.git`.
2. Set **Dependency Rule** to **Exact Version**, enter `1.6.10`, and click **Add Package**.
3. Add the `SudGIP` product to your app target.

Import the SDK in Swift.

```swift
import SudGIP
```

Import the SDK in Objective-C.

```objc
#import <SudGIP/SudGIP.h>
```

When migrating from CocoaPods or a manual installation, remove the existing `SudGIP` dependency from the same app target to avoid linking it twice. If your project uses the `SudGIPWrapper` pod, follow the CocoaPods instructions above for both the SDK and wrapper, since the pod already depends on `SudGIP`.

#### Pro edition

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SudTechnology/sud-mgp-ios-pro.git`.
2. Set **Dependency Rule** to **Exact Version** and enter `1.6.10`.
3. Add `SudGIP-pro` to your app target to use the SDK directly. Choose `SudGIPWrapper-pro` if you use the wrapper. It includes the Pro SDK and `MJExtension`.

Use `import SudGIP` or `import SudGIPWrapper` in Swift. Use `@import SudGIP;` or `@import SudGIPWrapper;` in Objective-C.

Pro supports `arm64` iOS devices and `x86_64` simulators. On Apple silicon, use a simulator runtime that supports Rosetta. The standard and Pro editions share the `SudGIP` module name. Select one edition per app target.

### 3. Manual Integration:

#### Download [SudGIP](https://github.com/SudTechnology/sud-mgp-ios/releases)

#### Download [SudGIPWrapper](https://github.com/SudTechnology/SudMGPWrapper)

###### For detailed steps on manual integration, please refer to [QuickStart](https://github.com/SudTechnology/hello-sud-plus-ios/blob/master/project/Example/QuickStart/README.md).

### ASR Speech Recognition Dependency (Optional)

Add `SudASR` when a game uses speech recognition, such as to accept spoken answers.

#### Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/SudTechnology/sud-asr-ios.git`.
2. Select **Exact Version**, enter `1.6.3`, and click **Add Package**.
3. Add the `SudASR` product to the same app target.

#### CocoaPods

```ruby
pod 'SudASR', "~> 1.6.3"
```

### 4. Supported System Versions

- iOS 11.0 and above

### 5. IPA size after SDK integration

The approximate IPA size increase after integrating different SDK versions is as follows:

| SDK Version | IPA Size Increase |
| --- | --- |
| SudGIP Standard SDK | About 1.5MB |
| SudGIP-pro SDK | About 43MB |

> Note: The size above is for reference only. The actual IPA size may vary depending on project configuration, build settings, resource compression, architecture slicing, and other factors.

## Integration Demo

### [QuickStart](https://github.com/SudTechnology/hello-sud-plus-ios/blob/master/project/Example/QuickStart/README.md)
