# iOS Swift starter: Fraud Prevention and Account Takeover Protection

Step up authentication with a face check when a login or payment looks risky.

Use this template to explore fraud prevention and account takeover protection with the FaceOnLive SDK on iOS (Swift).

## Files

```
fraud-prevention-ios/
├── README.md
├── .gitignore
├── App/ContentView.swift
├── App/CaptureModel.swift
└── App/Info.plist
```

## Prerequisites

- Xcode, current stable release
- An iPhone with a front camera
- The FaceOnLive iOS framework from its release page

## Why this starter

- Step-up face verification for risky logins
- Liveness check before high-value payments
- Reducing account takeover from stolen credentials
- Built on the [FaceOnLive SDK](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS), written in Swift
- Includes starter Swift source files for the app

## Handling data safely

- Never commit license keys, secrets or customer images.
- Test liveness and matching with consented test data only.

## Setup

1. Download the SDK files from [Face-Recognition-SDK-iOS releases](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS/releases).
2. Request a license key from [FaceOnLive](https://solutions.faceonlive.si) and keep it out of source control.
3. Add the SDK following the integration guide in [Face-Recognition-SDK-iOS](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS).
4. Open the project in Xcode and run it on a test device.

Tip: Add a camera usage description to `Info.plist`, or the system will block the capture.

## Use case notes

A step-up check should run only when a login or payment looks risky. Decide the risk rule on your backend and open this capture page only when that rule fires.

## Related SDKs

- [Face Recognition SDK](https://solutions.faceonlive.si)
- [Face Liveness Detection SDK](https://solutions.faceonlive.si)
- [ID Card and Passport Recognition SDK](https://solutions.faceonlive.si)

## Questions

Open a discussion for questions about this sample. Engine behaviour is covered in the [Face-Recognition-SDK-iOS](https://github.com/FaceOnLive/Face-Recognition-SDK-iOS docs.
