import SwiftUI
import SwiftData

struct NavigationTabs: View {
    @Environment(\.modelContext) private var modelContext
    @State private var bookmarks = BookmarksStore()
    @State private var selectedTab: SelectedTab = .movies
    
    private enum SelectedTab { case movies, tv, bookmarks }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Movies", systemImage: .filmIcon, value: .movies) {
                MoviesGridScreen(bookmarks: bookmarks)
            }
            
            Tab("TV", systemImage: .tvIcon, value: .tv) {
                SeriesGridScreen(bookmarks: bookmarks)
            }
            
            Tab("Bookmarks", systemImage: .bookmarkIcon.filled(), value: .bookmarks) {
                BookmarksScreen(bookmarks: bookmarks)
            }
        }
        .tint(.accent)
        .onAppear {
            bookmarks.setModelContext(to: modelContext)
        }
    }
}
