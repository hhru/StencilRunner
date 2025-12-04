// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftCLI

let project = CLI(name: "stencilRunner")
project.commands = [ParseFileCommand()]
project.go()
