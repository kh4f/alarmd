lint:
	cargo fmt --check
	cargo clippy -- -D warnings

build action="":
	{{ if action == "kill" { "taskkill //f //im Alarmd.exe || true" } else { "" } }}
	cargo b -r

refresh-icons:
	taskkill //f //im explorer.exe
	start explorer.exe