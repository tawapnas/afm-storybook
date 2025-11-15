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
                Text("Picture Journal")
                    .font(.custom("ComicRelief-Bold", size: 86))
                    .foregroundStyle(.black)
                ZStack {
                    PhotosPicker(selection: $photoPickerItem1, matching: .images) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 2)
                                .frame(width: 340, height: 500)
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.2), radius: 15)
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
                                .background(LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: -200)
                    .rotationEffect(.degrees(5), anchor: .top)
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
                            Text("2")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.white)
                                .frame(width: 100, height: 100)
                                .background(LinearGradient(colors: [.green, .mint], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: 200, y: 200)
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
                            Text("3")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.white)
                                .frame(width: 100, height: 100)
                                .background(LinearGradient(colors: [.pink, .purple], startPoint: .top, endPoint: .bottom))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 8)
                                .offset(y: 180)
                        }
                    }
                    .offset(x: -100, y: 550)
                    .rotationEffect(.degrees(2), anchor: .top)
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
                    
                    Button {
                        //                            let result1 = try! await classifyImage(name: "dog")
                        //                            let result2 = try! await classifyImage(name: "city")
                        //                            let result3 = try! await classifyImage(name: "key")
                        //
                        //                            let totalResult = result1 + result2 + result3
                        //                            let sortedTotalResult = totalResult.sorted(by: { $0.confidence > $1.confidence })
                        //
                        //                            for (i, item) in sortedTotalResult.enumerated() {
                        //                                if i < n {
                        //                                    keywords.append(item.label)
                        //                                } else {
                        //                                    break
                        //                                }
                        //                            }
                        //                            print(keywords)
                        Task {
                            keywords = [
                                "girl", "glasses", "phone", "salmon", "hotpot", "game", "sleep", "lazy",
                                "stupid app",
                            ]
                            try! await viewModel.requestStory(keywords: keywords)
                        }
                    } label: {
                        HStack {
                            Text("Discover")
                                .font(.custom("ComicRelief-Bold", size: 60))
                                .foregroundStyle(.black)
                            Image(systemName: "arrow.right")
                                .font(.system(size: 40))
                                .foregroundStyle(.black)
                                .padding(.top)
                        }
                    }
                    .offset(x: 300, y: 700)
                }
                
                Spacer()
            }
        }
        .fullScreenCover(item: $viewModel.result) { story in
            StoryView(story: story)
        }
    }
    
    private func classifyImage(name: String) async throws -> [(label: String, confidence: Float)] {
        guard let image = UIImage(named: name) else { return [] }
        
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
    
    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    Text(story.title)
                        .font(.custom("ComicRelief-Bold", size: 64))
                        .foregroundStyle(.black)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 20)
                    
                    Text(story.fisrtParagraph)
                        .font(.custom("ComicRelief-Regular", size: 46))
                        .foregroundStyle(.black)
                        .padding(.bottom, 40)
                    
                    Text(story.secondParagraph)
                        .font(.custom("ComicRelief-Regular", size: 46))
                        .foregroundStyle(.black)
                        .padding(.bottom, 40)
                    
                    Text(story.thirdParagraph)
                        .font(.custom("ComicRelief-Regular", size: 46))
                        .foregroundStyle(.black)
                        .padding(.bottom, 40)
                }
                .padding(.horizontal, 40)
            }
        }
    }
}

#Preview {
    ContentView()
}
