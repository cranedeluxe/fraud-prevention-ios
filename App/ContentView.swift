import SwiftUI
import UIKit

// Fraud Prevention and Account Takeover Protection starter for iOS. Runs the FaceOnLive engine on the device.
struct ContentView: View {
    @StateObject private var model = CaptureModel(useCase: "fraud-prevention-account-takeover")

    var body: some View {
        VStack(spacing: 16) {
            Text("Fraud Prevention and Account Takeover Protection")
                .font(.title2)
                .bold()
            Text(model.status)
                .multilineTextAlignment(.center)
            Button("Start check") {
                // Replace with your capture flow. The images are read from the asset catalog here.
                guard let probe = UIImage(named: "probe"),
                      let reference = UIImage(named: "reference") else {
                    model.status = "Add 'probe' and 'reference' images to Assets to try the check."
                    return
                }
                model.verify(probe: probe, reference: reference)
            }
            .buttonStyle(.borderedProminent)
            .disabled(model.isBusy)
        }
        .padding()
        .onAppear { model.activate() }
    }
}
