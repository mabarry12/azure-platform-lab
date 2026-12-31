package main

import (
	"fmt"
	"log"
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("GET /healthz", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "ok")
	})

	http.HandleFunc("GET /{$}", func(w http.ResponseWriter, r *http.Request) {
		secret := "missing"
		if os.Getenv("APP_MESSAGE") != "" {
			secret = "loaded"
		}
		fmt.Fprintf(w, "hello from version %s, secret: %s\n", os.Getenv("APP_VERSION"), secret)
	})

	log.Println("listening on 8080")
	log.Fatal(http.ListenAndServe(":8080", nil))
}
