import SwiftUI

struct TitleBackdrop: View {
    let title: String
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double
    var runtime: Int? = nil
    var seasons: Int? = nil
    var episodes: Int? = nil
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Backdrop
            AsyncImage(
                url: WebConfig.imageURL(
                    for: backdropPath, width: .backdropWidth
                )
            ) { image in
                image
                    .resizable()
                    .fixedAspectRatio(.wideAspectRatio)
            } placeholder: {
                PlaceholderBackdrop()
            }
            .frame(maxWidth: .infinity)
            .clipped()
            
            // Gradient
            LinearGradient.vertical(
                colors: [
                    .clear,
                    .clear,
                    .black.opacity(.regular),
                    .black.opacity(.extraDark)
                ]
            )
            
            VStack(alignment: .leading, spacing: .narrow) {
                // Title
                Text(title)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .shadow(
                        color: .black.opacity(.extraDark),
                        radius: .subtle,
                        y: .micro
                    )
                
                HStack(spacing: .compact) {
                    // Release
                    if let year: String = .extractYear(from: releaseDate) {
                        Text(year)
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .microShadow()
                    }
                    
                    HStack(spacing: .subtle) {
                        // Votes
                        Image(systemName: .starIcon)
                            .font(.caption)
                            .foregroundStyle(.accent)
                        
                        Text(verbatim: .formatRating(using: voteAverage))
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .microShadow()
                    }
                    
                    // Runtime
                    if let runtime = runtime, runtime > 0 {
                        Text(verbatim: .formatMovie(using: runtime))
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .microShadow()
                    }
                    
                    // Seasons & Episodes
                    if let seasons = seasons, let episodes = episodes {
                        Text(verbatim: .formatTV(seasons, episodes))
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .microShadow()
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .padding(.bottom, .narrow)
            .background {
                LinearGradient.vertical(
                    colors: [.clear, .black.opacity(.light)]
                )
            }
        }
    }
}
