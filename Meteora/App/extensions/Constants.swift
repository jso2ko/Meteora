import SwiftUI

extension CGFloat {
    // Button
    static let backButtonSize: CGFloat = 44
    static let playButtonSize: CGFloat = 60
}

extension String {
    // Icon
    static let arrowIcon = "arrow.clockwise"
    static let bookmarkIcon = "bookmark"
    static let chevronIcon = "chevron.left"
    static let exclamationIcon = "exclamationmark.triangle"
    static let filmIcon = "film"
    static let personIcon = "person".filled()
    static let photoIcon = "photo"
    static let playIcon = "play".circled().filled()
    static let starIcon = "star".filled()
    static let tvIcon = "tv"
    static let xmarkIcon = "xmark".circled().filled()
}

extension Int {
    // Image
    static let profileWidth = 185
    static let posterWidth = 500
    static let backdropWidth = 1280
    
    // Integer
    static let maxItemResults = 60
    static let convertedTimeUnits = 60
}

extension String {
    // Key
    static let lastRefreshKey = "lastCollectionRefresh"
    static let movieCollectionsKey = "movieCollections"
    static let seriesCollectionsKey = "seriesCollections"
    
    // Media
    static let movieCategory = "movie"
    static let seriesCategory = "tv"
}

extension CGFloat {
    // Profile
    static let castCardWidth: CGFloat = 100
    static let castCardHeight: CGFloat = 150
    
    // Provider
    static let logoSize: CGFloat = 50
    
    // Ratio
    static let standardAspectRatio: CGFloat = 2/3
    static let wideAspectRatio: CGFloat = 16/9
    
    // Span
    static let micro: CGFloat = 2
    static let subtle: CGFloat = 4
    static let narrow: CGFloat = 8
    static let compact: CGFloat = 12
    static let moderate: CGFloat = 16
    static let broad: CGFloat = 24
    static let expansive: CGFloat = 32
}

extension Int {
    // Text
    static let biographyLineLimit = 6
}

extension Double {
    // Weight
    static let thin = 0.1
    static let extraLight = 0.2
    static let light = 0.3
    static let regular = 0.4
    static let medium = 0.5
    static let semiDark = 0.6
    static let extraDark = 0.8
}
