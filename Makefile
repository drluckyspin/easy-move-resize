PROJECT = easy-move-resize.xcodeproj
SCHEME  = easy-move-resize
CONFIG  = Release
DEST    = platform=macOS

.PHONY: help build build-debug run test clean open

help:
	@echo "make help         - Show this help"
	@echo "make build        - Build (Release configuration)"
	@echo "make build-debug  - Build (Debug configuration)"
	@echo "make run          - Build and run the app"
	@echo "make test         - Run tests (Debug configuration)"
	@echo "make clean        - Clean build artifacts"
	@echo "make open         - Open the Xcode project"

build:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration $(CONFIG) -destination '$(DEST)' build

build-debug:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DEST)' build

run: build
	open build/$(CONFIG)/easy-move-resize.app

test:
	xcodebuild test -project $(PROJECT) -scheme $(SCHEME) -configuration Debug -destination '$(DEST)'

clean:
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration $(CONFIG) clean

open:
	open $(PROJECT)

