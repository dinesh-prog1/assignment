package main

import "fmt"

func main() {

	var nums [8]int
	fmt.Println("Enter 8 digits:")
	for i := 0; i < 8; i++ {
		fmt.Scan(&nums[i])
	}
	year := fmt.Sprintf("%d%d%d%d", nums[0], nums[1], nums[2], nums[3])
	month := fmt.Sprintf("%d%d", nums[4], nums[5])
	day := fmt.Sprintf("%d%d", nums[6], nums[7])
	hour := "13"
	minute := "00"
	result := year + "-" + month + "-" + day + " " + hour + ":" + minute
	fmt.Println("Latest date and time:", result)

}
