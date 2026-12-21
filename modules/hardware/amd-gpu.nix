# AMD Radeon RX 9060 XT (RDNA4, gfx1200): kernel driver + ROCm runtime for compute.
{ pkgs, ... }: {
	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};
	hardware.amdgpu.initrd.enable = true;

	# ROCm/HIP runtime and tools (rocminfo, rocm-smi)
	hardware.amdgpu.opencl.enable = true;
	environment.systemPackages = with pkgs.rocmPackages; [
		rocminfo
		rocm-smi
	];

	# /dev/kfd and /dev/dri/renderD* access for compute
	users.users.ishrak.extraGroups = [ "render" ];
}
