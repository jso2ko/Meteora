import SwiftUI

struct PlaceholderPoster: View {
    var body: some View {
        Rectangle()
            .fill(.gray.opacity(.extraLight))
            .fixedAspectRatio(.standardAspectRatio)
            .overlay {
                Image(systemName: .photoIcon)
                    .font(.largeTitle)
                    .foregroundStyle(.gray.opacity(.medium))
            }
    }
}

struct PlaceholderBackdrop: View {
    var body: some View {
        Rectangle()
            .fill(.gray.opacity(.extraLight))
            .fixedAspectRatio(.wideAspectRatio)
    }
}

struct PlaceholderProfile: View {
    var body: some View {
        Rectangle()
            .fill(.gray.opacity(.extraLight))
            .overlay {
                Image(systemName: .personIcon)
                    .font(.largeTitle)
                    .foregroundStyle(.gray.opacity(.medium))
            }
    }
}

struct PlaceholderLogo: View {
    var body: some View {
        Rectangle()
            .fill(.gray.opacity(.extraLight))
            .equalDimensions(of: .logoSize)
            .rectangularClipShape()
    }
}

struct PlaceholderGallery: View {
    var body: some View {
        Rectangle()
            .fill(.gray.opacity(.extraLight))
            .galleryDimensions()
            .rectangularClipShape()
    }
}
