src := "./src"
package := "odinshell"
build := "./build"

run:
    odin run {{src}} 

debug:
    odin run {{src}} -debug 

build: clean_build
    odin build {{src}}
    mv {{src}}.exe ./build/{{package}}.exe

release: clean_build
    odin build {{src}} -vet 
    mv {{src}}.exe ./build/{{package}}.exe

clean_build:
    find {{build}} -type f ! -name '.gitkeep' -delete