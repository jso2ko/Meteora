import SwiftUI

struct MoviesGridScreen: View {
    let bookmarks: BookmarksStore
    
    @State private var collections: [(name: String, movies: [Movie])] = []
    @State private var isLoading = true
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationStack {
            Group {
                if isLoading {
                    // Progress
                    ProgressView(StatusMessage.progress)
                        .tint(.accent)
                    
                } else if let error = errorMessage {
                    // Error
                    ErrorDisplay(error: error) {
                        Task {
                            await loadCollections()
                        }
                    }
                    
                } else {
                    // Content
                    ScrollView {
                        VStack(alignment: .leading, spacing: .expansive) {
                            ForEach(collections.indices, id: \.self) {
                                index in
                                MoviesExhibit(
                                    name: collections[index].name,
                                    movies: collections[index].movies,
                                    bookmarks: bookmarks
                                )
                                .transitionOpacityMovement()
                            }
                        }
                        .padding(.vertical)
                    }
                    .scrollIndicators(.hidden)
                }
            }
            .flowAnimation(value: isLoading)
            .flowAnimation(value: collections.count)
            .navigationTitle("Curated Movies")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await loadCollections()
                        }
                    } label: {
                        Image(systemName: .arrowIcon)
                            .foregroundStyle(.accent)
                    }
                    .disabled(isLoading)
                }
            }
            .navigationDestination(for: Movie.self) { movie in
                MovieDetailScreen(
                    movieId: movie.id,
                    bookmarks: bookmarks
                )
            }
            .task {
                await loadCollections()
            }
        }
    }
    
    // Helpers
    private func loadCollections() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let mediaManager = MediaManager.shared
            
            let bookmarkedIds = bookmarks.getBookmarkedIds(
                for: .movieCategory
            )
            
            collections = try await mediaManager.generateMovieCollections(
                using: bookmarkedIds
            )
            
            isLoading = false
        } catch {
            errorMessage = StatusMessage.loadCollectionFailure
            isLoading = false
        }
    }
}
