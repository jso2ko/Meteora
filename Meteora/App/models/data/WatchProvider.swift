import Foundation

struct WatchProvider: Identifiable, Codable {
    let logoPath: String
    let providerId: Int
    let providerName: String
    
    var id: Int { providerId }
}

struct WatchProviderCountry: Codable {
    let flatrate: [WatchProvider]?
    let buy: [WatchProvider]?
    let rent: [WatchProvider]?
}

struct WatchProviderResults: Codable {
    let us: WatchProviderCountry?
    let gb: WatchProviderCountry?
    
    enum CodingKeys: String, CodingKey {
        case us = "US"
        case gb = "GB"
    }
}

struct WatchProvidersResponse: Codable {
    let results: WatchProviderResults
}
