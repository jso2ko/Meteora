import Foundation

struct CombinedCredit: Identifiable, Codable {
    let id: Int
    let mediaType: String
    let title: String?
    let name: String?
    let posterPath: String?
    let voteAverage: Double
    let popularity: Double
    let releaseDate: String?
    let firstAirDate: String?
    let creditId: String?
    
    var uniqueId: String {
        creditId ?? "\(id)-\(mediaType)"
    }
    
    var displayTitle: String {
        title ?? name ?? "Unknown"
    }
    
    var displayDate: String? {
        releaseDate ?? firstAirDate
    }
}

struct CombinedCreditsResponse: Codable {
    let cast: [CombinedCredit]
}
