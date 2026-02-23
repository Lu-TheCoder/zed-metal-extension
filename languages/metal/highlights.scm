;; highlights.scm for Metal

;; Types
(type) @type.builtin
(type_qualifier) @type.qualifier
(function_qualifier) @keyword.modifier

;; Keywords
"return" @keyword.control.return
"using" @keyword
"namespace" @keyword

;; Functions
(function_declaration (identifier) @function.name)
(call_expression (identifier) @function.call)

;; Variables
(variable_declaration (identifier) @variable)
(parameter (identifier) @variable.parameter)

;; Comments
(comment) @comment

;; Preprocessor
(preprocessor_directive) @keyword.directive

;; Literals
(number_literal) @number

;; Identifiers
(identifier) @variable
