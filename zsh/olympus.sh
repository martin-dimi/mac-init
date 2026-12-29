# Only for olympus, my home server. No secrets here, they go in secrets.sh

# Playwright CLI snapshots go here instead of the current folder
export PLAYWRIGHT_MCP_OUTPUT_DIR=/tmp/playwright-cli

# Open agent tabs in the background so Chrome doesn't steal focus
export PLAYWRIGHT_MCP_BACKGROUND=1
