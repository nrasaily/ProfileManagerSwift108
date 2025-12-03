import SwiftUI

struct HobbyRow: View {
    let hobby: String
    
    var body: some View {
        HStack {
            Text(hobby)
            Spacer()
        }
        .padding(.vertical, 6)
    }
}
