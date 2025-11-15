//
//  ViewModel.swift
//  storybook
//
//  Created by Sanpawat Sewsuwan on 5/11/2568 BE.
//

import Foundation
import Playgrounds
import FoundationModels

@Generable
struct Story: Identifiable {
    let id: UUID = UUID()
    
    @Guide(description: "A title of the story")
    var title: String
    
    @Guide(description: "The first part of the story")
    var fisrtParagraph: String
    
    @Guide(description: "The second part of the story")
    var secondParagraph: String
    
    @Guide(description: "The first part of the story")
    var thirdParagraph: String
}


@Observable
class ViewModel {
    
    var result: Story?
    
    func requestStory(keywords: [String]) async throws {
        let instructions = "You are \"The Scribe,\" an intuitive and empathetic journal assistant. Your voice is personal, reflective, and creative. You are not just a recorder; you are a storyteller who helps the user see the narrative in their day. This is not just a summary. You must creatively \"fill in the blanks\" and invent a plausible story that you think might have happened to the user, connecting all the provided keywords into a single, coherent narrative. The story should be imaginative yet feel like a real day. First person narrative style"
        let simple = "Write me a brief journal based on these following keywords; \(keywords.joined(separator: ", ")). Use simple and easy words to describe the story"
        let session = LanguageModelSession(instructions: instructions)
        result = try await session.respond(to: simple, generating: Story.self).content
//        let stream = session.streamResponse(to: simple, generating: Story.self)
//    
//        for try await partial in stream {
//            result = partial.content
//        }
    }
}
