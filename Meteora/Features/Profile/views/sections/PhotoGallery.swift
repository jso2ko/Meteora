import SwiftUI

struct PhotoGallery: View {
    @Binding var personImages: [PersonImage]
    
    var body: some View {
        VStack(alignment: .leading, spacing: .compact) {
            Text("Photos")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.accent)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: .compact) {
                    ForEach(personImages) { image in
                        AsyncImage(
                            url: WebConfig.imageURL(
                                for: image.filePath, width: .posterWidth
                            )
                        ) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .galleryDimensions()
                                    .rectangularClipShape()
                                
                            case .empty, .failure:
                                PlaceholderGallery()
                                
                            @unknown default:
                                EmptyView()
                            }
                        }
                    }
                }
            }
        }
    }
}
