import SwiftUI

struct FilmographyGrid: View {
    let filmography: [CombinedCredit]
    let bookmarks: BookmarksStore
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var body: some View {
        VStack(alignment: .leading, spacing: .compact) {
            Text("Known For")
                .detailHeadlineStyle()
            
            LazyVGrid(
                columns: .gridColumns(checking: horizontalSizeClass),
                spacing: .compact
            ) {
                ForEach(filmography, id: \.uniqueId) { credit in
                    CreditPoster(
                        credit: credit,
                        bookmarks: bookmarks
                    )
                }
            }
        }
    }
}
