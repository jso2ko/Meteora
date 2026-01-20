import SwiftUI

struct OverviewText: View {
    let overview: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: .narrow) {
            Text("Overview")
                .detailHeadlineStyle()
            
            Text(overview)
                .font(.body)
                .foregroundStyle(.primary)
        }
    }
}
