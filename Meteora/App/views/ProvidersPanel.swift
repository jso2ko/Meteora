import SwiftUI

struct ProvidersPanel: View {
    let providers: WatchProviderResults
    
    var body: some View {
        VStack(alignment: .leading, spacing: .moderate) {
            Text("Where to Watch")
                .detailHeadlineStyle()
            
            // United States
            if let us = providers.us {
                ProviderCountry(title: "United States", countryData: us)
            }
            
            // United Kingdom
            if let gb = providers.gb {
                ProviderCountry(title: "United Kingdom", countryData: gb)
            }
            
            // Unavailable
            if providers.us == nil && providers.gb == nil {
                Text("No streaming information available")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct ProviderCountry: View {
    let title: String
    let countryData: WatchProviderCountry
    
    var body: some View {
        VStack(alignment: .leading, spacing: .compact) {
            // Title
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
            
            // Flatrate
            if let flatrate = countryData.flatrate, !flatrate.isEmpty {
                ProviderRow(title: "Stream", providers: flatrate)
            }
            
            // Buy
            if let buy = countryData.buy, !buy.isEmpty {
                ProviderRow(title: "Buy", providers: buy)
            }
            
            // Rent
            if let rent = countryData.rent, !rent.isEmpty {
                ProviderRow(title: "Rent", providers: rent)
            }
        }
        .padding()
        .background(.white.opacity(.thin))
        .rectangularClipShape()
    }
}

struct ProviderRow: View {
    let title: String
    let providers: [WatchProvider]
    
    var body: some View {
        VStack(alignment: .leading, spacing: .narrow) {
            // Title
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            
            // Logo
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: .compact) {
                    ForEach(providers) { provider in
                        AsyncImage(
                            url: WebConfig.imageURL(
                                for: provider.logoPath, width: .posterWidth
                            )
                        ) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .equalDimensions(of: .logoSize)
                                .rectangularClipShape()
                        } placeholder: {
                            PlaceholderLogo()
                        }
                    }
                }
            }
        }
    }
}
