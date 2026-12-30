package data

providers: eightnetworks: {
	name:             "8 Networks"
	slug:             "eightnetworks"
	website_url:      "https://8networks.com.au/plans/nbn"
	connection_type:  "PPPoE"
	cgnat_opt_out:    "N/A"
	support_location: "Australia"
	static_ip: {
		available:    true
		monthly_cost: 0.0
	}
	billing_policy:     "end-of-month"
	plan_change_period: "anytime"
	upstream: enabler: "Telcoinabox"
	nbn_access_techs: ["fixed-line"]
	notes: "Fixed-line plans scraped from 8networks.com.au public plans API. Help/CIS confirm PPPoE authentication, static IP included at no extra cost, Australian support, Telcoinabox/Octane enabler, and unused mid-cycle billing not refunded on cancellation (28th–27th cycle)."
}
