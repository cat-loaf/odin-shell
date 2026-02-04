package odinshell

import "core:fmt"
import "core:os"
import "core:strings"


repl :: proc() {
    for {
        input, err := read_input()
        if err != nil {
            fmt.println("Error reading input: ", err)
            break
        }
        toks : []TOKEN = tokenize_line(input)
        
        if toks[0] == TOKEN.EXIT {
            fmt.println("Exiting...")
            break
        }

        fmt.printfln("Entered:\"%s\"", input)
        break;
    }
}


main :: proc() {
    repl()
}