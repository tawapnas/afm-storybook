//
//  ContentView.swift
//  storybook
//
//  Created by Sanpawat Sewsuwan on 5/11/2568 BE.
//

import Observation
import PhotosUI
import SwiftUI
import Vision

struct ContentView: View {
    @State var classifications = [(label: String, confidence: Float)]()
    @State var keywords: [String] = []
    @State var viewModel = ViewModel()
    @State var isExploring = false
    
    // Photo picker states for each image slot
    @State var selectedImage1: UIImage?
    @State var selectedImage2: UIImage?
    @State var selectedImage3: UIImage?
    @State var photoPickerItem1: PhotosPickerItem?
    @State var photoPickerItem2: PhotosPickerItem?
    @State var photoPickerItem3: PhotosPickerItem?
    
    let n = 10
    
    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                    .frame(height: 160)
                
                ZStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.1), radius: 15)
                        Image("polar")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(15), anchor: .top)
                    .offset(x: 550, y: -200)
                    
                    Image("tapes.005")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .rotationEffect(.degrees(-20))
                        .shadow(color: .black.opacity(0.2), radius: 8)
                        .offset(x: 400, y: -450)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.1), radius: 15)
                        Image("dog")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(12), anchor: .top)
                    .offset(x: -450, y: 250)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.1), radius: 15)
                        Image("mountain")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(-12), anchor: .top)
                    .offset(x: -100, y: -500)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.1), radius: 15)
                        Image("camping")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(-12), anchor: .top)
                    .offset(x: -600, y: -520)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.1), radius: 15)
                        Image("women")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(-6), anchor: .top)
                    .offset(x: 500, y: 500)
                    
                    PhotosPicker(selection: $photoPickerItem1, matching: .images) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 2)
                                .frame(width: 340, height: 500)
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.1), radius: 15)
                            Group {
                                if let selectedImage1 = selectedImage1 {
                                    Image(uiImage: selectedImage1)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    ZStack {
                                        Rectangle()
                                            .fill(Color.gray.opacity(0.3))
                                        Image(systemName: "photo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 100)
                                            .foregroundStyle(.gray.opacity(0.6))
                                    }
                                }
                            }
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                            Text("1")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.white)
                                .frame(width: 100, height: 100)
                                .background(Image("tapes.002"))
                            //                                .background(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: -380, y: -150)
                    .rotationEffect(.degrees(-15), anchor: .top)
                    .onChange(of: photoPickerItem1) { oldValue, newValue in
                        Task {
                            if let newValue = newValue,
                               let data = try? await newValue.loadTransferable(type: Data.self),
                               let image = UIImage(data: data)
                            {
                                selectedImage1 = image
                            }
                        }
                    }
                    Image("tapes.002")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .rotationEffect(.degrees(-60))
                        .shadow(color: .black.opacity(0.2), radius: 8)
                        .offset(x: -500, y: -200)
                    
                    PhotosPicker(selection: $photoPickerItem2, matching: .images) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 2)
                                .frame(width: 340, height: 500)
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.2), radius: 15)
                            Group {
                                if let selectedImage2 = selectedImage2 {
                                    Image(uiImage: selectedImage2)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    ZStack {
                                        Rectangle()
                                            .fill(Color.gray.opacity(0.3))
                                        Image(systemName: "photo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 100)
                                            .foregroundStyle(.gray.opacity(0.6))
                                    }
                                }
                            }
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                            Text("3")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.white)
                                .frame(width: 100, height: 100)
                                .background(Image("tapes.004"))
                            //                                .background(LinearGradient(colors: [.green, .mint], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: 280, y: 40)
                    .rotationEffect(.degrees(-10), anchor: .top)
                    .onChange(of: photoPickerItem2) { oldValue, newValue in
                        Task {
                            if let newValue = newValue,
                               let data = try? await newValue.loadTransferable(type: Data.self),
                               let image = UIImage(data: data)
                            {
                                selectedImage2 = image
                            }
                        }
                    }
                    
                    Image("tapes.004")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .rotationEffect(.degrees(30))
                        .shadow(color: .black.opacity(0.2), radius: 8)
                        .offset(x: 450, y: -220)
                    
                    PhotosPicker(selection: $photoPickerItem3, matching: .images) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 2)
                                .frame(width: 340, height: 500)
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.2), radius: 15)
                            Group {
                                if let selectedImage3 = selectedImage3 {
                                    Image(uiImage: selectedImage3)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    ZStack {
                                        Rectangle()
                                            .fill(Color.gray.opacity(0.3))
                                        Image(systemName: "photo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 100)
                                            .foregroundStyle(.gray.opacity(0.6))
                                    }
                                }
                            }
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                            Text("2")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.white)
                                .frame(width: 100, height: 100)
                                .background(Image("tapes.006"))
                            //                                .background(LinearGradient(colors: [.pink, .purple], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: 20, y: 120)
                    .rotationEffect(.degrees(6), anchor: .top)
                    .onChange(of: photoPickerItem3) { oldValue, newValue in
                        Task {
                            if let newValue = newValue,
                               let data = try? await newValue.loadTransferable(type: Data.self),
                               let image = UIImage(data: data)
                            {
                                selectedImage3 = image
                            }
                        }
                    }
                    
                    Image("tapes.006")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .rotationEffect(.degrees(-45))
                        .shadow(color: .black.opacity(0.2), radius: 8)
                        .offset(x: -120, y: -90)
                    
                    Button {
                        Task {
                            isExploring = true
                            keywords = []
                            
                            let result1 = try! await classifyImage(selectedImage1!)
                            let result2 = try! await classifyImage(selectedImage2!)
                            let result3 = try! await classifyImage(selectedImage3!)
                            
                            let totalResult = result1 + result2 + result3
                            let sortedTotalResult = totalResult.sorted(by: { $0.confidence > $1.confidence })
                            
                            for (i, item) in sortedTotalResult.enumerated() {
                                if i < n {
                                    keywords.append(item.label)
                                } else {
                                    break
                                }
                            }
                            try! await viewModel.requestStory(keywords: keywords)
                            isExploring = false
                        }
                    } label: {
                        HStack {
                            if isExploring {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(1.5)
                            } else {
                                Text("Explore")
                                    .font(.custom("ComicRelief-Bold", size: 60))
                                    .foregroundStyle(.white)
                            }
                        }
                        .frame(width: 300, height: 120)
                        .background(
                            LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                        )
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.2), radius: 8)
                    }
                    .disabled(
                        isExploring || selectedImage1 == nil || selectedImage2 == nil || selectedImage3 == nil
                    )
                    .offset(x: 400, y: 300)
                    
                    Text("My Journal")
                        .font(.custom("ComicRelief-Bold", size: 80))
                        .foregroundStyle(.black)
                        .padding(.horizontal, 24)
                        .background(.white)
