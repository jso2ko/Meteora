import SwiftUI

struct BookmarksScreen: View {
    let bookmarks: BookmarksStore
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var imageRefreshTrigger = false
    
    var body: some View {
        NavigationStack {
            Group {
                if bookmarkedItems.isEmpty {
                    // Empty
                    ContentUnavailableView(
                        "No Bookmarks",
                        systemImage: .bookmarkIcon.slashed(),
                        description: Text("")
                    )
                    .transition(.opacity)
                } else {
                    // Content
                    ScrollView {
                        LazyVGrid(
                            columns: .gridColumns(checking: horizontalSizeClass),
                            spacing: .compact
                        ) {
                            ForEach(bookmarkedItems) { item in
                                BookmarkedCard(
                                    refreshTrigger: $imageRefreshTrigger,
                                    item: item,
                                    bookmarks: bookmarks
                                )
                                .id(item.id)
                            }
                        }
                        .padding()
                    }
                    .scrollIndicators(.hidden)
                }
            }
            .flowAnimation(value: bookmarkedItems.count)
            .navigationTitle("Bookmarks")
            .navigationBarTitleDisplayMode(.large)
            .task {
                toggleImageRefresh()
            }
            .onChange(of: bookmarkedItems.count) { _, _ in
                toggleImageRefresh()
            }
        }
    }
    
    // Helpers
    private var bookmarkedItems: [BookmarkedItem] {
        bookmarks.bookmarkedItems
    }
    
    private func toggleImageRefresh() {
        imageRefreshTrigger.toggle()
    }
}
