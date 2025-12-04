import Foundation
import PathKit
import Stencil

func example2() {
    // тут нужно прописать путь к вашей папке с проектом
    let pathToTheProject = ".../StencilExamples/Sources"

    // путь к папке с шаблонами
    let templatePath = Path(pathToTheProject.appending("/Templates"))

    let environment = Environment(
        loader: FileSystemLoader(paths: [templatePath]),
        extensions: [],
        templateClass: Template.self,
        trimBehaviour: .smart
    )

    let context = Context(
        dictionary: [
            "className": "MyGeneratedClass",
            "parameters": [
                ["name": "firstName", "type": "String"],
                ["name": "lastName", "type": "String"],
                ["name": "age", "type": "Int"]
            ]
        ],
        environment: environment
    )

    do {
        // 1
        let template = try environment.loadTemplate(name: "TemplateExample.stencil")
        let result = try template.render(context)
        print(result)

        // 2
        let resultFromEnvironment = try environment.renderTemplate(
            name: "TemplateExample.stencil",
            context: context.flatten()
        )
        print(resultFromEnvironment)
    } catch {
        print(error)
    }
}
