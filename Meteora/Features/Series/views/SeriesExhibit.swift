import SwiftUI

struct SeriesExhibit: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    let name: String
    let series: [Series]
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
                ForEach(series) { show in
                    NavigationLink(value: show) {
                        SeriesPoster(show: show, bookmarks: bookmarks)
                            .id(show.id)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}
