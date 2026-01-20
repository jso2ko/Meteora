import SwiftUI

struct ErrorDisplay: View {
    let error: String
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: .moderate) {
            // Icon
            Image(systemName: .exclamationIcon)
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            
            // Message
            Text(error)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            
            // Button
            Button(action: action) {
                Text("Retry")
            }
            .buttonStyle(.borderedProminent)
            .tint(.accent)
        }
        .padding()
        .transition(.opacity.combined(with: .scale))
    }
}
