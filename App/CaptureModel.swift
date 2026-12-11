import Foundation
import FaceRecognitionKit
import UIKit

final class CaptureModel: ObservableObject {
    @Published var status = "Starting..."
    @Published var isBusy = false
    let useCase: String

    // Keep the license key out of source control, for example in the Keychain or a build secret.
    private let licenseKey = "YOUR_LICENSE_KEY"

    init(useCase: String) {
        self.useCase = useCase
    }

    func activate() {
        FaceEngine.shared.start(license: licenseKey) { code in
            DispatchQueue.main.async {
                self.status = code == 0 ? "Ready" : "Activation failed (code \(code)). Check the license key."
            }
        }
    }

    /// Compares a live photo with a reference photo for the "\(useCase)" flow.
    func verify(probe: UIImage, reference: UIImage) {
        isBusy = true
        status = "Checking..."
        FaceEngine.shared.worker.async {
            let probeImage = CameraFrameUtils.enginePreparedImage(probe)
            let refImage = CameraFrameUtils.enginePreparedImage(reference)
            var message = "No face found in one of the photos."
            if let p = FaceDetector.detect(probeImage).first,
               let r = FaceDetector.detect(refImage).first,
               let tp = FaceDetector.template(probeImage, face: p),
               let tr = FaceDetector.template(refImage, face: r) {
                let score = FaceDetector.similarity(tp, tr)
                let verdict = score >= 0.80 ? "Match" : "No match"
                message = "\(verdict) (\(String(format: "%.2f", score)))"
            }
            DispatchQueue.main.async {
                self.status = message
                self.isBusy = false
            }
        }
    }
}
