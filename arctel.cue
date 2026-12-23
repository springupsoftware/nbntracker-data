package data

providers: arctel: {
	name:            "Arctel"
	slug:            "arctel"
	website_url:     "https://arctel.com.au"
	connection_type: "IPoE"
	cgnat_opt_out:   "paid_static_ip"
	static_ip: {
		available:    true
		monthly_cost: 5
	}
}
