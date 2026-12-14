import Foundation




struct airequest:Codable{ //geminis json format send
    let contents: [Content] //the messages send
    struct Content: Codable {let parts: [Part]}
    struct Part: Codable {let text: String}
    
}

struct Response: Codable{ //json format we recive
    let candidates: [stepsMaybe]? //list of posible answers 
    struct stepsMaybe: Codable  {let content: Content?}
    struct Content: Codable{let parts:[Part]?}
    struct Part: Codable{let text: String?}

}

enum AiError: Error {//erors that can be thrown
    case noKey, badStatus(Int), badFormat
}

enum AiServices{
    
    static let model = "gemini-3.5-flash"//model of the ai used
    
    static func breakdown (task: String, note: String) async throws -> [String]{
        if keys.geminiApiKey.hasPrefix("Placeholder") {//check if the placeholder key have been chnaged to real api key
            throw AiError.noKey
        }
        //building the url using URL to turn string into url for gemini services it includes google geminis adress with model we're using and generateContent whihc names the action
        guard let url = URL(string: "https://generativelanguage.googleapis.com/v1beta/models/\(model):generateContent") else {
            throw AiError.badFormat
        }
        
        //building the request
        var request = URLRequest(url:url)
        request.httpMethod = "POST" //post because sending the data default is get
        request.timeoutInterval = 30 //it gives up after 30 seconds
        request.setValue(keys.geminiApiKey, forHTTPHeaderField: "x-goog-api-key")//googles format to indetify key in the header the key is send in the header
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")//body request is json
        
        
        //the propt tht is send to the ai with the task and note
        let prompt = """
            Break this task into 5-8 very small, concrete action steps. The tasks should be no longer than 15 words. The first step should take under 2 minutes to complete \
            Task: \(task). Whar makes it difficult: \(note). \
            Reply with ONLY a JSON array of strings, absolutely nothing else.
            """
        let body = airequest(contents: [.init(parts: [.init(text: prompt)])]) //wrap the prompt in the structure gemini wants
        request.httpBody = try JSONEncoder().encode(body) //convert it to the json and attach to the request
        //send the request and wait for reply
        let (data, response) = try await URLSession.shared.data(for: request)
        
        if let http = response as? HTTPURLResponse, http.statusCode != 200 {//200 is okay so if another code was sent seomething went wrong
            throw AiError.badStatus(http.statusCode)
        }
        
        let decode = try JSONDecoder().decode(Response.self, from: data)//converst json response into our response struct
        var text = "" //hold the answer ai send
        for part in decode.candidates?.first?.content?.parts ?? []{//loop throught the parts of first answer and adds them text
            text += part.text ?? ""
            
        }
        //ai sometimes adds extra words but we need only the json so this helps find it
        guard let start = text.firstIndex(of: "["),
              let end = text.lastIndex(of: "]"),
              start < end
                else {throw AiError.badFormat}
        //convert to an array of string
        return try JSONDecoder().decode([String].self, from: Data(String(text[start...end]).utf8))
        
                
        
        }
        
        }
        
        
    

