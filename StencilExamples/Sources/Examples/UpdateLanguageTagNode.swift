import Foundation
import Stencil

class UpdateLanguageTagNode: NodeType {

    let token: Token? = nil
    let arguments: String
    let body: [NodeType]

    init(arguments: String, body: [NodeType]) {
        self.arguments = arguments
        self.body = body
    }


    func render(_ context: Context) throws -> String {
        // из первого токена-переменной достаем значение его исходной строки
        if let variableTokenContents = body.first(where: { $0.token?.kind == .variable })?.token?.contents {
            // и подменяем значение в контексте
            context[variableTokenContents] = arguments
        }

        // рендерим итоговую строку
        let bodyString = try body.map { try $0.render(context) }.joined()

        return bodyString
    }
}
