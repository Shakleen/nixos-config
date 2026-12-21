# Local LLM tooling.
{ pkgs, ... }:
let
	# llama.cpp built with HIP/ROCm, targeting only the RX 9060 XT (gfx1200)
	# so we don't compile kernels for every AMD architecture.
	llama-cpp-rocm = pkgs.llama-cpp.override {
		rocmSupport = true;
		rocmGpuTargets = [ "gfx1200" ];
	};

	# pi_agent_rust: Rust port of the pi coding agent. Pinned prebuilt release binary.
	pi-agent = pkgs.stdenv.mkDerivation rec {
		pname = "pi-agent";
		version = "0.9.0";
		src = pkgs.fetchurl {
			url = "https://github.com/Dicklesworthstone/pi_agent_rust/releases/download/v${version}/pi_linux_amd64";
			hash = "sha256-N1ks/dYqUgpWUyxvsPtqBPuu5pi7x1H57l8V3/5xaUg=";
		};
		dontUnpack = true;
		nativeBuildInputs = [ pkgs.autoPatchelfHook ];
		buildInputs = [ pkgs.stdenv.cc.cc.lib ];
		installPhase = ''
			install -Dm755 $src $out/bin/pi
		'';
		meta.mainProgram = "pi";
	};
in {
	environment.systemPackages = [
		llama-cpp-rocm
		pi-agent
	];
}
