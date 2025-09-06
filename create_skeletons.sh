#!/bin/bash

# Base directory
BASE_DIR="backstage/templates/skeletons"

# Create directories
mkdir -p $BASE_DIR/nodejs
mkdir -p $BASE_DIR/golang
mkdir -p $BASE_DIR/python

# Create Node.js skeleton
cat > $BASE_DIR/nodejs/index.js <<EOF
console.log("Hello from Node.js skeleton!");
EOF

cat > $BASE_DIR/nodejs/package.json <<EOF
{
  "name": "nodejs-skeleton",
  "version": "1.0.0",
  "main": "index.js",
  "scripts": {
    "start": "node index.js"
  }
}
EOF

# Create Golang skeleton
cat > $BASE_DIR/golang/main.go <<EOF
package main

import "fmt"

func main() {
    fmt.Println("Hello from Go skeleton!")
}
EOF

cat > $BASE_DIR/golang/go.mod <<EOF
module golang-skeleton

go 1.20
EOF

# Create Python skeleton
cat > $BASE_DIR/python/app.py <<EOF
print("Hello from Python skeleton!")
EOF

cat > $BASE_DIR/python/requirements.txt <<EOF
# Python dependencies
flask==2.3.2
EOF

echo "✅ Project skeleton created under $BASE_DIR"
