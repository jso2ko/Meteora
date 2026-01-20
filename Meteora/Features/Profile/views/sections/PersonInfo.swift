import SwiftUI

struct PersonInfo: View {
    @Binding var isBiographyExpanded: Bool
    let person: PersonDetail
    
    @State private var isTruncated = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: .moderate) {
            // Name
            Text(person.name)
                .font(.title)
                .fontWeight(.bold)
            
            // Department
            if let department = person.knownForDepartment {
                HStack {
                    Text("Known For")
                        .subheadlineLabelStyle()
                    
                    Text(department)
                        .subheadlineValueStyle()
                }
            }
            
            // Birthday
            if let birthday = person.birthday {
                HStack {
                    Text("Born")
                        .subheadlineLabelStyle()
                    
                    Text(verbatim: .formatDate(birthday))
                        .subheadlineValueStyle()
                }
            }
            
            // Birthplace
            if let birthplace = person.placeOfBirth {
                HStack(alignment: .top) {
                    Text("Birthplace")
                        .subheadlineLabelStyle()
                    
                    Text(birthplace)
                        .subheadlineValueStyle()
                }
            }
            
            // Biography
            if let biography = person.biography, !biography.isEmpty {
                VStack(alignment: .leading, spacing: .narrow) {
                    Text("Biography")
                        .detailHeadlineStyle()
                    
                    VStack(alignment: .leading, spacing: .narrow) {
                        Text(biography)
                            .font(.body)
                            .foregroundStyle(.primary)
                            .lineLimit(
                                isBiographyExpanded
                                ? nil
                                : .biographyLineLimit
                            )
                            .background {
                                BioBackground(
                                    isTruncated: $isTruncated,
                                    biography: biography
                                )
                            }
                        
                        if isTruncated {
                            Button {
                                withAnimation {
                                    isBiographyExpanded.toggle()
                                }
                            } label: {
                                Text(
                                    isBiographyExpanded
                                    ? "Show Less"
                                    : "Read More"
                                )
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(.accent)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }
}
