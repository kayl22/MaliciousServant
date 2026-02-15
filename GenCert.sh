#!/usr/bin/env bash

openssl --version &>/dev/null || { echo -e '[!] Error, openssl isnt installed, consider installing it to generate the certificates\n'; exit 1; }

keyname="server.key"
certname="server.crt"
certreq="server.csr"

function GenCert {
	# Generate private key
	openssl genrsa -out $keyname 2048 1>/dev/null && echo "[+] Private key successfully created"
	
	# Create Cert Signing Request(CSR)
	openssl req -new -key $keyname -out $certreq 1>/dev/null && echo "[+] Cert Signing Request successfully created"

	# Generate Self-Signed Cert
	openssl x509 -req -days 36500 -in $certreq -signkey $keyname -out $certname 1>/dev/null && echo "[+] Self-Signed Cert successfully created"

	# Verifying certificate
	echo -e "\n[+] Cert verify:"
	openssl x509 -text -noout -in $certname 

	# Removing Cert Signing Request
	rm -rf ./$certreq &>/dev/null
	echo -e "\n[+] server.key path: $(pwd)/$keyname\n[+] server.crt path: $(pwd)/$certname\n"
}

GenCert