//                        .background(
//                            Image("tapes.003").resizable().scaledToFill().frame(width: 550)
//                                .shadow(color: .black.opacity(0.2), radius: 8)
//                        )
                        .offset(y: -300)
                    //                        .clipped()
                    
                }
                
                Spacer()
            }
        }
        .fullScreenCover(item: $viewModel.result) { story in
            StoryView(
                story: story, selectedImage1: selectedImage1!, selectedImage2: selectedImage2!,
                selectedImage3: selectedImage3!)
        }
    }
    
    private func classifyImage(_ image: UIImage) async throws -> [(label: String, confidence: Float)]
    {
        let observations = try await classify(image)
        if let observations = observations {
            return filterIdentifiers(from: observations)
        }
        
        return []
    }
    
    func classify(_ image: UIImage) async throws -> [ClassificationObservation]? {
        guard let image = CIImage(image: image) else {
            return nil
        }
        
        do {
            let request = ClassifyImageRequest()
            
            let results = try await request.perform(on: image)
            return results
        } catch {
            print("Encountered an error when performing the request: \(error.localizedDescription)")
        }
        
        return nil
    }
    
    private func filterIdentifiers(from observations: [ClassificationObservation]) -> [(
        String, Float
    )] {
        
        var filteredIdentifiers = [(String, Float)]()
        
        for observation in observations {
            if observation.confidence > 0.1 {
                filteredIdentifiers.append((observation.identifier, observation.confidence))
            }
        }
        
        return filteredIdentifiers
    }
}

struct StoryView: View {
    let story: Story
    let selectedImage1: UIImage
    let selectedImage2: UIImage
    let selectedImage3: UIImage
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Image("background")
                .resizable()
                .ignoresSafeArea()
            
            HStack(spacing: 0) {
                ZStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.2), radius: 15)
                        Image(uiImage: selectedImage1)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(-10), anchor: .top)
                    .scaleEffect(0.75)
                    .offset(x: -130, y: -150)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.2), radius: 15)
                        Image(uiImage: selectedImage2)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(10), anchor: .top)
                    .scaleEffect(0.75)
                    .offset(x: 170)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 2)
                            .frame(width: 340, height: 500)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.2), radius: 15)
                        Image(uiImage: selectedImage3)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 300, height: 400)
                            .clipped()
                            .offset(y: -30)
                    }
                    .rotationEffect(.degrees(-18), anchor: .top)
                    .scaleEffect(0.75)
                    .offset(x: -120, y: 170)
                }
                .frame(width: 640)
                
                ScrollView {
                    VStack(alignment: .leading) {
                        Text(story.title)
                            .font(.custom("ComicRelief-Bold", size: 42))
                            .foregroundStyle(.black)
                            .padding(.bottom, 20)
                        
                        Text(story.content)
                            .font(.custom("ComicRelief-Regular", size: 28))
                            .foregroundStyle(.black)
                            .padding(.bottom, 40)
                    }
                    .padding(.horizontal)
                    .padding(.top, 60)
                }
                .scrollIndicators(.hidden)
            }
            
            Button("Close") {
                dismiss()
            }
            .buttonStyle(.glass)
            .padding()
        }
    }
}

#Preview {
    ContentView()
    //        StoryView(story: Story(title: "Sampldfsdfsdfsdfsdfsdfsdfe", content: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus euismod est vitae quam varius convallis. Vivamus hendrerit arcu et metus fringilla consectetur. In fringilla dui mollis ante iaculis rhoncus. Suspendisse quis nisl felis. Mauris vel accumsan arcu. Aliquam ac porttitor sem. In hac habitasse platea dictumst. Phasellus mi turpis, pellentesque at tincidunt facilisis, pulvinar eget mauris. Aliquam sagittis quis ex eget pellentesque. Orci varius natoque penatibus et magnis dis parturient montes"), selectedImage1: UIImage(named: "dog")!, selectedImage2: UIImage(named: "dog")!, selectedImage3: UIImage(named: "dog")!)
}
