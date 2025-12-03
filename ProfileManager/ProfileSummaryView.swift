import SwiftUI

struct ProfileSummaryView: View {
    let name: String
    let occupation: String
    let email: String
    let hobbies: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text("Profile Summary")
                .font(.largeTitle)
                .bold()
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Name: \(name)")
                Text("Occupation: \(occupation)")
                Text("Email: \(email)")
            }
            .font(.title3)
            
            Divider()
            
            Text("Hobbies")
                .font(.headline)
            
            if hobbies.isEmpty {
                Text("No hobbies added.")
                    .foregroundColor(.gray)
            } else {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(hobbies, id: \.self) { hobby in
                        Text("• \(hobby)")
                    }
                }
            }
            
            Spacer()
            
            Button(action: {}) {
                Text("Go Back")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            
        }
        .padding()
        .navigationTitle("Summary")
    }
}
#Preview {
    
}
