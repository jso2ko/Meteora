import SwiftUI

struct SeriesDetailScreen: View {
    let seriesId: Int
    let bookmarks: BookmarksStore
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var series: SeriesDetail?
    @State private var cast: [CastMember] = []
    @State private var trailerKey: String?
    @State private var watchProviders: WatchProviderResults?
    @State private var isLoading = true
    @State private var errorMessage: String?
    @State private var isBookmarked = false
    @State private var selectedCastMember: CastMember?
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            ScrollView {
                if isLoading {
                    // Progress
                    ProgressView()
                        .maxDimensions()
                    
                } else if let error = errorMessage {
                    // Error
                    ErrorDisplay(error: error) {
                        Task {
                            await loadSeriesDetails()
                        }
                    }
                    
                } else if let series = series {
                    VStack(alignment: .leading) {
                        // Backdrop
                        TitleBackdrop(
                            title: series.name,
                            backdropPath: series.backdropPath,
                            releaseDate: series.firstAirDate,
                            voteAverage: series.voteAverage,
                            seasons: series.numberOfSeasons,
                            episodes: series.numberOfEpisodes
                        )
                        
                        VStack(alignment: .leading, spacing: .broad) {
                            // Bookmark
                            BookmarkButton(
                                isBookmarked: isBookmarked,
                                action: toggleBookmark
                            )
                            
                            // Overview
                            if !series.overview.isEmpty {
                                OverviewText(overview: series.overview)
                            }
                            
                            // Genres
                            if !series.genres.isEmpty {
                                GenresRow(genres: series.genres)
                            }
                            
                            // Trailer
                            if let trailerKey = trailerKey {
                                TrailerVideo(key: trailerKey)
                            }
                            
                            // Cast
                            if !cast.isEmpty {
                                CastRow(
                                    selectedCastMember: $selectedCastMember,
                                    cast: cast
                                )
                            }
                            
                            // Watch Providers
                            if let providers = watchProviders {
                                ProvidersPanel(providers: providers)
                            }
                        }
                        .padding()
                    }
                }
            }
            .scrollIndicators(.hidden)
            .simultaneousGesture(
                DragGesture(minimumDistance: 20, coordinateSpace: .local)
                    .onEnded { value in
                        let horizonalAmount = value.translation.width
                        let verticalAmount = value.translation.height
                        
                        if abs(horizonalAmount) > abs(verticalAmount)
                            && horizonalAmount > 50 {
                            dismiss()
                        }
                    }
            )
            
            // Back
            BackButton(action: { dismiss() })
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $selectedCastMember) { member in
            // Profile
            ProfileDetailScreen(
                castMember: member,
                bookmarks: bookmarks
            )
        }
        .task {
            await loadSeriesDetails()
        }
        .onChange(of: bookmarks.bookmarkedItems) {
            updateBookmarkStatus()
        }
    }
    
    // Helpers
    private func loadSeriesDetails() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let client = NetworkClient.shared
            async let seriesTask = client.fetchSeriesDetail(id: seriesId)
            async let castTask = client.fetchSeriesCredits(id: seriesId)
            async let videosTask = client.fetchSeriesVideos(id: seriesId)
            async let providersTask = client.fetchSeriesWatchProviders(id: seriesId)
            
            let (fetchedSeries, fetchedCast, fetchedVideos, fetchedProviders) =
            try await (seriesTask, castTask, videosTask, providersTask)
            
            series = fetchedSeries
            cast = fetchedCast
            trailerKey = fetchedVideos.first?.key
            watchProviders = fetchedProviders
            updateBookmarkStatus()
            isLoading = false
        } catch {
            errorMessage = StatusMessage.loadDetailFailure
            isLoading = false
        }
    }
    
    private func updateBookmarkStatus() {
        isBookmarked = bookmarks.isBookmarked(
            id: seriesId, mediaType: .seriesCategory
        )
    }
    
    private func toggleBookmark() {
        guard let series = series else { return }
        bookmarks.toggleBookmark(
            id: series.id,
            title: series.name,
            mediaType: .seriesCategory,
            posterPath: series.posterPath,
            backdropPath: series.backdropPath,
            overview: series.overview,
            releaseDate: series.firstAirDate ?? "",
            voteAverage: series.voteAverage
        )
    }
}
