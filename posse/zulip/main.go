package main

import "github.com/containers/storage"


func main() {

	// reads /etc/containers/*.json
	options, err := storage.DefaultStorageOptions(false, 0)
	if err != nil {
		panic(err)
	}

	// options.RunRoot = "/path/to/root"
	// options.GraphRoot = "/path/to/graph/root"
	// options.GraphDriverName = "vfs" | "overlay" | etc
	// ...

	store, err := storage.GetStore(options)
	if err != nil {
		panic(err)
	}

	status, err := store.Status()
	if err != nil {
		panic(err)
	}

}
