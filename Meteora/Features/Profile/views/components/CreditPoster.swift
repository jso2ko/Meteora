import SwiftUI

struct CreditPoster: View {
    let credit: CombinedCredit
    let bookmarks: BookmarksStore
    
    var body: some View {
        NavigationLink {
            if credit.mediaType == .movieCategory {
                MovieDetailScreen(movieId: credit.id, bookmarks: bookmarks)
            } else if credit.mediaType == .seriesCategory {
                SeriesDetailScreen(seriesId: credit.id, bookmarks: bookmarks)
            }
        } label: {
            VStack(alignment: .leading) {
                AsyncImage(
                    url: WebConfig.imageURL(
                        for: credit.posterPath, width: .posterWidth
                    )
                ) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .fixedAspectRatio(.standardAspectRatio)
                        
                    default: PlaceholderPoster()
                    }
                }
                .rectangularClipShape()
                .posterShadow()
            }
        }
        .buttonStyle(.plain)
    }
}
