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
    
    @Guide(description: "The content of the story")
    var content: String
}


@Observable
class ViewModel {
    
    var result: Story?
    
    func requestStory(keywords: [String]) async throws {
        let instructions = "You are a storyteller who helps the user see the narrative in their day. This is not just a summary. You must creatively \"fill in the blanks\" and invent a plausible story that you think might have happened to the user, connecting all the provided keywords into a single, coherent narrative. The story should be imaginative yet feel like a real day. First person narrative style"
        let simple = "Write me a very short journal based on these following keywords; \(keywords.joined(separator: ", ")). Use very simple and easy words to describe the story"
        let session = LanguageModelSession(instructions: instructions)
        result = try await session.respond(to: simple, generating: Story.self).content
//        let stream = session.streamResponse(to: simple, generating: Story.self)
//    
//        for try await partial in stream {
//            result = partial.content
//        }
    }
}
