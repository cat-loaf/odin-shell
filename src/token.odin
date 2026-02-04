#+feature dynamic-literals

package odinshell

import "core:strings"

TOKEN :: enum {
    UNDEFINED,
    EXIT,
    ADD,
    SUB,
    MULT,
    DIV,
    LPAREN, RPAREN,
    INT,
    CHAR,
    STRING
}

TOKEN_MAP := map[string]TOKEN{
    "exit" = TOKEN.EXIT,
    "quit" = TOKEN.EXIT,
    "+" = TOKEN.ADD,
    "-" = TOKEN.SUB,
    "*" = TOKEN.MULT,
    "/" = TOKEN.DIV,
    "(" = TOKEN.LPAREN,
    ")" = TOKEN.RPAREN
}

DYN_TOKENS := []TOKEN {
    TOKEN.INT,
    TOKEN.CHAR,
    TOKEN.STRING
}

get_token :: proc(s : string) -> TOKEN {
    if s in TOKEN_MAP {
        return TOKEN_MAP[s]
    }

    switch s {
        case "exit", "quit":
            return TOKEN.EXIT
        case:
            return TOKEN.UNDEFINED
    }
}

tokenize :: proc(s: string) -> TOKEN {
    trimmed := strings.trim_space(s)
    return get_token(trimmed)
}

tokenize_line :: proc(line: string) -> []TOKEN {
    tokens := [dynamic]TOKEN{}
    parts := strings.split(line, " ")
    for part in parts {
        tok := tokenize(part)
        append(&tokens, tok)
    }
    return tokens[:]
}