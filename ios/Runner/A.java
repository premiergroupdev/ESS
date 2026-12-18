/Volumes/Mac Online/UProjESSClone/Untitled/ESS git:[main]
flutter run --flavor prod
Launching lib/main.dart on iPhone 14 Pro in debug mode...
Running pod install...                                             17.7s
Running Xcode build...                                                  
 └─Compiling, linking and signing...                         5.1s
Xcode build done.                                           190.8s
Failed to build iOS app
Error output from Xcode build:
↳
    --- xcodebuild: WARNING: Using the first of multiple matching destinations:
    { platform:iOS Simulator, arch:arm64, id:6C77959F-D8F8-4BCA-9C3F-FC03C587C90B, OS:18.3.1, name:iPhone 14 Pro }
    { platform:iOS Simulator, arch:x86_64, id:6C77959F-D8F8-4BCA-9C3F-FC03C587C90B, OS:18.3.1, name:iPhone 14 Pro }
    ** BUILD FAILED **


Xcode's output:
↳
    Writing result bundle at path:
        /var/folders/5j/k79p_xhs7sj8933tb7dqs6280000gn/T/flutter_tools.SriJC9/flutter_ios_build_temp_dirbrQHDn/temporary_xcresult_bundle

    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/SwiftyGif/SwiftyGif/ObjcAssociatedWeakObject.swift:13:14: warning: weak variable 'weakValue' was never mutated;
    consider changing to 'let' constant
        weak var weakValue = value
             ~~~ ^
             let
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/PDFPreview/DKPDFView.swift:50:48: warning: 'gray' was deprecated in iOS
    13.0: renamed to 'UIActivityIndicatorView.Style.medium'
            return UIActivityIndicatorView(style: .gray)
                                                   ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/PDFPreview/DKPDFView.swift:50:48: note: use
    'UIActivityIndicatorView.Style.medium' instead
            return UIActivityIndicatorView(style: .gray)
                                                   ^~~~
                                                   UIActivityIndicatorView.Style.medium
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/ImagePreview/DKPhotoBaseImagePreviewVC.swift:171:30: warning:
    'UIPreviewAction' was deprecated in iOS 13.0: Please use UIContextMenuInteraction.
            let saveActionItem = UIPreviewAction(title: DKPhotoGalleryResource.localizedStringWithKey("preview.3DTouch.saveImage.title"),
                                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoGallery.swift:144:62: warning: 'statusBarStyle' was deprecated in iOS 13.0:
    Use the statusBarManager property of the window scene instead.
        private let defaultStatusBarStyle = UIApplication.shared.statusBarStyle
                                                                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoGalleryContentVC.swift:39:52: warning: using 'class' keyword to define a
    class-constrained protocol is deprecated; use 'AnyObject' instead
    internal protocol DKPhotoGalleryContentDataSource: class {
                                                       ^~~~~
                                                       AnyObject
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoGalleryContentVC.swift:55:50: warning: using 'class' keyword to define a
    class-constrained protocol is deprecated; use 'AnyObject' instead
    internal protocol DKPhotoGalleryContentDelegate: class {
                                                     ^~~~~
                                                     AnyObject
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoGalleryContentVC.swift:107:14: warning:
    'automaticallyAdjustsScrollViewInsets' was deprecated in iOS 11.0: Use UIScrollView's contentInsetAdjustmentBehavior instead
            self.automaticallyAdjustsScrollViewInsets = false
                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/ImagePreview/DKPhotoImageDownloader.swift:94:42: warning:
    'requestImageData(for:options:resultHandler:)' was deprecated in iOS 13
                    PHImageManager.default().requestImageData(for: asset,
                                             ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/QRCode/DKPhotoWebVC.swift:46:56: warning: 'gray' was deprecated in iOS 13.0:
    renamed to 'UIActivityIndicatorView.Style.medium'
            self.spinner = UIActivityIndicatorView(style: .gray)
                                                           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/QRCode/DKPhotoWebVC.swift:46:56: note: use
    'UIActivityIndicatorView.Style.medium' instead
            self.spinner = UIActivityIndicatorView(style: .gray)
                                                           ^~~~
                                                           UIActivityIndicatorView.Style.medium
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/PlayerPreview/DKPlayerView.swift:152:48: warning: 'gray' was deprecated in
    iOS 13.0: renamed to 'UIActivityIndicatorView.Style.medium'
            return UIActivityIndicatorView(style: .gray)
                                                   ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/Preview/PlayerPreview/DKPlayerView.swift:152:48: note: use
    'UIActivityIndicatorView.Style.medium' instead
            return UIActivityIndicatorView(style: .gray)
                                                   ^~~~
                                                   UIActivityIndicatorView.Style.medium
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoIncrementalIndicator.swift:161:124: warning: forming
    'UnsafeMutableRawPointer' to an inout variable of type String exposes the internal representation rather than the string contents.
            scrollView.addObserver(self, forKeyPath: DKPhotoIncrementalIndicator.contentSizeKeyPath, options: [.new], context: &DKPhotoIncrementalIndicator.context)
                                                                                                                               ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoIncrementalIndicator.swift:162:126: warning: forming
    'UnsafeMutableRawPointer' to an inout variable of type String exposes the internal representation rather than the string contents.
            scrollView.addObserver(self, forKeyPath: DKPhotoIncrementalIndicator.contentOffsetKeyPath, options: [.new], context: &DKPhotoIncrementalIndicator.context)
                                                                                                                                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKPhotoGallery/DKPhotoGallery/DKPhotoIncrementalIndicator.swift:171:23: warning: forming 'UnsafeMutableRawPointer'
    to an inout variable of type String exposes the internal representation rather than the string contents.
            if context == &DKPhotoIncrementalIndicator.context {
                          ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/View/DKAssetGroupDetailVC.swift:344:14: warning:
    'frameInterval' was deprecated in iOS 10.0: preferredFramesPerSecond
            link.frameInterval = 1
                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/DKImageAssetExporter.swift:557:38: warning: capture of
    'fileManager' with non-Sendable type 'FileManager' in an isolated local function; this is an error in the Swift 6 language mode
                                    try? fileManager.removeItem(at: auxiliaryDirectory)
                                         ^
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/Foundation.framework/Header
    s/NSFileManager.h:96:12: note: class 'FileManager' does not conform to the 'Sendable' protocol
    @interface NSFileManager : NSObject
               ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImageDataManager/DKImageDataManager.swift:154:43: warning:
    'requestImageData(for:options:resultHandler:)' was deprecated in iOS 13
            let imageRequestID = self.manager.requestImageData(
                                              ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/Extensions/DKImageExtensionGallery.swift:35:38: warning: 'keyWindow' was
    deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
                    UIApplication.shared.keyWindow!.rootViewController!.present(photoGallery: gallery)
                                         ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/DKImagePickerController.swift:265:45: warning: 'keyWindow'
    was deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
                targetVC = UIApplication.shared.keyWindow!.rootViewController!
                                                ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/DKImagePickerController.swift:281:34: warning: 'keyWindow'
    was deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
                UIApplication.shared.keyWindow!.rootViewController!.dismiss(animated: true,
                                     ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/DKPopoverViewController.swift:30:43: warning: 'keyWindow'
    was deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
            let window = UIApplication.shared.keyWindow!
                                              ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/DKImagePickerController/Sources/DKImagePickerController/DKPopoverViewController.swift:43:43: warning: 'keyWindow'
    was deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
            let window = UIApplication.shared.keyWindow!
                                              ^
    ld: warning: ignoring duplicate libraries: '-lc++'
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.c:8:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/trees.c:37:
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/deflate.h:16:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/inftrees.c:6:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/inflate.c:83:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/infback.c:13:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/inffast.c:6:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/deflate.c:52:
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/deflate.h:16:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/crc32.c:30:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    In file included from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/adler32.c:8:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:170:11: warning: 'OS_CODE' macro redefined [-Wmacro-redefined]
      170 | #  define OS_CODE 19
          |           ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/gRPC-Core/third_party/zlib/zutil.h:141:11: note: previous definition is here
      141 | #  define OS_CODE  7
          |           ^
    1 warning generated.
    ld: warning: ignoring duplicate libraries: '-lc++'
    ld: warning: ignoring duplicate libraries: '-lc++'
    ld: warning: ignoring duplicate libraries: '-lc++'
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/DocumentID.swift:23:22: warning: using '@_implementationOnly'
    without enabling library evolution for 'FirebaseFirestore' may lead to instability during execution
    @_implementationOnly import FirebaseCoreExtension
                         ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/DocumentReference+Codable.swift:53:1: warning: extension declares
    a conformance of imported type 'DocumentReference' to imported protocols 'Decodable', 'Encodable'; this will not behave correctly if the owners of
    'FirebaseFirestoreInternal' introduce this conformance in the future
    extension DocumentReference: CodableDocumentReference {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/DocumentReference+Codable.swift:53:1: note: add '@retroactive' to
    silence this warning
    extension DocumentReference: CodableDocumentReference {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/FieldValue+Encodable.swift:24:1: warning: extension declares a
    conformance of imported type 'FieldValue' to imported protocol 'Encodable'; this will not behave correctly if the owners of 'FirebaseFirestoreInternal' introduce this
    conformance in the future
    extension FieldValue: Encodable {
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/FieldValue+Encodable.swift:24:1: note: add '@retroactive' to
    silence this warning
    extension FieldValue: Encodable {
    ^                     ~~~~~~~~~
                          @retroactive Encodable
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/GeoPoint+Codable.swift:66:1: warning: extension declares a
    conformance of imported type 'GeoPoint' to imported protocols 'Decodable', 'Encodable'; this will not behave correctly if the owners of 'FirebaseFirestoreInternal'
    introduce this conformance in the future
    extension GeoPoint: CodableGeoPoint {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/GeoPoint+Codable.swift:66:1: note: add '@retroactive' to silence
    this warning
    extension GeoPoint: CodableGeoPoint {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/Timestamp+Codable.swift:62:1: warning: extension declares a
    conformance of imported type 'Timestamp' to imported protocols 'Decodable', 'Encodable'; this will not behave correctly if the owners of 'FirebaseCore' introduce this
    conformance in the future
    extension Timestamp: CodableTimestamp {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestore/Firestore/Swift/Source/Codable/Timestamp+Codable.swift:62:1: note: add '@retroactive' to silence
    this warning
    extension Timestamp: CodableTimestamp {}
    ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestoreInternal/Firestore/core/src/local/local_store.cc:589:24: warning: implicit conversion loses
    integer precision: 'typename std::enable_if<!std::is_same<void, decltype(block())>::value, decltype(block())>::type' (aka 'unsigned long') to 'int' [-Wshorten-64-to-32]
      589 |   return persistence_->Run("Backfill Indexes", [&] {
          |   ~~~~~~ ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      590 |     return index_backfiller_->WriteIndexEntries(this);
          |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      591 |   });
          |   ~~
    1 warning generated.
    ld: warning: ignoring duplicate libraries: '-lc++'
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_background_service_ios-5.0.3/ios/Classes/SwiftFlutterBackgroundServicePlugin.swift:175:7: warning: class
    'FlutterBackgroundRefreshAppOperation' must restate inherited '@unchecked Sendable' conformance
    class FlutterBackgroundRefreshAppOperation: Operation {
          ^
                                                         , @unchecked Sendable
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_background_service_ios-5.0.3/ios/Classes/SwiftFlutterBackgroundServicePlugin.swift:37:30: warning:
    'setMinimumBackgroundFetchInterval' was deprecated in iOS 13.0: Use a BGAppRefreshTask in the BackgroundTasks framework instead
            UIApplication.shared.setMinimumBackgroundFetchInterval(UIApplication.backgroundFetchIntervalMinimum)
                                 ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1467:38: warning: variable 'sum_left' may be uninitialized when used here
    [-Wconditional-uninitialized]
     1467 |     const uint16x8_t sum = vaddq_u16(sum_left, sum_top);
          |                                      ^~~~~~~~
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1432:3: note: variable 'sum_left' is declared here
     1432 |   uint16x8_t sum_left;
          |   ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1467:48: warning: variable 'sum_top' may be uninitialized when used here
    [-Wconditional-uninitialized]
     1467 |     const uint16x8_t sum = vaddq_u16(sum_left, sum_top);
          |                                                ^~~~~~~
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1431:3: note: variable 'sum_top' is declared here
     1431 |   uint16x8_t sum_top;
          |   ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1556:38: warning: variable 'sum_left' may be uninitialized when used here
    [-Wconditional-uninitialized]
     1556 |     const uint16x8_t sum = vaddq_u16(sum_left, sum_top);
          |                                      ^~~~~~~~
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1515:3: note: variable 'sum_left' is declared here
     1515 |   uint16x8_t sum_left;
          |   ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1556:48: warning: variable 'sum_top' may be uninitialized when used here
    [-Wconditional-uninitialized]
     1556 |     const uint16x8_t sum = vaddq_u16(sum_left, sum_top);
          |                                                ^~~~~~~
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/dsp/dec_neon.c:1514:3: note: variable 'sum_top' is declared here
     1514 |   uint16x8_t sum_top;
          |   ^
    4 warnings generated.
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/enc/backward_references_enc.c:720:12: warning: variable 'best_offset' may be uninitialized when used
    here [-Wconditional-uninitialized]
      720 |           (best_offset << MAX_LENGTH_BITS) | (uint32_t)best_length;
          |            ^~~~~~~~~~~
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/libwebp/src/enc/backward_references_enc.c:652:20: note: initialize the variable 'best_offset' to silence this
    warning
      652 |     int best_offset;
          |                    ^
          |                     = 0
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/url_launcher_ios-6.3.2/ios/url_launcher_ios/Sources/url_launcher_ios/URLLauncherPlugin.swift:22:26: warning:
    'keyWindow' was deprecated in iOS 13.0: Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes
        UIApplication.shared.keyWindow?.rootViewController?.topViewController
                             ^
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/SDWebImageWebPCoder/SDWebImageWebPCoder/Classes/SDImageWebPCoder.m:673:33: warning:
    'CGColorSpaceCreateWithICCProfile' is deprecated: first deprecated in iOS 11.0 - No longer supported [-Wdeprecated-declarations]
      673 |                 colorSpaceRef = CGColorSpaceCreateWithICCProfile((__bridge CFDataRef)profileData);
          |                                 ^
    In module 'UIKit' imported from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Target Support Files/SDWebImageWebPCoder/SDWebImageWebPCoder-prefix.pch:2:
    In module 'CoreGraphics' imported from
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIB
    ezierPath.h:10:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/CoreGraphics.framework/Head
    ers/CGColorSpace.h:493:38: note: 'CGColorSpaceCreateWithICCProfile' has been explicitly marked deprecated here
      493 | CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateWithICCProfile(CFDataRef cg_nullable data)
          |                                      ^
    1 warning generated.
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Toast/Toast/UIView+Toast.m:398:118: warning: 'UIActivityIndicatorViewStyleWhiteLarge' is deprecated: first
    deprecated in iOS 13.0 [-Wdeprecated-declarations]
      398 |     UIActivityIndicatorView *activityIndicatorView = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhiteLarge];
          |                                                                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |                                                                                                                      UIActivityIndicatorViewStyleLarge
    In module 'UIKit' imported from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Target Support Files/Toast/Toast-prefix.pch:2:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIA
    ctivityIndicatorView.h:18:5: note: 'UIActivityIndicatorViewStyleWhiteLarge' has been explicitly marked deprecated here
       18 |     UIActivityIndicatorViewStyleWhiteLarge API_DEPRECATED_WITH_REPLACEMENT("UIActivityIndicatorViewStyleLarge", ios(2.0, 13.0), tvos(9.0, 13.0))
       API_UNAVAILABLE(visionos, watchos) = 0,
          |     ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/cloud_firestore-5.4.0/ios/Classes/FLTFirebaseFirestorePlugin.m:560:14: warning:
    'setIndexConfigurationFromJSON:completion:' is deprecated: Instead of creating cache indexes manually, consider using
    `PersistentCacheIndexManager.enableIndexAutoCreation()` to let the SDK decide whether to create cache indexes for queries running locally. [-Wdeprecated-declarations]
      560 |   [firestore setIndexConfigurationFromJSON:indexConfiguration
          |              ^
    In module 'FirebaseFirestoreInternal' imported from
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/cloud_firestore-5.4.0/ios/Classes/FLTFirebaseFirestorePlugin.m:9:
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/FirebaseFirestoreInternal/Firestore/Source/Public/FirebaseFirestore/FIRFirestore.h:134:57: note:
    'setIndexConfigurationFromJSON:completion:' has been explicitly marked deprecated here
      134 |     NS_SWIFT_NAME(setIndexConfiguration(_:completion:)) DEPRECATED_MSG_ATTRIBUTE(
          |                                                         ^
    In module '_DarwinFoundation1' imported from /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/cloud_firestore-5.4.0/ios/Classes/FLTFirebaseFirestorePlugin.m:8:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/usr/include/AvailabilityMacros.h:152:64: note: expanded
    from macro 'DEPRECATED_MSG_ATTRIBUTE'
      152 |             #define DEPRECATED_MSG_ATTRIBUTE(s) __attribute__((deprecated(s)))
          |                                                                ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/file_picker-8.0.7/ios/Classes/FileUtils.m:133:30: warning: unused variable 'exportError' [-Wunused-variable]
      133 |                     NSError *exportError = exporter.error;
          |                              ^~~~~~~~~~~
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/file_picker-8.0.7/ios/Classes/FilePickerPlugin.m:289:106: warning: 'UIActivityIndicatorViewStyleWhite' is
    deprecated: first deprecated in iOS 13.0 [-Wdeprecated-declarations]
      289 |     UIActivityIndicatorView* indicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite];
          |                                                                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
          |                                                                                                          UIActivityIndicatorViewStyleMedium
    In module 'UIKit' imported from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Target Support Files/file_picker/file_picker-prefix.pch:2:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIA
    ctivityIndicatorView.h:19:5: note: 'UIActivityIndicatorViewStyleWhite' has been explicitly marked deprecated here
       19 |     UIActivityIndicatorViewStyleWhite API_DEPRECATED_WITH_REPLACEMENT("UIActivityIndicatorViewStyleMedium", ios(2.0, 13.0), tvos(9.0, 13.0))
       API_UNAVAILABLE(visionos, watchos) = 1,
          |     ^
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/file_picker-8.0.7/ios/Classes/FilePickerPlugin.m:405:17: warning: incompatible pointer types assigning to
    'NSMutableArray<NSURL *> *' from 'NSArray<NSURL *> *' [-Wincompatible-pointer-types]
      405 |         newUrls = urls;
          |                 ^ ~~~~
    2 warnings generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadataExif.m:41:65: warning:
    'kCGImagePropertyExifSubsecTimeOrginal' is deprecated: first deprecated in iOS 10.0 - No longer supported [-Wdeprecated-declarations]
       41 |              SYStringSel(subsecTimeOriginal):       (NSString *)kCGImagePropertyExifSubsecTimeOrginal,
          |                                                                 ^
    In module 'ImageIO' imported from
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadataExif.m:10:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/ImageIO.framework/Headers/C
    GImageProperties.h:252:34: note: 'kCGImagePropertyExifSubsecTimeOrginal' has been explicitly marked deprecated here
      252 | IMAGEIO_EXTERN const CFStringRef kCGImagePropertyExifSubsecTimeOrginal IMAGEIO_AVAILABLE_BUT_DEPRECATED(10.4, 10.11, 4.0, 10.0);
          |                                  ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadata.m:167:57: warning:
    'defaultRepresentation' is deprecated: first deprecated in iOS 9 - Use PHImageRequestOptions with the PHImageManager from the Photos framework instead
    [-Wdeprecated-declarations]
      167 |     ALAssetRepresentation *representation = [assetAtUrl defaultRepresentation];
          |                                                         ^
    In module 'AssetsLibrary' imported from
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadata.m:14:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/AssetsLibrary.framework/Hea
    ders/ALAsset.h:49:1: note: 'defaultRepresentation' has been explicitly marked deprecated here
       49 | - (ALAssetRepresentation *)defaultRepresentation AL_DEPRECATED(4, "Use PHImageRequestOptions with the PHImageManager from the Photos framework instead");
          | ^
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadata.m:168:28: warning: 'metadata' is
    deprecated: first deprecated in iOS 9 - Use CGImageSourceCopyPropertiesAtIndex() to retrieve metadata from an image returned by the PHImageManager from the Photos
    framework instead [-Wdeprecated-declarations]
      168 |     return [representation metadata];
          |                            ^
    In module 'AssetsLibrary' imported from
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/SYPictureMetadata/SYMetadata.m:14:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/AssetsLibrary.framework/Hea
    ders/ALAssetRepresentation.h:56:1: note: 'metadata' has been explicitly marked deprecated here
       56 | - (NSDictionary *)metadata AL_DEPRECATED(4, "Use CGImageSourceCopyPropertiesAtIndex() to retrieve metadata from an image returned by the PHImageManager from the
       Photos framework instead");
          | ^
    12 warnings generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/CompressFileHandler.m:109:16: warning: unused variable 'swf'
    [-Wunused-variable]
      109 |     const char swf[3] = {'F', 'W', 'S'};
          |                ^~~
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_image_compress_common-1.0.6/ios/Classes/CompressFileHandler.m:110:16: warning: unused variable 'swc'
    [-Wunused-variable]
      110 |     const char swc[3] = {'C', 'W', 'S'};
          |                ^~~
    2 warnings generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_local_notifications-17.2.4/ios/Classes/FlutterLocalNotificationsPlugin.m:6:17: warning: method definition
    for 'setRegisterPlugins:' not found [-Wincomplete-implementation]
        6 | @implementation FlutterLocalNotificationsPlugin {
          |                 ^
    In file included from /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_local_notifications-17.2.4/ios/Classes/FlutterLocalNotificationsPlugin.m:1:
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_local_notifications-17.2.4/ios/Classes/FlutterLocalNotificationsPlugin.h:5:1: note: method
    'setRegisterPlugins:' declared here
        5 | + (void)setRegisterPlugins:(FlutterPluginRegistrantCallback *)callback;
          | ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/flutter_phone_direct_caller-2.2.1/ios/Classes/FlutterPhoneDirectCallerPlugin.m:24:22: warning:
    'stringByAddingPercentEscapesUsingEncoding:' is deprecated: first deprecated in iOS 9.0 - Use -stringByAddingPercentEncodingWithAllowedCharacters: instead, which always
    uses the recommended UTF-8 encoding, and which encodes for a specific URL component or subcomponent since each URL component or subcomponent has different rules for what
    characters are valid. [-Wdeprecated-declarations]
       24 |     number = [number stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
          |                      ^
    In module 'UIKit' imported from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Target Support
    Files/flutter_phone_direct_caller/flutter_phone_direct_caller-prefix.pch:2:
    In module 'Foundation' imported from
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h
    :8:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/Foundation.framework/Header
    s/NSURL.h:652:1: note: 'stringByAddingPercentEscapesUsingEncoding:' has been explicitly marked deprecated here
      652 | - (nullable NSString *)stringByAddingPercentEscapesUsingEncoding:(NSStringEncoding)enc API_DEPRECATED("Use -stringByAddingPercentEncodingWithAllowedCharacters:
      instead, which always uses the recommended UTF-8 encoding, and which encodes for a specific URL component or subcomponent since each URL component or subcomponent has
      different rules for what characters are valid.", macos(10.0,10.11), ios(2.0,9.0), watchos(2.0,2.0), tvos(9.0,9.0));
          | ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/geolocator_apple-2.3.9/ios/Classes/GeolocatorPlugin.m:187:21: warning: 'openURL:' is deprecated: first deprecated
    in iOS 10.0 [-Wdeprecated-declarations]
      187 |                     openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString]];
          |                     ^~~~~~~
          |                     openURL:options:completionHandler:
    In module 'UIKit' imported from /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Pods/Target Support Files/geolocator_apple/geolocator_apple-prefix.pch:2:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.2.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIA
    pplication.h:97:1: note: 'openURL:' has been explicitly marked deprecated here
       97 | - (BOOL)openURL:(NSURL*)url API_DEPRECATED_WITH_REPLACEMENT("openURL:options:completionHandler:", ios(2.0, 10.0)) API_UNAVAILABLE(visionos, watchos);
          | ^
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/google_maps_flutter_ios-2.13.2/ios/Classes/FLTGoogleMapTileOverlayController.m:100:62: warning: implicit
    conversion from enumeration type 'enum CGImageAlphaInfo' to different enumeration type 'CGBitmapInfo' (aka 'enum CGBitmapInfo') [-Wenum-conversion]
       99 |     CGContextRef context = CGBitmapContextCreate(nil, tile.size.width, tile.size.height, 8, 0,
          |                            ~~~~~~~~~~~~~~~~~~~~~
      100 |                                                  colorSpace, kCGImageAlphaPremultipliedLast);
          |                                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1 warning generated.
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/permission_handler_apple-9.4.7/ios/Classes/strategies/PhonePermissionStrategy.m:49:35: warning:
    'subscriberCellularProvider' is deprecated: first deprecated in iOS 12.0 [-Wdeprecated-declarations]
       49 |     CTCarrier *carrier = [netInfo subscriberCellularProvider];
          |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~
          |                                   serviceSubscriberCellularProviders
    In module 'CoreTelephony' imported from
    /Users/premiersalesprivateltd/.pub-cache/hosted/pub.dev/permission_handler_apple-9.4.7/ios/Classes/strategies/PhonePermissionStrategy.m:8:
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers
    /CTTelephonyNetworkInfo.h:114:50: note: property 'subscriberCellularProvider' is declared deprecated here
      114 | @property(readonly, retain, nullable) CTCarrier *subscriberCellularProvider API_DEPRECATED_WITH_REPLACEMENT("serviceSubscriberCellularProviders", ios(4.0, 12.0))
      API_UNAVAILABLE(macos);
          |                                                  ^
    /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers
    /CTTelephonyNetworkInfo.h:114:50: note: 'subscriberCellularProvider' has been explicitly marked deprecated here
    1 warning generated.
    /* com.apple.actool.document.warnings */
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/(null)[2d][Icon-App-50x50@1x.png]: warning: The app icon set "AppIcon" has
    6 unassigned children.
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/(null)[2d][Icon-App-50x50@1x.png]: warning: The app icon set "AppIcon" has
    6 unassigned children.
    /* com.apple.actool.compilation-results */
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/DerivedSources/GeneratedAssetSymbols-Index.plist
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/DerivedSources/GeneratedAssetSymbols.h
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/DerivedSources/GeneratedAssetSymbols.swift

    /* com.apple.actool.document.warnings */
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/(null)[2d][Icon-App-50x50@1x.png]: warning: The app icon set "AppIcon" has
    6 unassigned children.
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/(null)[2d][Icon-App-50x50@1x.png]: warning: The app icon set "AppIcon" has
    6 unassigned children.
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/(null)[2d][Icon-App-50x50@1x.png]: warning: The app icon set "AppIcon" has
    6 unassigned children.
    /* com.apple.actool.document.notices */
    /Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/Assets.xcassets:./AppIcon.appiconset/[][ipad][76x76][][][1x][][][][]: notice: 76x76@1x app icons only apply to
    iPad apps targeting releases of iOS prior to 10.0.
    /* com.apple.actool.compilation-results */
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/assetcatalog_generated_info.plist_thinned
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/assetcatalog_output/thinned/AppIcon60x60@2x.png
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/assetcatalog_output/thinned/AppIcon76x76@2x~ipad.png
    /Users/premiersalesprivateltd/Library/Developer/Xcode/DerivedData/Runner-ftermjyvosjnlxayrycvjlkhyawp/Build/Intermediates.noindex/Runner.build/Debug-prod-iphonesimulator/
    Runner.build/assetcatalog_output/thinned/Assets.car

    error: Build input file cannot be found: '/Volumes/Mac Online/UProjESSClone/Untitled/ESS/ios/Runner/GoogleService-Info.plist'. Did you forget to declare this file as an
    output of a script phase or custom build rule which produces it? (in target 'Runner' from project 'Runner')
    note: Run script build phase 'Run Script' will be run during every build because the option to run the script phase "Based on dependency analysis" is unchecked. (in
    target 'Runner' from project 'Runner')
    note: Run script build phase 'Thin Binary' will be run during every build because the option to run the script phase "Based on dependency analysis" is unchecked. (in
    target 'Runner' from project 'Runner')
    warning: Run script build phase 'Create Symlinks to Header Folders' will be run during every build because it does not specify any outputs. To address this issue, either
    add output dependencies to the script phase, or configure it to run in every build by unchecking "Based on dependency analysis" in the script phase. (in target
    'BoringSSL-GRPC' from project 'Pods')
    warning: Run script build phase 'Create Symlinks to Header Folders' will be run during every build because it does not specify any outputs. To address this issue, either
    add output dependencies to the script phase, or configure it to run in every build by unchecking "Based on dependency analysis" in the script phase. (in target 'abseil'
    from project 'Pods')
    warning: Run script build phase 'Create Symlinks to Header Folders' will be run during every build because it does not specify any outputs. To address this issue, either
    add output dependencies to the script phase, or configure it to run in every build by unchecking "Based on dependency analysis" in the script phase. (in target
    'gRPC-Core' from project 'Pods')
    warning: Run script build phase 'Create Symlinks to Header Folders' will be run during every build because it does not specify any outputs. To address this issue, either
    add output dependencies to the script phase, or configure it to run in every build by unchecking "Based on dependency analysis" in the script phase. (in target 'gRPC-C++'
    from project 'Pods')

Could not build the application for the simulator.
Error launching application on iPhone 14 Pro.