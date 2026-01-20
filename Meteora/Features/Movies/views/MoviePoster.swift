import SwiftUI

struct MoviePoster: View {
    let movie: Movie
    let bookmarks: BookmarksStore
    
    @State private var isBookmarked = false
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Image
            AsyncImage(
                url: WebConfig.imageURL(
                    for: movie.posterPath, width: .posterWidth
                )
            ) { phase in
                Group {
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .fixedAspectRatio(.standardAspectRatio)
                            .transition(.opacity.animation(.easeInOut))
                        
                    default:
                        PlaceholderPoster()
                    }
                }
            }
            .rectangularClipShape()
            .posterShadow()
            
            // Bookmark
            Button {
                withAnimation {
                    toggleBookmark()
                }
            } label: {
                Image(
                    systemName: isBookmarked
                    ? .bookmarkIcon.filled()
                    : .bookmarkIcon
                )
                .circularBookmarkButtonStyle(
                    color: isBookmarked ? .accent : .white
                )
            }
            .buttonStyle(.plain)
            .padding(.narrow)
        }
        .onAppear {
            updateBookmarkStatus()
        }
        .onChange(of: bookmarks.bookmarkedItems) {
            updateBookmarkStatus()
        }
    }
    
    // Helpers
    private func updateBookmarkStatus() {
        withAnimation {
            isBookmarked = bookmarks.isBookmarked(
                id: movie.id, mediaType: .movieCategory
            )
        }
    }
    
    private func toggleBookmark() {
        bookmarks.toggleBookmark(
            id: movie.id,
            title: movie.title,
            mediaType: .movieCategory,
            posterPath: movie.posterPath,
            backdropPath: movie.backdropPath,
            overview: movie.overview,
            releaseDate: movie.releaseDate ?? "",
            voteAverage: movie.voteAverage
        )
    }
}
