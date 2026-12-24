# Local LLM tooling.
{ config, pkgs, ... }:
let
	user = "ishrak";
	home = config.users.users.${user}.home;
	group = config.users.users.${user}.group;

	# llama.cpp built with HIP/ROCm, targeting only the RX 9060 XT (gfx1200)
	# so we don't compile kernels for every AMD architecture.
	llama-cpp-rocm = pkgs.llama-cpp.override {
		rocmSupport = true;
		rocmGpuTargets = [ "gfx1200" ];
	};

	# pi: the official coding agent (badlogic/pi-mono). Pinned prebuilt Bun
	# binary; it needs its sibling files (theme, export-html, ...) next to it.
	pi-agent = pkgs.stdenv.mkDerivation rec {
		pname = "pi-agent";
		version = "1.11.0";
		src = pkgs.fetchurl {
			url = "https://github.com/badlogic/pi-mono/releases/download/v${version}/pi-linux-x64.tar.gz";
			hash = "sha256-NH4vnyoz7KCLYFh+In6pJidyvx80Rwipt/wx99K8tro=";
		};
		sourceRoot = "pi";
		nativeBuildInputs = [ pkgs.autoPatchelfHook ];
		buildInputs = [ pkgs.stdenv.cc.cc.lib ];
		# Stripping corrupts Bun's embedded payload.
		dontStrip = true;
		# Optional X11/clipboard native modules; not needed to run.
		autoPatchelfIgnoreMissingDeps = true;
		installPhase = ''
			mkdir -p $out/lib/pi $out/bin
			cp -r . $out/lib/pi
			ln -s $out/lib/pi/pi $out/bin/pi
		'';
		meta.mainProgram = "pi";
	};
in {
	environment.systemPackages = [
		llama-cpp-rocm
		pi-agent
	];

	# pi rewrites settings.json itself, so it is copied only when missing (not
	# linked). Extensions listed in it are fetched from npm by `pi install`.
	systemd.tmpfiles.rules = [
		"d ${home}/.pi 0755 ${user} ${group} -"
		"d ${home}/.pi/agent 0755 ${user} ${group} -"
		"C ${home}/.pi/agent/settings.json 0644 ${user} ${group} - ${../../config/pi/settings.json}"
	];
}
