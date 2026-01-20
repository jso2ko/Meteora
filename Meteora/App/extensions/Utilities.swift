import SwiftUI

extension String {
    // Extraction
    static func extractYear(from dateString: String?) -> String? {
        guard let dateString = dateString, dateString.count >= 4
        else { return nil }
        return String(dateString.prefix(4))
    }
    
    // Format
    static func formatRating(using voteAverage: Double) -> String {
        String(format: "%.1f", voteAverage)
    }
    
    static func formatMovie(using minutes: Int) -> String {
        let hours = minutes / .convertedTimeUnits
        let minutes = minutes % .convertedTimeUnits
        
        if hours > 0 && minutes > 0 {
            return "\(hours)h \(minutes)m"
        } else if hours > 0 {
            return "\(hours)h"
        } else {
            return "\(minutes)m"
        }
    }
    
    static func formatTV(_ seasons: Int, _ episodes: Int) -> String {
        "\(seasons) Season\(pluralCheck(for: seasons)) · \(episodes) Episode\(pluralCheck(for: episodes))"
    }
    
    static func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        guard let date = formatter.date(from: dateString)
        else { return dateString }
        
        formatter.dateFormat = "MMMM d, yyyy"
        return formatter.string(from: date)
    }
    
    static func pluralCheck(for value: Int) -> String {
        "\(value != 1 ? "s" : "")"
    }
}

extension LinearGradient {
    // Gradient
    static func vertical(colors: [Color]) -> LinearGradient {
        LinearGradient(
            colors: colors,
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

extension Array<GridItem> {
    // Grid
    static func gridColumns(
        checking horizontalSizeClass: UserInterfaceSizeClass?
    ) -> [GridItem] {
        let count = horizontalSizeClass == .regular ? 4 : 2
        return Array(
            repeating: GridItem(.flexible(), spacing: .compact),
            count: count
        )
    }
}

extension String {
    // Icon
    func filled() -> String { "\(self).fill" }
    func circled() -> String { "\(self).circle" }
    func slashed() -> String { "\(self).slash" }
}

extension Int {
    // Integer
    static func cacheFormula(for size: Int) -> Int {
        size * 1024 * 1024
    }
}
