import SwiftUI

struct CastRow: View {
    @Binding var selectedCastMember: CastMember?
    let cast: [CastMember]
    
    var body: some View {
        VStack(alignment: .leading, spacing: .compact) {
            Text("Cast")
                .detailHeadlineStyle()
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: .moderate) {
                    ForEach(cast.prefix(15)) { member in
                        CastMemberCard(member: member)
                            .onTapGesture {
                                selectedCastMember = member
                            }
                    }
                }
            }
        }
    }
}

struct CastMemberCard: View {
    let member: CastMember
    
    var body: some View {
        VStack(alignment: .leading, spacing: .narrow) {
            // Image
            AsyncImage(
                url: WebConfig.imageURL(
                    for: member.profilePath, width: .profileWidth
                )
            ) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                PlaceholderProfile()
            }
            .frame(width: .castCardWidth, height: .castCardHeight)
            .rectangularClipShape()
            
            // Text
            VStack(alignment: .leading, spacing: .micro) {
                Text(member.name)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                
                Text(member.character)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(width: .castCardWidth, alignment: .leading)
        }
    }
}
