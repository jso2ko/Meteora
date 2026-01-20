import SwiftUI

struct SeriesGridScreen: View {
    private let mediaManager = MediaManager.shared
    let bookmarks: BookmarksStore
    
    @State private var collections: [(name: String, series: [Series])] = []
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
                                SeriesExhibit(
                                    name: collections[index].name,
                                    series: collections[index].series,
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
            .navigationTitle("Curated TV")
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
            .navigationDestination(for: Series.self) { show in
                SeriesDetailScreen(
                    seriesId: show.id,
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
            let bookmarkedIds = bookmarks.getBookmarkedIds(
                for: .seriesCategory
            )
            
            collections = try await mediaManager.generateSeriesCollections(
                using: bookmarkedIds
            )
            
            isLoading = false
        } catch {
            errorMessage = StatusMessage.loadCollectionFailure
            isLoading = false
        }
    }
}
