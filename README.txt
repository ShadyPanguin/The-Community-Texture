FOX TEXTURES WEBSITE STARTER

1. Preview: host this folder using a local HTTP server (for example python -m http.server 8000) and open http://localhost:8000. Do not double-click index.html: browsers block local JSON fetch.
2. Edit textures.json to change your site name, pack description, version label, and texture entries.
3. Each texture option has a files list. source is a relative file in this website; target is its exact Minecraft assets/... path inside the downloaded resource pack. A modification with multiple files can list them all.
4. Replace the demo PNG files with your actual texture files, and update their paths. The included 1-pixel demo images are NOT usable Minecraft textures.
5. Update packFormat to the correct value for the specific Minecraft Java version you support. Modern versions may also require newer metadata fields or version-specific assets. Verify against official Minecraft documentation and test in game. The demo value 15 is for Minecraft Java 1.20/1.20.1, not current versions.
6. For free publishing: create a public GitHub repository, upload index.html, textures.json and the textures folder at its root, then go to Settings > Pages and deploy from the main branch root. The site address will be https://USERNAME.github.io/REPOSITORY/.
7. The download generator refuses conflicting target paths. ZIPs use uncompressed STORE mode, suitable for small packs.

Important: this is a functional starter with DEMO data, not your actual 15 textures. It does not auto-update Minecraft pack formats or asset paths.
