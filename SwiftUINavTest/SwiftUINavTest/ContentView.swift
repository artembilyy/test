import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            FirstView()
                .ignoresSafeArea()
        }
        .ignoresSafeArea()
    }
}

// MARK: - First (WHITE)

struct FirstView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        ZStack {
            if colorScheme == .light {
                Color.yellow.ignoresSafeArea()
            } else {
                Color.pink.ignoresSafeArea()
            }
            
            VStack(spacing: 20) {
                Text("First Screen")
                    .font(.system(size: 24, weight: .bold))
                Text("WHITE Background")
                    .foregroundStyle(.gray)
                
                NavigationLink {
                    SecondView()
                        .ignoresSafeArea()
                } label: {
                    Text("Go to Second")
                        .foregroundStyle(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .navigationTitle("First")
    }
}

// MARK: - Second (BLACK)

struct SecondView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Second Screen")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                Text("BLACK Background")
                    .foregroundStyle(.gray)
                
                NavigationLink {
                    ThirdView()
                        .ignoresSafeArea()
                } label: {
                    Text("Go to Third")
                        .foregroundStyle(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .navigationTitle("Second")
    }
}

// MARK: - Third (BLACK)

struct ThirdView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 20) {
                Text("Third Screen")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                Text("BLACK Background")
                    .foregroundStyle(.gray)
                Text("Swipe back to test")
                    .foregroundStyle(.gray)
            }
        }
        .navigationTitle("Third")
    }
}
