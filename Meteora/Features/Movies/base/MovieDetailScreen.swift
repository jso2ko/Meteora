import SwiftUI

struct MovieDetailScreen: View {
    let movieId: Int
    let bookmarks: BookmarksStore
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var movie: MovieDetail?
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
                            await loadMovieDetails()
                        }
                    }
                    
                } else if let movie = movie {
                    VStack(alignment: .leading) {
                        // Backdrop
                        TitleBackdrop(
                            title: movie.title,
                            backdropPath: movie.backdropPath,
                            releaseDate: movie.releaseDate,
                            voteAverage: movie.voteAverage,
                            runtime: movie.runtime
                        )
                        
                        VStack(alignment: .leading, spacing: .broad) {
                            // Bookmark
                            BookmarkButton(
                                isBookmarked: isBookmarked,
                                action: toggleBookmark
                            )
                            
                            // Overview
                            if !movie.overview.isEmpty {
                                OverviewText(overview: movie.overview)
                            }
                            
                            // Genres
                            if !movie.genres.isEmpty {
                                GenresRow(genres: movie.genres)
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
            await loadMovieDetails()
        }
        .onChange(of: bookmarks.bookmarkedItems) {
            updateBookmarkStatus()
        }
    }
    
    // Helpers
    private func loadMovieDetails() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let client = NetworkClient.shared
            async let movieTask = client.fetchMovieDetail(id: movieId)
            async let castTask = client.fetchMovieCredits(id: movieId)
            async let videosTask = client.fetchMovieVideos(id: movieId)
            async let providersTask = client.fetchMovieWatchProviders(id: movieId)
            
            let (fetchedMovie, fetchedCast, fetchedVideos, fetchedProviders) =
            try await (movieTask, castTask, videosTask, providersTask)
            
            movie = fetchedMovie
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
            id: movieId, mediaType: .movieCategory
        )
    }
    
    private func toggleBookmark() {
        guard let movie = movie else { return }
        bookmarks.toggleBookmark(
            id: movie.id,
            title: movie.title,
            mediaType: .movieCategory,
            posterPath: movie.posterPath,
            backdropPath: movie.backdropPath,
            overview: movie.overview,
            releaseDate: movie.releaseDate ?? "",
            voteAverage: movie.voteAverage
        )
    }
}
