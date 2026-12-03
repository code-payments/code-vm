# The integration tests load target/deploy/code_vm_program.so into litesvm 0.2.x,
# which runs the Solana 1.18 runtime and only accepts SBPF v0 programs. Newer
# cargo-build-sbf releases default to SBPF v3, so pin v0 when the flag is supported.
# (The 1.18.x toolchain does not accept "--arch v0" but already builds v0.)
SBF_ARCH := $(shell cargo build-sbf --help 2>/dev/null | grep -q "possible values: v0" && echo "--arch v0")

.PHONY: build test

build:
	cargo build-sbf $(SBF_ARCH)

test:
	cargo test-sbf $(SBF_ARCH) -- --nocapture
