import Foundation

@MainActor
class CollectionCurator {
    static let shared = CollectionCurator()
    
    private let userDefaults = UserDefaults.standard
    private init() {}
    
    func shouldRefresh() -> Bool {
        guard let lastRefresh = userDefaults.object(
            forKey: .lastRefreshKey
        ) as? Date
        else { return true }
        
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let lastRefreshDay = calendar.startOfDay(for: lastRefresh)
        return today > lastRefreshDay
    }
    
    func markRefreshed() {
        userDefaults.set(Date(), forKey: .lastRefreshKey)
    }
    
    func generateCollections<T>(
        collectionNames: [String],
        bookmarkedIds: [Int],
        generatePersonalized: (Set<Int>) async throws -> [T],
        generateAutoCurated: (Set<Int>) async throws -> [T],
        getId: (T) -> Int
    ) async throws -> [(name: String, items: [T])] {
        var collections: [(name: String, items: [T])] = []
        var usedIds = Set<Int>()
        
        let shuffledNames = collectionNames.shuffled()
        
        for index in 0..<3 {
            let collectionName = shuffledNames[index]
            var collectionItems: [T]
            
            if index == 0 && !bookmarkedIds.isEmpty {
                collectionItems = try await generatePersonalized(usedIds)
            } else {
                collectionItems = try await generateAutoCurated(usedIds)
            }
            
            let uniqueItems = Array(collectionItems.filter { !usedIds.contains(getId($0))
            }.prefix(12))
            
            uniqueItems.forEach { usedIds.insert(getId($0)) }
            
            if uniqueItems.count == 12 {
                collections.append((name: collectionName, items: uniqueItems))
            }
        }
        
        return collections
    }
    
    func generatePersonalizedCollection<T>(
        bookmarkedIds: [Int],
        usedIds: Set<Int>,
        genres: [Int],
        endpoints: [String],
        fetchByGenre: (Int, Int) async throws -> [T],
        fetchByEndpoint: (String, Int) async throws -> [T],
        getId: (T) -> Int
    ) async throws -> [T] {
        guard !bookmarkedIds.isEmpty else {
            return try await generateAutoCuratedCollection(
                usedIds: usedIds,
                genres: genres,
                endpoints: endpoints,
                fetchByGenre: fetchByGenre,
                fetchByEndpoint: fetchByEndpoint,
                getId: getId
            )
        }
        
        let strategies = ["genre", "similar", "discover"]
        let strategy = strategies.randomElement() ?? "genre"
        
        switch strategy {
        case "genre":
            let genre = genres.randomElement() ?? genres[0]
            let items = try await fetchByGenre(genre, .maxItemResults)
            return items.shuffled().filter {
                !usedIds.contains(getId($0))
                && !bookmarkedIds.contains(getId($0))
            }
            
        case "discover":
            let endpoint = endpoints.randomElement() ?? endpoints[0]
            let items = try await fetchByEndpoint(endpoint, .maxItemResults)
            return items.shuffled().filter {
                !usedIds.contains(getId($0))
                && !bookmarkedIds.contains(getId($0))
            }
            
        default:
            let genre = genres.randomElement() ?? genres[0]
            let items = try await fetchByGenre(genre, .maxItemResults)
            return items.shuffled().filter {
                !usedIds.contains(getId($0))
                && !bookmarkedIds.contains(getId($0))
            }
        }
    }
    
    func generateAutoCuratedCollection<T>(
        usedIds: Set<Int>,
        genres: [Int],
        endpoints: [String],
        fetchByGenre: (Int, Int) async throws -> [T],
        fetchByEndpoint: (String, Int) async throws -> [T],
        getId: (T) -> Int
    ) async throws -> [T] {
        let useGenre = Bool.random()
        
        if useGenre {
            let genre = genres.randomElement() ?? genres[0]
            let items = try await fetchByGenre(genre, .maxItemResults)
            return items.shuffled().filter { !usedIds.contains(getId($0)) }
        } else {
            let endpoint = endpoints.randomElement() ?? endpoints[0]
            let items = try await fetchByEndpoint(endpoint, .maxItemResults)
            return items.shuffled().filter { !usedIds.contains(getId($0)) }
        }
    }
    
    func cache<T>(
        _ collections: [(name: String, items: [T])],
        key: String,
        getId: (T) -> Int
    ) {
        let data = collections.map { collection in
            [
                "name": collection.name,
                "ids": collection.items.map { getId($0) }
            ] as [String: Any]
        }
        
        userDefaults.set(data, forKey: key)
    }
}
