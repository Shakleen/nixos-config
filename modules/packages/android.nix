# Android development: Android Studio, SDK, adb. Flutter/Dart versions are managed per-project by mise, not Nix.
{ pkgs, ... }:
let
	androidComposition = pkgs.androidenv.composeAndroidPackages {
		platformVersions = [ "36" "35" "34" ];
		buildToolsVersions = [ "36.0.0" "35.0.0" "34.0.0" ];
		includeEmulator = true;
		includeSystemImages = true;
		systemImageTypes = [ "google_apis_playstore" ];
		abiVersions = [ "x86_64" ];
		cmakeVersions = [ "3.22.1" ];
		includeNDK = true;
		ndkVersions = [ "27.0.12077973" ];
	};
	androidSdk = androidComposition.androidsdk;
in {
	nixpkgs.config.android_sdk.accept_license = true;

	environment.systemPackages = [
		pkgs.android-studio
		pkgs.android-tools # adb, fastboot
		pkgs.jdk17
		androidSdk
	];

	environment.variables = {
		ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
		ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
		JAVA_HOME = "${pkgs.jdk17}";
	};
}
