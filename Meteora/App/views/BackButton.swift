import SwiftUI

struct BackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: .chevronIcon)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .equalDimensions(of: .backButtonSize)
                .background(.ultraThinMaterial, in: Circle())
                .background(Circle().fill(.black.opacity(.light)))
        }
        .padding(.leading, .compact)
        .padding(.top, .narrow)
    }
}
