# GPG file signing

You need GPG installed and an existing GPG signing key.

From this directory, run:

```bash
./sign-file.sh document.pdf
```

This creates `document.pdf.asc`, an ASCII-armored detached signature. To choose another output path:

```bash
./sign-file.sh document.pdf signature.asc
```

Verify the signature with:

```bash
gpg --verify document.pdf.asc document.pdf
```
