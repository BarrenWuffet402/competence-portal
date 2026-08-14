# Competence Portal - one-command dev & deploy
# Usage:
#   make dev      -> preview locally at http://localhost:8080
#   make deploy   -> publish to Cloudflare Pages (needs CLOUDFLARE_API_TOKEN or `wrangler login`)
#   make help     -> list targets

PROJECT := competence-portal
PORT    := 8080

.PHONY: help dev deploy check

help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}{printf "  %-10s %s\n", $$1, $$2}'

dev: ## Preview locally at http://localhost:8080
	@echo "Serving on http://localhost:$(PORT)  (Ctrl-C to stop)"
	@python3 -m http.server $(PORT)

deploy: check ## Publish to Cloudflare Pages
	@npx wrangler pages deploy . --project-name=$(PROJECT) --commit-dirty=true

check: ## Verify JS syntax before shipping
	@python3 -c "import re;h=open('index.html').read();open('/tmp/_check.js','w').write(re.search(r'<script>(.*)</script>',h,re.S).group(1))"
	@node --check /tmp/_check.js && echo "JS syntax OK"
