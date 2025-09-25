import UIKit
import SwiftUI
import ComposeApp

struct ComposeView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        return MainViewControllerKt.MainViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack {
            // If you remove the scroll view and just have a VStack with similar logic the number at which you see the freeze is much lower
            // I'm starting to wonder if its when metal tries to draw something thats off the screen because if its a scroll view and lazy v stack it seems to perform much better. Or perhaps its just overload.
            // Context: in our project we attempted to use CMP for images, these were used in a UIKit scroll view and we were still seeing the issue. To be clear, we had a UIKit scroll view with SwiftUI components in (those components had the CMP images)
//            ScrollView(.vertical) {
                LazyVStack {
                    //                VStack {
                    //                LazyVGrid(columns: [GridItem(), GridItem(), GridItem(), GridItem()]) {
                    ForEach(0...count, id: \.self) { _ in
                        HStack {
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)
                            ComposeView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .ignoresSafeArea(.keyboard)

                        }
                    }
//                }
//                }
            }
        }
        .frame(maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            VStack {
                Button("Add another") {
                    count+=1
                }
                .buttonStyle(.bordered)
                Text("Current count: \(count)")
            }
        }
    }
}



