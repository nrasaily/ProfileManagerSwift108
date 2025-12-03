import SwiftUI

struct ContentView: View {

    // Default values so NO arguments are required
    @State private var name: String = ""
    @State private var occupation: String = ""
    @State private var email: String = ""
    @State private var hobbies: [String] = []
    @State private var newHobby: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                TextField("Name", text: $name)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                
                TextField("Occupation", text: $occupation)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                TextField("Email", text: $email)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                
                // Hobbies List
                VStack(alignment: .leading) {
                    Text("Hobbies")
                        .font(.headline)
                    
                    ForEach(hobbies, id: \.self) { hobby in
                        Text("• \(hobby)")
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

                // Add hobby field
                HStack {
                    TextField("New hobby", text: $newHobby)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    
                    Button("Add") {
                        if !newHobby.isEmpty {
                            hobbies.append(newHobby)
                            newHobby = ""
                        }
                    }
                    .padding(.horizontal)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }

                // Navigation
                NavigationLink(
                    destination: ProfileSummaryView(
                        name: name,
                        occupation: occupation,
                        email: email,
                        hobbies: hobbies
                    )
                ) {
                    Text("View Summary")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .navigationTitle("Profile Manager")
        }
    }
}

#Preview {
    ContentView()
}

