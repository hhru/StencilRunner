//
//  ParseFileCommand.swift
//  StencilRunner
//

import AnyCodable
import Foundation
import PathKit
import Stencil
import StencilSwiftKit
import SwiftCLI

final class ParseFileCommand: AsyncExecutableCommand, @unchecked Sendable {

    let name = "parse"

    let filePath = Key<String>(
        "--file",
        "-f",
        description: "Path to the content file."
    )

    let templatePath = Key<String>(
        "--template",
        "-t",
        description: "Path to the template file."
    )

    let destinationPath = Key<String>(
        "--destination",
        "-d",
        description: "Path to the destination file."
    )

    private func getContextContent(fileUrl: String) -> AnyCodable {
        do {
            let data = try Data(contentsOf: URL(fileURLWithPath: fileUrl))
            let content = try JSONDecoder().decode(AnyCodable.self, from: data)
            print("Content parsed")
            return content
        } catch {
            fail(message: error.localizedDescription)
        }
    }

    func executeAsyncAndExit() async throws {
        guard let filePath = filePath.value else {
            fail(message: "No file path")
        }

        guard let templatePathValue = templatePath.value else {
            fail(message: "No template path")
        }

        let text = getContextContent(fileUrl: filePath)

        guard let context = text.value as? [String: Any] else {
            fail(message: "File content incorrect")
        }

        let templatePath = Path(templatePathValue)

        let environment = stencilSwiftEnvironment(
            templatePaths: [templatePath.parent()],
            trimBehaviour: .smart
        )

        do {
            let rendered = try environment.renderTemplate(name: templatePath.lastComponent, context: context)
            if let destinationPathValue = destinationPath.value {
                let destinationPath = Path(destinationPathValue)
                print("Start writing file")
                try writeOutput(rendered, to: destinationPath)
            } else {
                print(rendered)
            }

            succeed(message: "Done")
        } catch {
            fail(message: error.localizedDescription)
        }
    }

    private func writeOutput(_ output: String, to filePath: Path) throws {
        try filePath.parent().mkpath()
        try filePath.write(output)
    }
}

extension Path {

    func appending(_ path: String) -> Path {
        self + path
    }
}
