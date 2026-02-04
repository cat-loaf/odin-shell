package odinshell

import "core:os"
import "core:strings"

read_input :: proc() -> (string, os.Error) {
    buf := [2048]u8{}
    read_len, err := os.read(os.stdin, buf[:])
    if err != nil {
        return "", err
    }

    res := strings.clone_from_bytes(buf[0:read_len])
    return res, nil
}