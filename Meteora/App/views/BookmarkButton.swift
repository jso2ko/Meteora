import SwiftUI

struct BookmarkButton: View {
    let isBookmarked: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(
                    systemName: isBookmarked
                    ? .bookmarkIcon.filled()
                    : .bookmarkIcon
                )
                
                Text(isBookmarked ? "Saved in Bookmarks" : "Bookmark")
            }
            .font(.headline)
            .foregroundStyle(isBookmarked ? .accent : .white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(.white.opacity(.thin))
            .rectangularClipShape()
        }
        .buttonStyle(.plain)
    }
}
