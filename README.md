# Linkage promotion sample

This sample showcases the difference in linkage behavior between SwiftPM's build and the equivalent build of the package using Xcode build:
* SwiftPM's build will duplicate machine code
* While an Xcode build will promote transitive libraries to be dynamic libraries if necessary to avoid machine code duplication

Run with
```
swift run
# Unhappy ObjC runtime due to class duplication
0
0
1
0
```
to see SwiftPM behavior and with:
```
xcodebuild clean build -scheme executable -destination 'generic/platform=macOS' -derivedDataPath dd ARCHS=arm64
dd/Build/Products/Debug/executable
0
1
2
3
```
to see Xcode build behavior
