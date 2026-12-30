package data

providers: pivotel: {
	name:             "Pivotel"
	slug:             "pivotel"
	website_url:      "https://www.pivotel.com.au/nbn"
	connection_type:  "unknown"
	cgnat:            true
	cgnat_opt_out:    "unavailable"
	support_location: "Australia"
	static_ip: {
		available:    false
		monthly_cost: 0.0
	}
	billing_policy:     "end-of-month"
	plan_change_period: "anytime"
	voip_notes:         "CIS states plan does not include a phone line (checked 2026-12-31)"
	nbn_access_techs: ["fixed-line", "fixed-wireless", "satellite"]
	satellite: sky_muster_premium: true
	notes: "Fixed-line, Fixed Wireless, and Sky Muster Plus Premium plans scraped from pivotel.com.au/nbn. CIS confirms private IP (CGNAT) with no static public IP available, Australian support, and unused mid-cycle billing not refunded on cancellation."
}
