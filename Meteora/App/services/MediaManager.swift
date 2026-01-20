import Foundation

@MainActor
class MediaManager {
    static let shared = MediaManager()
    
    private let client = NetworkClient.shared
    private let curator = CollectionCurator.shared
    private init() {}
    
    // Movies
    private func getCachedMovieCollections() -> [
        (name: String, movies: [Movie])
    ]? {
        return nil
    }
    
    func generateMovieCollections(
        using bookmarkedMovieIds: [Int]
    ) async throws -> [(name: String, movies: [Movie])] {
        if !curator.shouldRefresh(),
           let cached = getCachedMovieCollections() {
            return cached
        }
        
        let personalized = WebConfig.endpoints(isAuto: false, isMovie: true)
        let automated = WebConfig.endpoints(isAuto: true, isMovie: true)
        
        let collections = try await curator.generateCollections(
            collectionNames: CustomCollection.movieCollectionNames,
            bookmarkedIds: bookmarkedMovieIds,
            generatePersonalized: { userIds in
                try await curator.generatePersonalizedCollection(
                    bookmarkedIds: bookmarkedMovieIds,
                    usedIds: userIds,
                    genres: CustomCollection.movieGenres,
                    endpoints: personalized,
                    fetchByGenre: client.fetchMoviesByGenre,
                    fetchByEndpoint: client.fetchMovies,
                    getId: { $0.id }
                )
            },
            generateAutoCurated: { userIds in
                try await curator.generateAutoCuratedCollection(
                    usedIds: userIds,
                    genres: CustomCollection.movieGenres,
                    endpoints: automated,
                    fetchByGenre: client.fetchMoviesByGenre,
                    fetchByEndpoint: client.fetchMovies,
                    getId: { $0.id }
                )
            },
            getId: { $0.id }
        )
        
        curator.cache(
            collections, key: .movieCollectionsKey, getId: { $0.id }
        )
        
        curator.markRefreshed()
        return collections.map { (name: $0.name, movies: $0.items) }
    }
    
    // Series
    private func getCachedSeriesCollections() -> [
        (name: String, series: [Series])
    ]? {
        return nil
    }
    
    func generateSeriesCollections(
        using bookmarkedSeriesIds: [Int]
    ) async throws -> [(name: String, series: [Series])] {
        if !curator.shouldRefresh(),
            let cached = getCachedSeriesCollections() {
            return cached
        }
        
        let personalized = WebConfig.endpoints(isAuto: false, isMovie: false)
        let automated = WebConfig.endpoints(isAuto: true, isMovie: false)
        
        let collections = try await curator.generateCollections(
            collectionNames: CustomCollection.seriesCollectionNames,
            bookmarkedIds: bookmarkedSeriesIds,
            generatePersonalized: { userIds in
                try await curator.generatePersonalizedCollection(
                    bookmarkedIds: bookmarkedSeriesIds,
                    usedIds: userIds,
                    genres: CustomCollection.seriesGenres,
                    endpoints: personalized,
                    fetchByGenre: client.fetchSeriesByGenre,
                    fetchByEndpoint: client.fetchSeries,
                    getId: { $0.id }
                )
            },
            generateAutoCurated: { userIds in
                try await curator.generateAutoCuratedCollection(
                    usedIds: userIds,
                    genres: CustomCollection.seriesGenres,
                    endpoints: automated,
                    fetchByGenre: client.fetchSeriesByGenre,
                    fetchByEndpoint: client.fetchSeries,
                    getId: { $0.id }
                )
            },
            getId: { $0.id }
        )
        
        curator.cache(
            collections, key: .seriesCollectionsKey, getId: { $0.id }
        )
        
        curator.markRefreshed()
        return collections.map { (name: $0.name, series: $0.items) }
    }
}
