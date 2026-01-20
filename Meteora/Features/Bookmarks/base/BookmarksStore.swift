import SwiftUI
import SwiftData
import Observation

@MainActor
@Observable class BookmarksStore {
    private var modelContext: ModelContext?
    
    var bookmarkedItems: [BookmarkedItem] = []
    
    func setModelContext(to context: ModelContext) {
        modelContext = context
        fetchBookmarks()
    }
    
    func isBookmarked(id: Int, mediaType: String) -> Bool {
        bookmarkedItems.contains {
            $0.id == id && $0.mediaType == mediaType
        }
    }
    
    func getBookmarkedIds(for mediaType: String) -> [Int] {
        bookmarkedItems
            .filter { $0.mediaType == mediaType }
            .map { $0.id }
    }
    
    func fetchBookmarks() {
        guard let context = modelContext else { return }
        
        let descriptor = FetchDescriptor<BookmarkedItem>(
            sortBy: [SortDescriptor(\.addedAt, order: .reverse)]
        )
        
        do {
            bookmarkedItems = try context.fetch(descriptor)
        } catch {
            bookmarkedItems = []
        }
    }
    
    func toggleBookmark(
        id: Int,
        title: String,
        mediaType: String,
        posterPath: String?,
        backdropPath: String?,
        overview: String,
        releaseDate: String,
        voteAverage: Double
    ) {
        guard let context = modelContext else { return }
        
        if let existingBookmark = bookmarkedItems.first(
            where: { $0.id == id && $0.mediaType == mediaType }
        ) {
            context.delete(existingBookmark)
        } else {
            let newBookmark = BookmarkedItem(
                id: id,
                title: title,
                mediaType: mediaType,
                posterPath: posterPath,
                backdropPath: backdropPath,
                overview: overview,
                releaseDate: releaseDate,
                voteAverage: voteAverage
            )
            
            context.insert(newBookmark)
        }
        
        do {
            try context.save()
            fetchBookmarks()
        } catch {
            print(error.localizedDescription)
        }
    }
}
