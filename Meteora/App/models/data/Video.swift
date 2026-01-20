import Foundation

struct Video: Identifiable, Codable {
    let id: String
    let key: String
    let name: String
    let site: String
    let type: String
    let official: Bool
}

struct VideosResponse: Codable {
    let results: [Video]
}
