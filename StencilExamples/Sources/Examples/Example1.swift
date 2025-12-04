import Stencil

func example1() {
    // простой шаблон, находящийся в программе-обработчике
    let template = Template(templateString: "Привет, {{ name }}!")

    let environment = Environment(
        loader: nil,
        extensions: [],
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
