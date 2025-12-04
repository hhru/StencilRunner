import Foundation
import Stencil

func example5() {
    let updateLanguageExtension = Extension()
    updateLanguageExtension.registerTag("updateLang") { tokenParser, token in
        let components = token.components // достаем компоненты тега
        let tagName = components.first // первый компонент - наименование тега

        guard let tagName, components.count == 2 else {
            throw TemplateSyntaxError("'updateLang' tag takes one argument, the text for replace")
        }

        // достаем все аргументы тега кроме его названия и создаем строку
        let arguments = components.dropFirst().joined()

        // парсим всю строку до закрывающего тега и достаем из нее имеющиеся узлы (Node)
        let bodyNodes = try? tokenParser.parse(until(["end\(tagName)"]))

        // проверяем наличие закрывающего тега
        guard tokenParser.nextToken() != nil else {
            throw TemplateSyntaxError("`endupdateLang` was not found.")
        }

        return UpdateLanguageTagNode(arguments: arguments, body: bodyNodes ?? [])
    }

    let template = Template(
        templateString: "{% updateLang Swift %}Привет, {{ language }} - разработчик{% endupdateLang %}!"
    )
    let environment = Environment(
        loader: nil,
        extensions: [updateLanguageExtension],
        templateClass: Template.self,
        trimBehaviour: .smart
    )

    let context = Context(
        dictionary: ["language": "Objective-C"],
        environment: environment
    )

    do {
        let result = try template.render(context)
        print(result)
    } catch {
        print(error)
    }
}
