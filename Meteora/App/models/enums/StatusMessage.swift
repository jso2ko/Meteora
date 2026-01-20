import Foundation

enum StatusMessage {
    static let progress = "Curating collections..."
    
    static let loadCollectionFailure = """
        Unable to load collections. Please check your connection.
        """
    
    static let loadDetailFailure = "Unable to load details."
}
