import SwiftUI

struct GenresRow: View {
    let genres: [Genre]
    
    var body: some View {
        VStack(alignment: .leading, spacing: .narrow) {
            Text("Genres")
                .detailHeadlineStyle()
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: .narrow) {
                    ForEach(genres) { genre in
                        Text(genre.name)
                            .font(.subheadline)
                            .padding(.horizontal, .compact)
                            .padding(.vertical, .narrow)
                            .background(.white.opacity(.thin))
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }
}
