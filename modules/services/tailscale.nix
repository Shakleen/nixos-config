{ ... }: {
	services.tailscale = {
		enable = true;
		useRoutingFeatures = "client";
	};

	# Trust traffic arriving over the tailnet (tail71f199.ts.net)
	networking.firewall.trustedInterfaces = [ "tailscale0" ];
}
