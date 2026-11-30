SDK      := .tmp/sdks/MacKernelSDK

all: build/$(NAME).kext

build/%.o: src/%.cpp | build
	$(CXX) $(CXXFLAGS) -c $< -o $@
build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build/$(NAME).kext: $(OBJS) Info.plist
	mkdir -p $@/Contents/MacOS
	$(CXX) $(LDFLAGS) $(OBJS) $(LIBS) -o $@/Contents/MacOS/$(NAME)
	cp Info.plist $@/Contents/Info.plist

build:
	mkdir -p build
clean:
	rm -rf build
