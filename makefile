install:
	@go version &>/dev/null || { echo -e '\n[!] golang toolchain inst installed, consider installing it'; exit 1; }
	@GOOS=windows GOARCH=386 go build -trimpath -ldflags="-s -w" -o MaliciousServant.exe ./src &>/dev/null || { echo -e '\n[!] There was an error on the compilation'; exit 1; } 
	@echo -e '\n[+] MaliciousServant successfully compiled, path: $(pwd)/MaliciousServant.exe'
