import SwiftUI

struct MoviesExhibit: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    let name: String
    let movies: [Movie]
    let bookmarks: BookmarksStore
    
    var body: some View {
        VStack(alignment: .leading, spacing: .compact) {
            // Name
            Text(name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.accent)
                .padding(.horizontal)
            
            // Grid
            LazyVGrid(
                columns: .gridColumns(checking: horizontalSizeClass),
                spacing: .compact
            ) {
                ForEach(movies) { movie in
                    NavigationLink(value: movie) {
                        MoviePoster(movie: movie, bookmarks: bookmarks)
                            .id(movie.id)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}
