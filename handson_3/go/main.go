package main

import (
	"fmt"
	"os"
	"runtime"
)

func main() {
	host, _ := os.Hostname()
	fmt.Println("some text")
	fmt.Printf("go version: %s | os/atch: %s/%s | container: %s\n",
	runtime.Version(), runtime.GOOS, runtime.GOARCH, host)
}
