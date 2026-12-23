; Keywords
[
  "local"
  "global"
] @keyword

[
  "do"
  "else"
  "elseif"
  "end"
  "for"
  "function"
  "goto"
  "if"
  "in"
  "repeat"
  "return"
  "then"
  "until"
  "while"
  (break_statement)
] @keyword.control

; Operators
[
  "and"
  "not"
  "or"
] @keyword.operator

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "^"
  "#"
  "=="
  "~="
  "<="
  ">="
  "<"
  ">"
  "="
  "&"
  "~"
  "|"
  "<<"
  ">>"
  "//"
  ".."
] @operator

; Punctuations
[
  ";"
  ":"
  ","
  "."
  "?"
] @punctuation.delimiter

; Brackets
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Variables
(identifier) @variable

((identifier) @variable.special
  (#eq? @variable.special "self"))

(variable_list
  attribute: (attribute
    ([
      "<"
      ">"
    ] @punctuation.bracket
      (identifier) @attribute)))

; Constants
((identifier) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]*$"))

(vararg_expression) @constant

(nil) @constant.builtin

[
  (false)
  (true)
] @boolean

; Tables
(field
  name: (identifier) @property)

(dot_index_expression
  field: (identifier) @property)

(table_constructor
  [
    "{"
    "}"
  ] @constructor)

; Functions
(parameters
  (identifier) @parameter)

(function_call
  name: [
    (identifier) @function
    (dot_index_expression
      field: (identifier) @function)
  ])

(function_declaration
  name: [
    (identifier) @function.definition
    (dot_index_expression
      field: (identifier) @function.definition)
  ])

(method_index_expression
  method: (identifier) @function.method)

(function_call
  (identifier) @function.builtin
  (#any-of? @function.builtin
    ; built-in functions in Lua 5.1
    "assert" "collectgarbage" "dofile" "error" "getfenv" "getmetatable" "ipairs" "load" "loadfile"
    "loadstring" "module" "next" "pairs" "pcall" "print" "rawequal" "rawget" "rawset" "require"
    "select" "setfenv" "setmetatable" "tonumber" "tostring" "type" "unpack" "xpcall"))

; Others
(comment) @comment

(hash_bang_line) @preproc

(number) @number

(string) @string

(escape_sequence) @string.escape

; LuaLS Hover Syntax
(hover_tag
  kind: [
    "local"
    "global"
    (identifier)
  ] @attribute)

(hover_declaration
  name: (identifier) @variable)

(hover_declaration
  (hover_tag
    kind: (identifier) @_kind
    (#eq? @_kind "field"))
  name: (identifier) @property)

(hover_declaration
  (hover_tag
    kind: (identifier) @_kind
    (#eq? @_kind "parameter"))
  name: (identifier) @parameter)

(hover_declaration
  (hover_tag
    kind: (identifier) @_kind
    (#any-of? @_kind "class" "enum" "alias"))
  name: (identifier) @type)

(hover_field_name) @property

(hover_table_field
  name: (_) @property)

(hover_function_signature
  name: [
    (identifier) @function.definition
    (dot_index_expression
      field: (identifier) @function.definition)
  ])

(hover_parameter
  name: (identifier) @parameter)

(hover_return
  name: (identifier) @parameter)

(hover_type_keyword) @keyword

(hover_type_identifier) @type

((hover_type_identifier) @type.builtin
  (#any-of? @type.builtin
    "string" "number" "integer" "boolean" "table" "function"
    "thread" "userdata" "nil" "any" "unknown" "self"))

(hover_return
  "->" @operator)

(hover_generic_args
  [
    "<"
    ">"
  ] @punctuation.bracket)

