import Foundation

enum WebConfig {
    case movies(endpoint: String, page: Int)
    case moviesByGenre(genreId: Int, page: Int)
    case movieDetail(id: Int)
    case movieCredits(id: Int)
    case movieVideos(id: Int)
    case movieWatchProviders(id: Int)
    
    case series(endpoint: String, page: Int)
    case seriesByGenre(genreId: Int, page: Int)
    case seriesDetail(id: Int)
    case seriesCredits(id: Int)
    case seriesVideos(id: Int)
    case seriesWatchProviders(id: Int)
    
    case personDetail(id: Int)
    case personImages(id: Int)
    case personCredits(id: Int)
    
    // Replace with valid API key
    private var apiKey: String { "YOUR_TMDB_KEY_HERE" }
    private var baseURL: String { "https://api.themoviedb.org/3" }
    
    static var videoBaseURL: String { "https://youtube.com/watch?v=" }
    
    static func imageURL(for path: String?, width: Int) -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w\(width)\(path)")
    }
    
    static func videoURL(with key: String) -> URL? {
        URL(string: "https://youtube.com/watch?v=\(key)")
    }
    
    static func thumbnailURL(with key: String) -> URL? {
        URL(string: "https://img.youtube.com/vi/\(key)/maxresdefault.jpg")
    }
    
    static func endpoints(isAuto: Bool, isMovie: Bool) -> [String] {
        let primaryEndpoints = ["popular", "top_rated"]
        let movieEndpoints = ["now_playing", "upcoming"]
        let tvEndpoints = ["on_the_air", "airing_today"]
        
        if isAuto {
            return primaryEndpoints + (isMovie ? movieEndpoints : tvEndpoints)
        } else {
            return primaryEndpoints
        }
    }
    
    func url() -> URL? {
        var components = URLComponents(string: baseURL)
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "api_key", value: apiKey)
        ]
        
        switch self {
        case .movies(let endpoint, let page):
            components?.path += "/movie/\(endpoint)"
            queryItems.append(URLQueryItem(name: "page", value: "\(page)"))
            
        case .moviesByGenre(let genreId, let page):
            components?.path += "/discover/movie"
            queryItems.append(contentsOf: [
                URLQueryItem(name: "with_genres", value: "\(genreId)"),
                URLQueryItem(name: "sort_by", value: "popularity.desc"),
                URLQueryItem(name: "page", value: "\(page)")
            ])
            
        case .movieDetail(let id):
            components?.path += "/movie/\(id)"
            
        case .movieCredits(let id):
            components?.path += "/movie/\(id)/credits"
            
        case .movieVideos(let id):
            components?.path += "/movie/\(id)/videos"
            
        case .movieWatchProviders(let id):
            components?.path += "/movie/\(id)/watch/providers"
            
        case .series(let endpoint, let page):
            components?.path += "/tv/\(endpoint)"
            queryItems.append(URLQueryItem(name: "page", value: "\(page)"))
            
        case .seriesByGenre(let genreId, let page):
            components?.path += "/discover/tv"
            queryItems.append(contentsOf: [
                URLQueryItem(name: "with_genres", value: "\(genreId)"),
                URLQueryItem(name: "sort_by", value: "popularity.desc"),
                URLQueryItem(name: "page", value: "\(page)")
            ])
            
        case .seriesDetail(let id):
            components?.path += "/tv/\(id)"
            
        case .seriesCredits(let id):
            components?.path += "/tv/\(id)/credits"
            
        case .seriesVideos(let id):
            components?.path += "/tv/\(id)/videos"
            
        case .seriesWatchProviders(let id):
            components?.path += "/tv/\(id)/watch/providers"
            
        case .personDetail(let id):
            components?.path += "/person/\(id)"
            
        case .personImages(let id):
            components?.path += "/person/\(id)/images"
            
        case .personCredits(let id):
            components?.path += "/person/\(id)/combined_credits"
        }
        
        components?.queryItems = queryItems
        return components?.url
    }
}
