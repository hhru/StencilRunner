import Foundation
import Stencil

func example4() {
    let removeWordMethod: ((Any?, [Any?]) -> Any?) = { value, arguments in
        if let text = value as? String, let argument = arguments.first as? String {
            return text
                .split(separator: "-")
                .filter({ !$0.contains(argument) })
                .joined()
        } else {
            return value
        }
    }

    let removeWordFilterExtension = Extension()
    removeWordFilterExtension.registerFilter("remove", filter: removeWordMethod)

    let template = Template(templateString: "Привет, {{ name|remove:'iOS' }}!")
    let environment = Environment(
        loader: nil,
        extensions: [removeWordFilterExtension],
        templateClass: Template.self,
        trimBehaviour: .smart
    )
    let context = Context(
        dictionary: ["name": "iOS-разработчик"],
        environment: environment
    )

    do {
        let result = try template.render(context)
        print(result)
    } catch {
        print(error)
    }
}
