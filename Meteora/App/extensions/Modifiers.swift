import SwiftUI

extension View {
    // Animation
    func flowAnimation<T: Equatable>(value: T) -> some View {
        animation(.easeInOut(duration: 0.3), value: value)
    }
    
    // Bookmark
    func circularBookmarkButtonStyle(color: Color) -> some View {
        font(.callout)
            .fontWeight(.semibold)
            .foregroundStyle(color)
            .padding(.narrow)
            .background(.black.opacity(.semiDark), in: Circle())
    }
    
    // Dimensions
    func equalDimensions(of size: CGFloat) -> some View {
        frame(width: size, height: size)
    }
    
    func maxDimensions() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    func galleryDimensions() -> some View {
        frame(width: 150, height: 225)
    }
    
    // Image
    func rectangularClipShape() -> some View {
        clipShape(RoundedRectangle(cornerRadius: .compact))
    }
    
    // Ratio
    func fixedAspectRatio(_ ratio: CGFloat) -> some View {
        aspectRatio(ratio, contentMode: .fill)
    }
    
    // Shadow
    func microShadow() -> some View {
        shadow(color: .black.opacity(.extraDark), radius: .micro)
    }
    
    func posterShadow() -> some View {
        shadow(
            color: .black.opacity(.light),
            radius: .narrow,
            y: .subtle
        )
    }
    
    // Text
    func detailHeadlineStyle() -> some View {
        font(.headline)
            .foregroundStyle(.accent)
    }
    
    func subheadlineLabelStyle() -> some View {
        font(.subheadline)
            .foregroundStyle(.secondary)
    }
    
    func subheadlineValueStyle() -> some View {
        font(.subheadline)
            .fontWeight(.medium)
    }
    
    // Transition
    func transitionOpacityMovement() -> some View {
        transition(.opacity.combined(with: .move(edge: .bottom)))
    }
}
