//
//  ContentView.swift
//  sample
//
//  Created by Mushaheed Syed on 14/02/25.
//

import SwiftUI
import ReclaimInAppSdk

struct ContentView: View {
    @State private var result: ReclaimVerification.Response?
    @State private var showingAlert = false
    @State private var alertMessage = ""
    /// The `verificationUrl` of a session your backend created with Reclaim
    /// Builder for the in-app SDK.
    @State private var verificationUrl: String = ""

    var body: some View {
        VStack {
            Text("Reclaim SDK Example")
                .font(.largeTitle)
                .padding()

            Spacer()

            Text("Create a session on your backend with Reclaim Builder, then paste its verificationUrl.")
                .font(.callout)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            TextField("Verification URL", text: $verificationUrl, axis: .vertical)
                .lineLimit(1...4)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.URL)
                .textFieldStyle(.roundedBorder)
                .padding()

            Button("Start Verification") {
                Task {
                    await startVerification()
                }
            }
            .buttonStyle(BorderedProminentButtonStyle())
            .disabled(verificationUrl.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

            if let result {
                Text("Result: \(result)")
                    .padding()
            }

            Spacer()
        }
        .alert(isPresented: $showingAlert) {
            Alert(title: Text("Verification"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }

    func startVerification() async {
        do {
            let url = verificationUrl.trimmingCharacters(in: .whitespacesAndNewlines)
            // Starts the verification flow for the Builder session. Your
            // backend receives the verified result through its callback
            // subscription. This may fail if the device screen is being shared.
            let result = try await ReclaimVerification.startVerification(.url(url))
            self.result = result
        } catch ReclaimVerificationError.cancelled {
            showAlert(message: "Cancelled")
        } catch ReclaimVerificationError.dismissed {
            showAlert(message: "Cancelled by user")
        } catch ReclaimVerificationError.sessionExpired {
            // Expired or invalid session
            showAlert(message: "Session Expired")
        } catch ReclaimVerificationError.failed(let sessionId, _, let message) {
            print("failure error details (session \(sessionId): \(message)")
            Task { @MainActor in
                showAlert(message: "Something went wrong")
            }
        } catch {
            print("unexpected failure error details: \(error)")
            Task { @MainActor in
                showAlert(message: "An unexpected error occurred")
            }
        }
    }

    private func showAlert(message: LocalizedStringResource) {
        alertMessage = String(localized: message)
        showingAlert = true
    }
}

#Preview {
    ContentView()
}
