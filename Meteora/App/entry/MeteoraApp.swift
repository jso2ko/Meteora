import SwiftUI
import SwiftData

@main
struct MeteoraApp: App {
    
    init() {
        let memoryCapacity: Int = .cacheFormula(for: 50) // mb
        let diskCapacity: Int = .cacheFormula(for: 200) // mb
        let cache = URLCache(
            memoryCapacity: memoryCapacity, diskCapacity: diskCapacity
        )
        URLCache.shared = cache
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationTabs()
        }
        .modelContainer(for: BookmarkedItem.self)
    }
}
