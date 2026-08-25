$gitignore = @'
# Logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# OS Files
.DS_Store
Thumbs.db

# IDE & Editor files
.vscode/
.idea/
*.swp
*.swo

# Environment Variables
.env
.env.local
'@

[System.IO.File]::WriteAllText("C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard\.gitignore", $gitignore, [System.Text.Encoding]::UTF8)
Write-Output ".gitignore written successfully!"
