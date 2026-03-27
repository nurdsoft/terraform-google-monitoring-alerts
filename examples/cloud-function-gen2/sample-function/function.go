package function

import (
	"context"
	"fmt"
)

// HelloWorld is a simple Cloud Function for testing
func HelloWorld(ctx context.Context, m interface{}) error {
	fmt.Println("Hello, World!")
	return nil
}
