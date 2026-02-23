;; highlights.scm for Metal

(
  ;; Keywords
  (keyword) @keyword
  ("float" @keyword)
  ("int" @keyword)
  ("bool" @keyword)
  ("void" @keyword)
  ("half" @keyword)
  ("double" @keyword)
  ("char" @keyword)
  ("short" @keyword)
  ("long" @keyword)
  ("unsigned" @keyword)

  ;; Types
  (type) @type
  ("Metal::float4" @type)
  ("Metal::float3" @type)

  ;; Functions
  (function_declaration
    name: (identifier) @function)

  ;; Variables
  (variable_declaration
    name: (identifier) @variable)

  ;; Comments
  (comment) @comment

  ;; Preprocessor
  (preprocessor_directive) @preproc
)
