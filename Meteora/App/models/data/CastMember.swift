import Foundation

struct CastMember: Identifiable, Codable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    let order: Int
}

struct CreditsResponse: Codable {
    let cast: [CastMember]
}
