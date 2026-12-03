# @pantrist/capacitor-plugin-ml-kit-text-recognition

[![npm version](https://badge.fury.io/js/@pantrist%2Fcapacitor-plugin-ml-kit-text-recognition.svg)](https://badge.fury.io/js/@pantrist%2Fcapacitor-plugin-ml-kit-text-recognition)
![npm downloads per month](https://img.shields.io/npm/dm/@pantrist/capacitor-plugin-ml-kit-text-recognition)

Capacitor Wrapper for TextRecognition of Googles ML-Kit

## Install

```bash
npm install @pantrist/capacitor-plugin-ml-kit-text-recognition
npx cap sync
```

## Configuration

### Android

**Optional** but recommended:
You can configure your app to automatically download the ML model to the device after your app is installed from the Play Store.
To do so, add the following declaration to your app's ``AndroidManifest.xml`` file:

```xml
<application ...>
  ...
  <meta-data
      android:name="com.google.mlkit.vision.DEPENDENCIES"
      android:value="ocr" />
  <!-- To use multiple models: android:value="ocr,model2,model3" -->
</application>
```

### iOS

The minimum deployment target is iOS `16.0`. The plugin supports both **CocoaPods** and **Swift Package Manager (SPM)**.

With CocoaPods, there is nothing to do: the ML Kit pods bring the text recognition model along.

#### Swift Package Manager

Google publishes ML Kit for iOS only as CocoaPods ([googlesamples/mlkit#821](https://github.com/googlesamples/mlkit/issues/821)). With SPM, this plugin uses [d-date/google-mlkit-swiftpm](https://github.com/d-date/google-mlkit-swiftpm), which repackages the official ML Kit binaries as XCFrameworks. The plugin sets the `-ObjC` linker flag ML Kit needs on its own.

A Swift package cannot place resources at the top level of your app, and that is where ML Kit looks for the text recognition model. Add it to your app once:

1. Open `ios/App/App.xcodeproj` in Xcode.
2. Drag `node_modules/@pantrist/capacitor-plugin-ml-kit-text-recognition/ios/Resources/LatinOCRResources.bundle` onto the `App` project. In the dialog, reference the files in place (do not copy them) and add them to the `App` target.
3. Check that `LatinOCRResources.bundle` is listed in the `App` target under **Build Phases** → **Copy Bundle Resources**.

Referencing the bundle in `node_modules` keeps the model in step with the plugin version when you update. Without it, `detectText` crashes with `MLKTextRecognizerInternalErrorCreationFailure` and the reason `Invalid model path.`.

If you also use `@pantrist/capacitor-mlkit-barcode-text-scanner`, add the bundle only once: both plugins ship the same file.


## Supported methods

| Name      | Android | iOS | Web |
| ----------- | ----------- |-----|-----|
| detectText   | ✅        | ✅    | ❌    |

## API

<docgen-index>

* [`detectText(...)`](#detecttext)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### detectText(...)

```typescript
detectText(options: DetectImageOptions) => Promise<TextDetectionResult>
```

Tries to detect text from the given image

| Param         | Type                                                              | Description                    |
| ------------- | ----------------------------------------------------------------- | ------------------------------ |
| **`options`** | <code><a href="#detectimageoptions">DetectImageOptions</a></code> | Options for the text detection |

**Returns:** <code>Promise&lt;<a href="#textdetectionresult">TextDetectionResult</a>&gt;</code>

--------------------


### Interfaces


#### TextDetectionResult

| Prop         | Type                 | Description          |
| ------------ | -------------------- | -------------------- |
| **`text`**   | <code>string</code>  | Found text           |
| **`blocks`** | <code>Block[]</code> | Parsed text by lines |


#### Block

| Prop        | Type                |
| ----------- | ------------------- |
| **`lines`** | <code>Line[]</code> |


#### Line

| Prop           | Type                   |
| -------------- | ---------------------- |
| **`elements`** | <code>Element[]</code> |


#### Element


#### DetectImageOptions

| Prop              | Type                | Description                                                                                      |
| ----------------- | ------------------- | ------------------------------------------------------------------------------------------------ |
| **`base64Image`** | <code>string</code> | The image to detect texts from                                                                   |
| **`rotation`**    | <code>number</code> | The image's counter-clockwise orientation degrees. Only 0, 90, 180, 270 are supported. Default 0 |

</docgen-api>
