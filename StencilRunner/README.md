#  StencilRunner
StencilRunner - is a simple command-line application for converting a JSON-file using a Stencil template.
To use the application, you need to run in root folder command:

$ swift run stencilRunner parse -f {path_to_your_JSON-file} -t {path_to_your_template-file} -d {path_to_your_destination-file}

for example:
swift run stencilRunner parse -f ./Templates/textFile.json -t ./Templates/TemplateFile.stencil -d ./Result/ResultFile.swift