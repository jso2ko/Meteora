import SwiftUI
import SwiftData

@Model class BookmarkedItem {
    var id: Int
    var title: String
    var mediaType: String
    var posterPath: String?
    var backdropPath: String?
    var overview: String
    var releaseDate: String
    var voteAverage: Double
    var addedAt: Date
    
    init(
        id: Int,
        title: String,
        mediaType: String,
        posterPath: String?,
        backdropPath: String?,
        overview: String,
        releaseDate: String,
        voteAverage: Double
    ) {
        self.id = id
        self.title = title
        self.mediaType = mediaType
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.overview = overview
        self.releaseDate = releaseDate
        self.voteAverage = voteAverage
        self.addedAt = Date()
    }
}
