import Foundation
import Stencil

func example3() {
    let reverseFilterMethod: ((Any?) -> Any?) = { value in
        if let text = value as? String {
            // разворачиваем переданную строку
            return String(text.reversed())
        } else {
            return value
        }
    }

    let reverseFilterExtension = Extension()
    reverseFilterExtension.registerFilter("reverse", filter: reverseFilterMethod)

    let environment = Environment(
        loader: nil,
        extensions: [reverseFilterExtension],
        templateClass: Template.self,
        trimBehaviour: .smart
    )

    let template = Template(templateString: "Привет, {{ name|reverse }}!")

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
