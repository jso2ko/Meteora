import SwiftUI
import AVKit

struct TrailerVideo: View {
    let key: String
    
    @State private var player: AVPlayer?
    @State private var isPlayerShowing = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: .narrow) {
            Text("Trailer")
                .detailHeadlineStyle()
            
            VStack {
                ZStack {
                    // Thumbnail
                    AsyncImage(
                        url: WebConfig.thumbnailURL(with: key)
                    ) { image in
                        image
                            .resizable()
                            .fixedAspectRatio(.wideAspectRatio)
                    } placeholder: {
                        PlaceholderBackdrop()
                    }
                    .rectangularClipShape()

                    // Play Button
                    Button {
                        togglePlayerVisibility()
                        setupPlayer()
                    } label: {
                        Image(systemName: .playIcon)
                            .font(.system(size: .playButtonSize))
                            .foregroundStyle(.white)
                            .shadow(radius: .compact)
                    }
                    .buttonStyle(.plain)
                }
                .frame(maxWidth: .infinity)
                .sheet(isPresented: $isPlayerShowing) {
                    if let player = player {
                        VideoPlayer(player: player)
                            .ignoresSafeArea()
                            .onDisappear {
                                player.pause()
                            }
                    }
                }
            }
        }
    }
    
    // Helpers
    private func togglePlayerVisibility() {
        isPlayerShowing.toggle()
    }
    
    private func setupPlayer() {
        guard let url = WebConfig.videoURL(with: key) else { return }
        
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
            togglePlayerVisibility()
        }
    }
}
