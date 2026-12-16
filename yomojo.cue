package data

providers: yomojo: {
	name:            "Yomojo"
	slug:            "yomojo"
	website_url:     "https://www.yomojo.com.au"
	connection_type: "IPoE"
	cgnat_opt_out:   "N/A"
	nbn_access_techs: ["fixed-line", "fixed-wireless"]
	upstream: backhaul: "Optus"
	notes: "Residential nbn customers receive a dynamic public IPv4 address rather than CGNAT (Yomojo blog, checked 2026-12). IPoE/DHCP authentication; no PPPoE."
	static_ip: {
		available:    true
		monthly_cost: 5
	}
	upstream: backhaul: "Optus"
}
