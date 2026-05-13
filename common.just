# Shared recipes for all packages

# Install dependencies
setup:
    npm {{ if env("CI", "") != "" { "ci" } else { "install --userconfig=/dev/null" } }}

# Remove build artifacts
clean:
    rm -rf dist/

# Remove build artifacts and installed dependencies
clobber: clean
    rm -rf node_modules/
