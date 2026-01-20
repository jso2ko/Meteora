import Foundation

struct PersonDetail: Codable {
    let id: Int
    let name: String
    let biography: String?
    let birthday: String?
    let placeOfBirth: String?
    let profilePath: String?
    let knownForDepartment: String?
}

struct PersonImage: Identifiable, Codable {
    let filePath: String
    let width: Int
    let height: Int
    
    var id: String { filePath }
}

struct PersonImagesResponse: Codable {
    let profiles: [PersonImage]
}
