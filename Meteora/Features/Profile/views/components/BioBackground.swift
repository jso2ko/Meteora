import SwiftUI

struct BioBackground: View {
    @Binding var isTruncated: Bool
    let biography: String
    
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            
            Color.clear.onAppear {
                let textHeight = biography.boundingRect(
                    with: CGSize(width: width, height: .infinity),
                    options: .usesLineFragmentOrigin,
                    attributes: [
                        .font: UIFont.preferredFont(forTextStyle: .body)
                    ],
                    context: nil
                ).height
                
                let sixLineHeight = UIFont.preferredFont(forTextStyle: .body).lineHeight * 6
                
                isTruncated = textHeight > sixLineHeight
            }
        }
    }
}
