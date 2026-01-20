import Foundation

struct Series: Identifiable, Codable, Hashable {
    let id: Int
    let name: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let firstAirDate: String?
    let voteAverage: Double
    let genreIds: [Int]?
}

struct SeriesResponse: Codable {
    let results: [Series]
    let page: Int
    let totalPages: Int
}

struct SeriesDetail: Codable {
    let id: Int
    let name: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let firstAirDate: String?
    let voteAverage: Double
    let numberOfSeasons: Int?
    let numberOfEpisodes: Int?
    let genres: [Genre]
}
