package data

// 1. Updated for 2026 "Accelerate Great" tiers
// NBN400 is the nbn TC4 "new high speed fixed wireless" tier (400/40),
// available to eligible fixed-wireless addresses.
#SpeedTier: "NBN12" | "NBN25" | "NBN50" | "NBN100" | "NBN250" | "NBN400" | "NBN500" | "NBN750" | "NBN1000" | "NBN2000"

#ConnectionType: "PPPoE" | "IPoE" | "unknown"
#CGNATOptOut:    "available" | "unavailable" | "unknown" | "N/A" | "paid_static_ip"
#State:          "NSW" | "VIC" | "QLD" | "WA" | "SA" | "TAS" | "NT" | "ACT"

// Access technologies an RSP sells on the nbn. Drives the site-wide filter.
// Names align with the nbntracker matchmaker ("wireless"/"satellite" etc.)
#AccessTech: "fixed-line" | "fixed-wireless" | "satellite"

// The two nbn satellite products (different tiers/caps).
#SatelliteProducts: {
	sky_muster:         bool | *false
	sky_muster_premium: bool | *false
}

#PaymentMethod: {
	available:     bool | *true
	surcharge_pct: number & >=0 & <=10 | *0
	notes?:        string
}

#PaymentMethods: {
	// absent = unknown; present = explicitly modelled
	direct_debit?: #PaymentMethod
	bpay?:         #PaymentMethod
	visa_mc?:      #PaymentMethod
	amex?:         #PaymentMethod
	paypal?:       #PaymentMethod
}

#StaticIP: {
	available:    bool | *true
	monthly_cost: number | *0 // 0 = Included
	notes?:       string
}

#Plan: {
	name:          string & !=""
	speed_tier:    #SpeedTier
	download_mbps: int & >0
	upload_mbps:   int & >0
	monthly_price: number & >0

	// Support for 2026's multi-stage promo cycles
	// months: how long the promo price lasts from signup.
	// end_date: optional ISO date string ("YYYY-MM-DD", or "YYYY-MM" for
	//          month precision) until which the promo is available to new
	//          customers; absent = unknown. Format is validated by the
	//          Go loader, not CUE (CUE has no regex constraint).
	promo?: {
		price:    number & >0
		months:   int & >0
		end_date?: string
	}

	data_cap_gb?: int & >0
	category:     "residential" | "business" | "enterprise"
	technology:   "nbn" | "nbn-fw" | "satellite" | "5g" | "4g" | *"nbn"

	cis_url?: string
	notes?:   string
}

#ACCCPerformance: {
	report_period:    string
	latency_ms:       number
	latency_busy_ms:  number
	page_load_s:      number
	page_load_busy_s: number
	outage_pct:       number
}

#Upstream: {
	// The "White Label" or Platform provider (e.g., Telcoinabox, Aussie Carbon)
	enabler?: "Telcoinabox" | "Aussie Broadband" | "Superloop" | "Vocus" | "Swoop" | "None" 

	// The physical Backhaul provider to the 121 POIs
	backhaul?: "Aussie Broadband" | "Superloop" | "Vocus" | "Telstra" | "Optus" | "Own"

	// The Domestic Transit provider (often different from backhaul)
	domestic_transit?: "Aussie Broadband" | "Superloop" | "Vocus" | "Telstra" | "Own"
}

#IPv6: {
	available: bool | *false

	// The size of the delegated prefix (e.g., 56, 48, 64)
	// 56 is the "Standard" for high-end Aussie RSPs
	prefix_delegation_size?: 48 | 56 | 60 | 64

	// How the address is assigned
	assignment: "dynamic" | "static" | "sticky" | *"dynamic"

	// Common in AU: some RSPs have it but it's disabled by default
	default_enabled: bool | *false

	// Some RSPs (like Telstra/Optus) don't support Prefix Delegation properly
	supports_pd: bool | *true

	notes?: string
}


#Provider: {
	name:            string & !=""
	slug:            string & !=""
	website_url:     string & !=""

	// Access technologies this RSP sells on the nbn (drives the tech filter).
	// Default: fixed-line MTM only — every mainstream RSP sells at least this.
	nbn_access_techs: [...#AccessTech] | *["fixed-line"]

	// Optional detail for satellite RSPs (Sky Muster vs Sky Muster Plus Premium)
	satellite?: #SatelliteProducts
	connection_type: #ConnectionType | *"unknown"
	cgnat:           bool | *false
	cgnat_opt_out:   #CGNATOptOut | *"unknown"
	static_ip: #StaticIP | *{available: false}

	// Sells a VoIP/home-phone service to nbn customers (bundled or add-on).
	// false = not known to offer. See voip_notes for evidence.
	voip_available: bool | *false
	voip_notes?:    string

	plans: [...#Plan]

	referral_params?:   string
	notes?:             string
	support_location:   "Australia" | "Offshore" | "Hybrid"
	accc_performance?:  #ACCCPerformance
	notice_period_days: int | *0
	billing_policy:     "pro-rata" | "30-day-notice" | "end-of-month" | *"pro-rata"

	payment_methods?: #PaymentMethods
	pop_states?: [...#State]
	global_transit?:     bool | *false
	plan_change_period?: "daily" | "monthly" | "anytime" | "unknown"

	ipv6: #IPv6 | *{available: false}

	// Linking the upstream
	upstream: #Upstream

	// Specific tag for the GSL-backed gamers we discussed
	transit_quality: "GSL" | "Standard" | "Premium" | *"Standard"
}
