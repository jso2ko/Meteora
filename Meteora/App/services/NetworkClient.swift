import Foundation

@MainActor
class NetworkClient {
    static let shared = NetworkClient()
    
    private init() {}
    
    private func fetch<T: Codable>(from config: WebConfig) async throws -> T {
        guard let url = config.url() else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }
    
    private func fetchPaginated(
        maxResults: Int,
        configForPage: (Int) -> WebConfig,
        extractResults: (Data) throws -> ([Any], Int)
    ) async throws -> [Any] {
        var allResults: [Any] = []
        let pagesToFetch = (maxResults + 19) / 20
        
        for page in 1...min(pagesToFetch, 10) {
            guard let url = configForPage(page).url()
            else { throw URLError(.badURL) }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            let (results, totalPages) = try extractResults(data)
            allResults.append(contentsOf: results)
            
            if allResults.count >= maxResults || page >= totalPages {
                break
            }
        }
        
        return Array(allResults.prefix(maxResults))
    }
    
    // Movies
    func fetchMovies(
        endpoint: String, maxResults: Int = .maxItemResults
    ) async throws -> [Movie] {
        let results = try await fetchPaginated(
            maxResults: maxResults,
            configForPage: { page in
                .movies(endpoint: endpoint, page: page)
            },
            extractResults: { data in
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                let response = try decoder.decode(
                    MovieResponse.self, from: data
                )
                return (response.results, response.totalPages)
            }
        )
        return results as! [Movie]
    }
    
    func fetchMoviesByGenre(
        genreId: Int, maxResults: Int = .maxItemResults
    ) async throws -> [Movie] {
        let results = try await fetchPaginated(
            maxResults: maxResults,
            configForPage: { page in
                .moviesByGenre(genreId: genreId, page: page)
            },
            extractResults: { data in
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                let response = try decoder.decode(
                    MovieResponse.self, from: data
                )
                return (response.results, response.totalPages)
            }
        )
        return results as! [Movie]
    }
    
    func fetchMovieDetail(id: Int) async throws -> MovieDetail {
        try await fetch(from: .movieDetail(id: id))
    }
    
    // Series
    func fetchSeries(
        endpoint: String, maxResults: Int = .maxItemResults
    ) async throws -> [Series] {
        let results = try await fetchPaginated(
            maxResults: maxResults,
            configForPage: { page in
                .series(endpoint: endpoint, page: page)
            },
            extractResults: { data in
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                let response = try decoder.decode(
                    SeriesResponse.self, from: data
                )
                return (response.results, response.totalPages)
            }
        )
        return results as! [Series]
    }
    
    func fetchSeriesByGenre(
        genreId: Int, maxResults: Int = .maxItemResults
    ) async throws -> [Series] {
        let results = try await fetchPaginated(
            maxResults: maxResults,
            configForPage: { page in
                .seriesByGenre(genreId: genreId, page: page)
            },
            extractResults: { data in
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                let response = try decoder.decode(
                    SeriesResponse.self, from: data
                )
                return (response.results, response.totalPages)
            }
        )
        return results as! [Series]
    }
    
    func fetchSeriesDetail(id: Int) async throws -> SeriesDetail {
        try await fetch(from: .seriesDetail(id: id))
    }
    
    // Credits
    func fetchMovieCredits(id: Int) async throws -> [CastMember] {
        let response: CreditsResponse = try await fetch(
            from: .movieCredits(id: id)
        )
        return Array(response.cast.prefix(20))
    }
    
    func fetchSeriesCredits(id: Int) async throws -> [CastMember] {
        let response: CreditsResponse = try await fetch(
            from: .seriesCredits(id: id)
        )
        return Array(response.cast.prefix(20))
    }
    
    // Videos
    func fetchMovieVideos(id: Int) async throws -> [Video] {
        let response: VideosResponse = try await fetch(
            from: .movieVideos(id: id)
        )
        
        return response.results.filter {
            $0.site == "YouTube" && $0.type == "Trailer"
        }
    }
    
    func fetchSeriesVideos(id: Int) async throws -> [Video] {
        let response: VideosResponse = try await fetch(
            from: .seriesVideos(id: id)
        )
        
        return response.results.filter {
            $0.site == "YouTube" && $0.type == "Trailer"
        }
    }
    
    // Watch Providers
    func fetchMovieWatchProviders(id: Int) async throws -> WatchProviderResults {
        let response: WatchProvidersResponse = try await fetch(
            from: .movieWatchProviders(id: id)
        )
        return response.results
    }
    
    func fetchSeriesWatchProviders(id: Int) async throws -> WatchProviderResults {
        let response: WatchProvidersResponse = try await fetch(
            from: .seriesWatchProviders(id: id)
        )
        return response.results
    }
    
    // Person
    func fetchPersonDetail(id: Int) async throws -> PersonDetail {
        try await fetch(from: .personDetail(id: id))
    }
    
    func fetchPersonImages(id: Int) async throws -> [PersonImage] {
        let response: PersonImagesResponse = try await fetch(
            from: .personImages(id: id)
        )
        return Array(response.profiles.prefix(10))
    }
    
    func fetchPersonCredits(id: Int) async throws -> [CombinedCredit] {
        let response: CombinedCreditsResponse = try await fetch(
            from: .personCredits(id: id)
        )
        
        let validCredits = response.cast
            .filter {
                $0.posterPath != nil
                && !$0.posterPath!.isEmpty
                && $0.popularity > 0
            }
            .sorted {
                $0.popularity > $1.popularity
            }
        
        var seen = Set<Int>()
        var deduplicated: [CombinedCredit] = []
        
        for credit in validCredits {
            if !seen.contains(credit.id) {
                seen.insert(credit.id)
                deduplicated.append(credit)
            }
        }
        
        return Array(deduplicated.prefix(30))
    }
}
