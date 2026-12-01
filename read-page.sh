#!/bin/sh
set -eu

claude 'Use Bumblebeez MCP to start a Batch browser, open https://example.com, read the visible page, and report its title and a short summary. End the browser when finished. If creation times out, check browser_list and retry with the same request_id and settings; do not create a second browser.'
