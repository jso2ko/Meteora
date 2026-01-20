import SwiftUI

struct ProfileDetailScreen: View {
    let castMember: CastMember
    let bookmarks: BookmarksStore
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var personDetail: PersonDetail?
    @State private var personImages: [PersonImage] = []
    @State private var filmography: [CombinedCredit] = []
    @State private var isLoading = true
    @State private var isBiographyExpanded = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                if isLoading {
                    ProgressView()
                    
                } else {
                    VStack(alignment: .leading, spacing: .broad) {
                        // Gallery
                        if !personImages.isEmpty {
                            PhotoGallery(personImages: $personImages)
                        }
                        
                        // Info
                        if let person = personDetail {
                            PersonInfo(
                                isBiographyExpanded: $isBiographyExpanded,
                                person: person
                            )
                        }
                        
                        // Filmography
                        if !filmography.isEmpty {
                            FilmographyGrid(
                                filmography: filmography,
                                bookmarks: bookmarks
                            )
                        }
                    }
                    .padding()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: .xmarkIcon)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .task {
                await loadPersonDetails()
            }
        }
    }
    
    // Helpers
    private func loadPersonDetails() async {
        isLoading = true
        
        do {
            let client = NetworkClient.shared
            async let personTask = client.fetchPersonDetail(id: castMember.id)
            async let imagesTask = client.fetchPersonImages(id: castMember.id)
            async let creditsTask = client.fetchPersonCredits(id: castMember.id)
            
            let (person, images, credits) =
            try await (personTask, imagesTask, creditsTask)
            
            personDetail = person
            personImages = images
            filmography = credits
            isLoading = false
        } catch {
            isLoading = false
        }
    }
}
