# Step 1: Use official Golang image
FROM golang:1.22

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy go.mod and go.sum first, then download dependencies
COPY go.mod go.sum ./
RUN go mod download

# Step 4: Copy app files
COPY . .

# Step 5: Build the Go binary
RUN go build -o main .

# Step 6: Expose port and run the app
EXPOSE 8080
CMD ["./main"]

