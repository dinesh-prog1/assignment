package main

import (
	"fmt"
	"strconv"
)

func compressString(s string) string {
	if len(s) == 0 {
		return ""
	}
	result := ""
	count := 1
	for i := 1; i < len(s); i++ {
		if s[i] == s[i-1] {
			count++
		} else {
			result += string(s[i-1]) + strconv.Itoa(count)
			count = 1
		}
	}
	result += string(s[len(s)-1]) + strconv.Itoa(count)
	return result
}

func main() {
	var input string
	fmt.Print("Enter the string: ")
	fmt.Scanln(&input)
	output := compressString(input)
	fmt.Printf("Compressed string:%s, done", output)
}
