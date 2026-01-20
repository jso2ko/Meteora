import SwiftUI

struct SeriesPoster: View {
    let show: Series
    let bookmarks: BookmarksStore
    
    @State private var isBookmarked = false
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Image
            AsyncImage(
                url: WebConfig.imageURL(
                    for: show.posterPath, width: .posterWidth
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
                id: show.id, mediaType: .seriesCategory
            )
        }
    }
    
    private func toggleBookmark() {
        bookmarks.toggleBookmark(
            id: show.id,
            title: show.name,
            mediaType: .seriesCategory,
            posterPath: show.posterPath,
            backdropPath: show.backdropPath,
            overview: show.overview,
            releaseDate: show.firstAirDate ?? "",
            voteAverage: show.voteAverage
        )
    }
}
