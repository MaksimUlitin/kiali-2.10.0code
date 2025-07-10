
SHELL = /usr/bin/env bash -o pipefail
.SHELLFLAGS = -ec
GOOS=linux
GOARCH=amd64
VERSION = v1.78.7
COMMIT_HASH = $(shell git rev-parse HEAD)
GO_ACTUAL_VERSION = 1.24.2
GO ?= /usr/local/go/bin/go
GO_TEST_FLAGS ?=


## build: Runs `make go-check` internally and build Kiali binary
.PHONY: build
build:
	@echo Building...
	go build -mod=vendor \
		-a -o binaryFiles/visl -ldflags '-X main.version=${VERSION} -X main.commitHash=${COMMIT_HASH} -X main.goVersion=${GO_ACTUAL_VERSION}' kiali.go
