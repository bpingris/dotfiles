; `sql"""..."""` parses as a statement ending in `sql` immediately followed by
; a standalone block_string statement — the blood grammar has no tagged-string
; node (unlike b"..." / c"..."). Inject SQL into the string content, excluding
; the opening and closing `"""` delimiters.
; Limitation: only matches when the block string is its own statement right
; after the `sql`-ending one (e.g. `let q = sql"""..."""`); inline forms like
; `f(sql"""...""")` are not covered.
; Uses #lua-match? (Lua patterns): #match? does not survive backslash regexes
; through scm string lexing on this Neovim build.
(_
  (statement) @sql_tag
  .
  (statement
    (primary
      (block_string) @injection.content))
  (#lua-match? @sql_tag "%f[%w]sql$")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "sql")
)
