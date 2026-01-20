import SwiftUI

struct BookmarkedCard: View {
    @Binding var refreshTrigger: Bool
    let item: BookmarkedItem
    let bookmarks: BookmarksStore
    
    @State private var loadedImage: UIImage?
    @State private var isLoading = true
    @State private var hasFailed = false
    
    var body: some View {
        NavigationLink {
            if item.mediaType == .movieCategory {
                MovieDetailScreen(movieId: item.id, bookmarks: bookmarks)
            } else {
                SeriesDetailScreen(seriesId: item.id, bookmarks: bookmarks)
            }
        } label: {
            ZStack(alignment: .topTrailing) {
                Group {
                    if let image = loadedImage {
                        // Image
                        Image(uiImage: image)
                            .resizable()
                            .fixedAspectRatio(.standardAspectRatio)
                        
                    } else if hasFailed {
                        // Placeholder
                        PlaceholderPoster()
                        
                    } else {
                        // Progress
                        Rectangle()
                            .fill(.gray.opacity(.extraLight))
                            .fixedAspectRatio(.standardAspectRatio)
                            .overlay {
                                ProgressView()
                                    .tint(.accent)
                            }
                    }
                }
                .rectangularClipShape()
                
                // Bookmark
                Button {
                    withAnimation {
                        removeBookmark()
                    }
                } label: {
                    Image(systemName: .bookmarkIcon.filled())
                        .circularBookmarkButtonStyle(color: .accent)
                }
                .buttonStyle(.plain)
                .padding(.narrow)
            }
        }
        .buttonStyle(.plain)
        .task(id: refreshTrigger) {
            await loadImage()
        }
    }
    
    // Helpers
    private func loadImage() async {
        guard let url = WebConfig.imageURL(
            for: item.posterPath, width: .posterWidth
        ) else {
            hasFailed = true
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let image = UIImage(data: data) {
                await MainActor.run {
                    loadedImage = image
                    isLoading = false
                    hasFailed = false
                }
            } else {
                await MainActor.run {
                    hasFailed = true
                    isLoading = false
                }
            }
        } catch {
            await MainActor.run {
                hasFailed = true
                isLoading = false
            }
        }
    }
    
    private func removeBookmark() {
        bookmarks.toggleBookmark(
            id: item.id,
            title: item.title,
            mediaType: item.mediaType,
            posterPath: item.posterPath,
            backdropPath: item.backdropPath,
            overview: item.overview,
            releaseDate: item.releaseDate,
            voteAverage: item.voteAverage
        )
    }
}
