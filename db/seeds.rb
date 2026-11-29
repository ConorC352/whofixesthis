# Create Problem Categories
categories = [
  {
    name: "Electricity Outage/Fault",
    description: "Electricity outages, power cuts, and electrical network faults",
    emergency_phone: "1800 372 999",
    emergency_guidance: "For downed or sparking power lines, damaged electrical equipment, or any immediate danger, call ESB Networks' 24-hour emergency line. Stay well clear of damaged lines.",
    email_template: "Subject: Electricity Fault Report — [YOUR ADDRESS], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report an electricity fault at the following location:\n\n  Address:    [YOUR FULL ADDRESS]\n  Eircode:    [EIRCODE]\n  Date/Time:  [DATE AND TIME FAULT BEGAN]\n  Description: [e.g. Complete power outage / flickering lights / damaged cable on street]\n\nPlease log this fault and provide a reference number. If this is an emergency or involves a downed power line, I understand the emergency line is 1800 372 999.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Water Supply Issues",
    description: "Water supply problems, leaks, low pressure, and water quality issues",
    emergency_phone: "1800 278 278",
    emergency_guidance: "For burst mains, major leaks, sewer flooding, or immediate risks to water supply, call Uisce Éireann's 24-hour emergency line.",
    email_template: "Subject: Water Supply Issue Report — [YOUR ADDRESS], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a water supply issue at the following location:\n\n  Address:    [YOUR FULL ADDRESS]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Issue type: [e.g. No water supply / low pressure / discoloured water / burst main on street]\n  Description: [Further details]\n\nPlease investigate and advise on the expected resolution time. For emergencies the 24-hour line is 1800 278 278.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Pothole & Road Damage",
    description: "Potholes, cracked pavements, and damaged road surfaces",
    email_template: "Subject: Road Defect Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a road defect at the following location:\n\n  Location:   [STREET NAME OR NEAREST LANDMARK]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Pothole approx. 40cm wide, 8cm deep, in left lane near junction with X Street]\n\nThis defect poses a risk to road users and cyclists. I would be grateful if it could be inspected and repaired as soon as possible.\n\nPlease confirm receipt of this report and provide a reference number.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Drainage Issues",
    description: "Problems with surface water drainage, sewerage systems, and flooding",
    email_template: "Subject: Drainage Issue Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a drainage issue at the following location:\n\n  Location:   [STREET NAME OR NEAREST LANDMARK]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Blocked drain causing surface flooding / standing water on footpath after rainfall]\n\nThis issue is causing difficulty for pedestrians and may worsen during heavy rainfall. I would appreciate an inspection at your earliest convenience.\n\nPlease confirm receipt of this report and advise on expected response time.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Street Lighting",
    description: "Faulty or missing street lights and public lighting issues",
    email_template: "Subject: Street Lighting Fault Report — [STREET NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a public lighting fault at the following location:\n\n  Location:   [STREET NAME / POLE NUMBER IF VISIBLE]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Fault type: [e.g. Light not working / flickering / damaged pole / light on during daytime]\n\nThis fault creates a safety concern for pedestrians, cyclists, and drivers, particularly during the winter months.\n\nPlease arrange for inspection and repair at your earliest convenience, and confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Litter & Illegal Dumping",
    description: "Street cleaning services and reporting of illegal waste disposal",
    email_template: "Subject: Illegal Dumping / Litter Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report an illegal dumping / litter issue at the following location:\n\n  Location:   [SPECIFIC STREET, LANE, OR AREA]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Mattresses and black bags dumped at entrance to laneway / accumulation of litter on footpath]\n\nThis waste is unsightly and poses a potential health and environmental hazard. I request that it be cleared and, where possible, the responsible party identified.\n\nPlease confirm receipt and advise on expected clearance.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Graffiti & Vandalism",
    description: "Removal of graffiti and repair of vandalized public property",
    email_template: "Subject: Graffiti / Vandalism Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report graffiti / vandalism at the following location:\n\n  Location:   [SPECIFIC WALL, BRIDGE, OR STRUCTURE]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Graffiti on railway bridge wall, approximately 3 metres wide / damaged bus shelter]\n\nI would be grateful if this could be removed / repaired in a timely manner to maintain the appearance of the area.\n\nPlease confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Parking & Traffic",
    description: "Parking violations, traffic congestion, and traffic management issues",
    email_template: "Subject: Parking / Traffic Issue Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a persistent parking or traffic management issue at the following location:\n\n  Location:   [STREET NAME / JUNCTION]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE — or \"ongoing\"]\n  Issue type: [e.g. Vehicles regularly blocking yellow lines / dangerous parking at school / junction visibility issue]\n  Description: [Further details]\n\nThis issue is creating a safety risk / traffic obstruction and I would appreciate enforcement action or traffic management review.\n\nPlease confirm receipt of this report.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Gas Leak & Gas Network Fault",
    description: "Gas smells, suspected leaks, damaged gas pipes, and gas network safety faults",
    emergency_phone: "1800 20 50 50",
    emergency_guidance: "If you smell gas or suspect a leak, leave the area immediately and call Gas Networks Ireland from a safe location. Do not use switches, phones, or flames near the suspected leak.",
    email_template: "Subject: Gas Safety Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a suspected gas leak or gas network fault at the following location:\n\n  Location:   [STREET NAME / NEAREST LANDMARK]\n  Eircode:    [EIRCODE]\n  Date/Time:  [DATE AND TIME]\n  Description: [e.g. Smell of gas on street / damaged pipe / exposed gas line]\n\nIf there is an immediate smell of gas, I understand this is an emergency and should be reported by phone from a safe location.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "National Road & Motorway Defect",
    description: "Defects, hazards, and faults on motorways, the M50, and national roads",
    email_template: "Subject: National Road Defect Report — [ROAD NAME], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a defect or hazard on a national road or motorway:\n\n  Road:       [ROAD / MOTORWAY NAME]\n  Location:   [DIRECTION, JUNCTION, OR KILOMETRE MARKER]\n  Eircode:    [EIRCODE IF KNOWN]\n  Date seen:  [DATE]\n  Description: [e.g. Damaged carriageway / broken barrier / flooding on hard shoulder]\n\nPlease confirm receipt and advise on expected inspection or repair.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Rail & Level Crossing Fault",
    description: "Rail infrastructure, station, lift, escalator, and level-crossing faults",
    email_template: "Subject: Rail / Level Crossing Fault Report — [LOCATION]\n\nDear [AGENCY],\n\nI am writing to report a rail or level-crossing fault:\n\n  Location:   [STATION / CROSSING ID / ROUTE]\n  Date/Time:  [DATE AND TIME]\n  Issue type: [e.g. Barrier not lowering / warning light fault / lift out of service / damaged platform]\n  Description: [Further details]\n\nPlease confirm receipt and advise on the expected response.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Flood Defence & Arterial Drainage",
    description: "Flood defence, arterial drainage, and major flood-risk infrastructure issues",
    emergency_guidance: "If flooding threatens life or there is immediate danger, call 999/112. For non-emergency flood defence or drainage defects, use the contacts below.",
    email_template: "Subject: Flood Defence Report — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a flood defence or arterial drainage issue:\n\n  Location:   [STREET / WATERCOURSE / DEFENCE SCHEME]\n  Eircode:    [EIRCODE]\n  Date seen:  [DATE]\n  Description: [e.g. Damaged flood wall / blocked arterial channel / defence gate not closing]\n\nIf there is active flooding or immediate danger, I understand the emergency services and local authority should be contacted first.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  },
  {
    name: "Serious Environmental Pollution",
    description: "Serious pollution, licensed-site breaches, and national environmental enforcement complaints",
    emergency_guidance: "If there is fire, chemical exposure, or immediate danger to life, call 999/112. For non-emergency pollution complaints, use the contacts below.",
    email_template: "Subject: Environmental Pollution Complaint — [LOCATION], [EIRCODE]\n\nDear [AGENCY],\n\nI am writing to report a serious environmental pollution issue:\n\n  Location:      [STREET / SITE NAME / WATERCOURSE]\n  Eircode:       [EIRCODE]\n  Date/Time:     [DATE AND TIME]\n  Pollution type: [e.g. Industrial discharge / smoke / odour / dust / waste at licensed facility]\n  Description:   [Further details]\n\nPlease confirm receipt and advise how the complaint will be assessed.\n\nYours sincerely,\n[YOUR NAME]\n[YOUR PHONE NUMBER]\n[YOUR EMAIL]"
  }
]

problem_categories = categories.map do |attributes|
  ProblemCategory.find_or_create_by!(name: attributes[:name]) do |category|
    category.assign_attributes(attributes.except(:name))
  end
end

# Convenience references using actual created IDs
electricity, water_supply, potholes, drainage, lighting, litter, graffiti, parking, gas, national_roads, rail, flood_defences, pollution = problem_categories.map(&:id)

# Create Irish Councils
councils = [
  { name: "Dublin City Council",                   county: "Dublin",   website: "https://www.dublincity.ie" },
  { name: "Cork City Council",                     county: "Cork",     website: "https://www.corkcity.ie" },
  { name: "Cork County Council",                   county: "Cork",     website: "https://www.corkcoco.ie" },
  { name: "Galway City Council",                   county: "Galway",   website: "https://www.galwaycity.ie" },
  { name: "Galway County Council",                 county: "Galway",   website: "https://www.galway.ie" },
  { name: "Limerick City & County Council",        county: "Limerick", website: "https://www.limerick.ie" },
  { name: "Waterford City & County Council",       county: "Waterford", website: "https://waterfordcouncil.ie" },
  { name: "Dun Laoghaire-Rathdown County Council", county: "Dublin",   website: "https://www.dlrcoco.ie" },
  { name: "Fingal County Council",                 county: "Dublin",   website: "https://www.fingal.ie" },
  { name: "South Dublin County Council",           county: "Dublin",   website: "https://www.sdcc.ie" },
  { name: "Wicklow County Council",                county: "Wicklow",  website: "https://www.wicklowcoco.ie" },
  { name: "Kildare County Council",                county: "Kildare",  website: "https://www.kildarecoco.ie" },
  { name: "Wexford County Council",                county: "Wexford",  website: "https://www.wexfordcoco.ie" },
  { name: "Laois County Council",                  county: "Laois",    website: "https://www.laois.ie" },
  { name: "Kerry County Council",                  county: "Kerry",    website: "https://www.kerrycoco.ie" },
  { name: "Donegal County Council",                county: "Donegal",  website: "https://www.donegalcoco.ie" },
  { name: "Leitrim County Council",                county: "Leitrim",  website: "https://www.leitrim.ie" },
  { name: "Kilkenny County Council",               county: "Kilkenny", website: "https://www.kilkennycoco.ie" },
  { name: "Clare County Council",                  county: "Clare",    website: "https://www.clarecoco.ie" },
  { name: "Meath County Council",                  county: "Meath",    website: "https://www.meath.ie" },
  { name: "Tipperary County Council",              county: "Tipperary", website: "https://www.tipperarycoco.ie" },
  { name: "Mayo County Council",                   county: "Mayo",     website: "https://www.mayo.ie" },
  { name: "Louth County Council",                  county: "Louth",    website: "https://www.louthcoco.ie" },
  { name: "Offaly County Council",                 county: "Offaly",   website: "https://www.offaly.ie" },
  { name: "Westmeath County Council",              county: "Westmeath", website: "https://www.westmeathcoco.ie" },
  { name: "Roscommon County Council",              county: "Roscommon", website: "https://www.roscommoncoco.ie" },
  { name: "Monaghan County Council",               county: "Monaghan", website: "https://monaghan.ie" },
  { name: "Cavan County Council",                  county: "Cavan",    website: "https://www.cavancoco.ie" },
  { name: "Sligo County Council",                  county: "Sligo",    website: "https://www.sligococo.ie" },
  { name: "Longford County Council",               county: "Longford", website: "https://www.longfordcoco.ie" },
  { name: "Carlow County Council",                 county: "Carlow",   website: "https://carlow.ie" }
]

cc = councils.map do |attributes|
  Council.find_or_create_by!(name: attributes[:name]) do |council|
    council.assign_attributes(attributes.except(:name))
  end
end
dublin_city, cork_city, cork_county, galway_city, galway_county, limerick, waterford,
dlr, fingal, south_dublin, wicklow, kildare, wexford, laois, kerry, donegal, leitrim, kilkenny, clare, meath, tipperary, mayo, louth, offaly, westmeath, roscommon, monaghan, cavan, sligo, longford, carlow = cc

dcc_agencies_data = [
  {
    name: "Dublin City Council - Roads & Traffic",
    description: "Road and footpath repairs, potholes, kerbs, and surface defects in Dublin City",
    phone: "+353 1 222 2507", email: "roadmaintenance@dublincity.ie",
    website: "https://www.dublincity.ie/road-maintenance/maintaining-roads-dublin/report-issue-road-or-footpath",
    source_url: "https://www.dublincity.ie/road-maintenance/maintaining-roads-dublin/report-issue-road-or-footpath",
    council: dublin_city, categories: [potholes]
  },
  {
    name: "Dublin City Council - Surface Water & Drainage",
    description: "Blocked gullies, surface water drainage, and local flooding in Dublin City",
    phone: "+353 1 222 2222", email: "cqsurfacewater@dublincity.ie",
    website: "https://www.dublincity.ie/waste-and-recycling/find-out-about-waste-water/report-blocked-gully",
    source_url: "https://www.dublincity.ie/waste-and-recycling/find-out-about-waste-water/report-blocked-gully",
    council: dublin_city, categories: [drainage]
  },
  {
    name: "Dublin City Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, street cleaning, and graffiti reports in Dublin City",
    phone: "+353 1 222 2222", email: "customerservices@dublincity.ie",
    website: "https://www.dublincity.ie/people-and-communities/learn-about-community-improvement-initiatives/report-litter-graffiti-or-illegal-dumping",
    source_url: "https://www.dublincity.ie/people-and-communities/learn-about-community-improvement-initiatives/report-litter-graffiti-or-illegal-dumping",
    council: dublin_city, categories: [graffiti, litter]
  },
  {
    name: "Dublin City Council - Public Lighting",
    description: "Faulty or missing street lights and public lighting issues in Dublin City",
    phone: "+353 1 222 2222", email: "lighting@dublincity.ie",
    website: "https://www.dublincity.ie/public-realm-and-road-maintenance/maintaining-street-lights-dublin-city/report-street-light-faults-or-emergencies",
    source_url: "https://www.dublincity.ie/public-realm-and-road-maintenance/maintaining-street-lights-dublin-city/report-street-light-faults-or-emergencies",
    council: dublin_city, categories: [lighting]
  },
  {
    name: "Dublin City Council - Parking & Traffic",
    description: "Parking rules, enforcement, and on-street parking issues in Dublin City",
    phone: "+353 1 222 2261", email: "parkingenforcement@dublincity.ie",
    website: "https://www.dublincity.ie/travel-and-transport/find-parking-dublin/where-park-dublin-city",
    source_url: "https://www.dublincity.ie/travel-and-transport/find-parking-dublin/where-park-dublin-city",
    council: dublin_city, categories: [parking]
  },
  {
    name: "Dublin City Council - Traffic Management & Signals",
    description: "Traffic signal faults, congestion reports, and 24-hour traffic management issues in Dublin City",
    phone: "1800 29 39 49", email: "trafficcontrolroom@dublincity.ie",
    website: "https://www.dublincity.ie/road-maintenance/maintaining-street-lights-dublin-city/report-faulty-traffic-signals",
    source_url: "https://www.dublincity.ie/road-maintenance/maintaining-street-lights-dublin-city/report-faulty-traffic-signals",
    council: dublin_city, categories: [parking]
  }
]

donegal_agencies_data = [
  {
    name: "Donegal County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road gullies, and surface water drainage issues in County Donegal",
    phone: "+353 74 91 53900", email: "info@donegalcoco.ie",
    website: "https://www.donegalcoco.ie/en/services/roads/report-it/potholes-incl-ipb-insurance-pothole-app",
    source_url: "https://www.donegalcoco.ie/en/services/roads/report-it/potholes-incl-ipb-insurance-pothole-app",
    council: donegal, categories: [drainage, potholes]
  },
  {
    name: "Donegal County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and street cleaning reports in County Donegal",
    phone: "+353 74 91 53900", email: "info@donegalcoco.ie",
    website: "https://www.donegalcoco.ie/en/services/environment/waste-prevention-recycling-and-collection/litter-and-waste-complaints",
    source_url: "https://www.donegalcoco.ie/en/services/environment/waste-prevention-recycling-and-collection/litter-and-waste-complaints",
    council: donegal, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Donegal Public Lighting",
    description: "Public lighting contractor for Donegal County Council; report faulty or damaged street lights directly",
    phone: "1800 150 150", email: "donegal@electricskyline.ie",
    website: "https://www.donegalcoco.ie/en/services/roads/report-it/public-lighting",
    source_url: "https://www.donegalcoco.ie/en/services/roads/report-it/public-lighting",
    council: donegal, categories: [lighting]
  },
  {
    name: "Donegal County Council - Parking Section",
    description: "Parking permits, enforcement queries, and parking issues in County Donegal",
    phone: "+353 74 91 53900", email: "parkingsection@donegalcoco.ie",
    website: "https://www.donegalcoco.ie/en/services/parking-section",
    source_url: "https://www.donegalcoco.ie/media/ohqhvqao/letterkenny-residents-parking-permit-application-form-2021.pdf",
    council: donegal, categories: [parking]
  }
]

leitrim_agencies_data = [
  {
    name: "Leitrim County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, and surface water drainage issues in County Leitrim",
    phone: "+353 71 9620005", email: "roads@leitrimcoco.ie",
    website: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Contact-Us/",
    source_url: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Contact-Us/",
    council: leitrim, categories: [drainage, potholes]
  },
  {
    name: "Leitrim County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Leitrim",
    phone: "1800 205 205", email: "environmentalcomplaints@leitrimcoco.ie",
    website: "https://www.leitrim.ie/Council/Services/Environment-Climate-Action/Environmental-Complaints/",
    source_url: "https://www.leitrim.ie/Council/Services/Environment-Climate-Action/Environmental-Complaints/",
    council: leitrim, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Leitrim Public Lighting",
    description: "Public lighting contractor for Leitrim County Council; report faulty or damaged street lights directly",
    phone: "(094) 936 0954", email: "faults@electricskyline.ie",
    website: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Public-Lighting/",
    source_url: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Public-Lighting/",
    council: leitrim, categories: [lighting]
  },
  {
    name: "Leitrim County Council - Parking & Traffic",
    description: "Parking permits, parking fines and disputes, traffic management, and on-street parking issues in County Leitrim",
    phone: "+353 71 9620005", email: "roads@leitrimcoco.ie",
    website: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Parking/",
    source_url: "https://www.leitrim.ie/Council/Services/Roads-and-Transportation/Contact-Us/",
    council: leitrim, categories: [parking]
  }
]

kilkenny_agencies_data = [
  {
    name: "Kilkenny County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, and surface water drainage issues in County Kilkenny",
    phone: "+353 56 7794060", email: "roads@kilkennycoco.ie",
    website: "https://www.kilkennycoco.ie/eng/services/roads/",
    source_url: "https://www.kilkennycoco.ie/eng/services/roads/",
    council: kilkenny, categories: [drainage, potholes]
  },
  {
    name: "Kilkenny County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Kilkenny",
    phone: "1800 200 156", email: "environment@kilkennycoco.ie",
    website: "https://www.kilkennycoco.ie/eng/services/environment/litter/",
    source_url: "https://kilkennycoco.ie/eng/services/environment/contact_us/",
    council: kilkenny, categories: [graffiti, litter]
  },
  {
    name: "Kilkenny County Council - Public Lighting",
    description: "Faulty or missing street lights and public lighting issues in County Kilkenny; report via the Dead Sure portal or public lighting email",
    phone: "+353 56 7794000", email: "PublicLighting-fault@kilkennycoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wICiSDwMcdprySpeSK4WR2Ux%2bS3QueuqRWWff%2fEvBiwZ",
    source_url: "https://kilkennycoco.ie/eng/your_council/online-services/report-it/",
    council: kilkenny, categories: [lighting]
  },
  {
    name: "Kilkenny County Council - Parking & Traffic",
    description: "Parking permits, parking fines and disputes, traffic management, and on-street parking issues in County Kilkenny",
    phone: "+353 56 7794540", email: "trafficfines@kilkennycoco.ie",
    website: "https://kilkennycoco.ie/eng/services/traffic/",
    source_url: "https://kilkennycoco.ie/eng/services/traffic/",
    council: kilkenny, categories: [parking]
  }
]

clare_agencies_data = [
  {
    name: "Clare County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, and surface water drainage issues in County Clare",
    phone: "+353 65 6846313", email: "roads@clarecoco.ie",
    website: "https://www.clarecoco.ie/roads-parking-and-travel/road-maintenance-and-improvement-schemes/report-damaged-road",
    source_url: "https://www.clarecoco.ie/roads-parking-and-travel/road-maintenance-and-improvement-schemes/report-damaged-road",
    council: clare, categories: [drainage, potholes]
  },
  {
    name: "Clare County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Clare",
    phone: "1800 606 706", email: "enviroff@clarecoco.ie",
    website: "https://www.clarecoco.ie/environment-water-and-waste/environmental-protection/submit-environmental-complaint-or-query",
    source_url: "https://www.clarecoco.ie/environment-water-and-waste/environmental-protection/submit-environmental-complaint-or-query",
    council: clare, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Clare Public Lighting",
    description: "Public lighting contractor for Clare County Council; report faulty or damaged street lights directly",
    phone: "1800 150 150", email: "info@electricskyline.ie",
    website: "https://www.clarecoco.ie/roads-parking-and-travel/road-maintenance-and-improvement-schemes/public-lighting",
    source_url: "https://www.clarecoco.ie/roads-parking-and-travel/road-maintenance-and-improvement-schemes/public-lighting",
    council: clare, categories: [lighting]
  },
  {
    name: "Clare County Council - Parking & Traffic",
    description: "Parking fines, parking permits, traffic management, and on-street parking issues in County Clare",
    phone: "+353 65 6821616", email: "trafficteam@clarecoco.ie",
    website: "https://www.clarecoco.ie/roads-parking-and-travel/parking-and-traffic-fines/traffic-fines",
    source_url: "https://www.clarecoco.ie/roads-parking-and-travel/parking-and-traffic-fines/traffic-fines",
    council: clare, categories: [parking]
  }
]

meath_agencies_data = [
  {
    name: "Meath County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, and flooding on public roads in County Meath",
    phone: "046 909 7000", email: "customerservice@meathcoco.ie",
    website: "https://www.meath.ie/council/council-services/roads-and-travel/road-network-management",
    source_url: "https://www.meath.ie/council/your-council/about-meath-council/contact-us-office-locations-and-contact-details",
    council: meath, categories: [drainage, potholes]
  },
  {
    name: "Meath County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Meath",
    phone: "046 909 7000", email: "environment@meathcoco.ie",
    website: "https://www.meath.ie/council/council-services/environment/litter-and-dumping",
    source_url: "https://www.meath.ie/council/council-services/environment/litter-and-dumping/illegal-dumping",
    council: meath, categories: [graffiti, litter]
  },
  {
    name: "Meath County Council - Public Lighting",
    description: "Faulty or missing public lights in County Meath; include the pole number when reporting",
    phone: "046 909 7000", email: "customerservice@meathcoco.ie",
    website: "https://www.meath.ie/council/council-services/roads-and-travel/lighting/public-lighting",
    source_url: "https://www.meath.ie/council/council-services/roads-and-travel/lighting/public-lighting",
    council: meath, categories: [lighting]
  },
  {
    name: "Meath County Council - Parking & Traffic",
    description: "Parking fines, permits, traffic signals, and traffic management issues in County Meath",
    phone: "046 909 7000", email: "Parking@meathcoco.ie",
    website: "https://www.meath.ie/council/council-services/roads-and-travel/parking/parking-fines",
    source_url: "https://www.meath.ie/council/council-services/roads-and-travel/parking/parking-fines",
    council: meath, categories: [parking]
  }
]

tipperary_agencies_data = [
  {
    name: "Tipperary County Council - Roads & Drainage",
    description: "Potholes, damaged roads and footpaths, road drainage, and surface water issues in County Tipperary",
    phone: "0818 06 5000", email: "customerservices@tipperarycoco.ie",
    website: "https://www.tipperarycoco.ie/roads-and-transport/damaged-road-and-footpath-reporting",
    source_url: "https://www.tipperarycoco.ie/roads-and-transport/damaged-road-and-footpath-reporting",
    council: tipperary, categories: [drainage, potholes]
  },
  {
    name: "Tipperary County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Tipperary",
    phone: "0818 06 5000", email: "customerservices@tipperarycoco.ie",
    website: "https://www.tipperarycoco.ie/environment/litter-regulations-enforcement",
    source_url: "https://www.tipperarycoco.ie/environment/environmental-awareness-initiatives/environmental-complaints",
    council: tipperary, categories: [graffiti, litter]
  },
  {
    name: "Tipperary County Council - Public Lighting",
    description: "Faulty public lighting in County Tipperary; report via the official Street Lighting Fault App or customer services",
    phone: "0818 06 5000", email: "customerservices@tipperarycoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wMzeMRPNrALJAXPy0%2f1HqVI91%2bnhKLnBqm1rDSRwCjeu",
    source_url: "https://www.tipperarycoco.ie/roads-and-transport/public-lighting-fault-reporting",
    council: tipperary, categories: [lighting]
  },
  {
    name: "Tipperary County Council - Parking & Traffic",
    description: "Parking fines, parking enforcement, traffic signals, and traffic management issues in County Tipperary",
    phone: "0818 06 5000", email: "customerservices@tipperarycoco.ie",
    website: "https://www.tipperarycoco.ie/roads-and-transport/street-parking-enforcement",
    source_url: "https://www.tipperarycoco.ie/roads-and-transport/street-parking-enforcement",
    council: tipperary, categories: [parking]
  }
]

mayo_agencies_data = [
  {
    name: "Mayo County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, surface water drainage, and road drainage issues in County Mayo",
    phone: "+353 94 906 4000", email: "Roads@mayococo.ie",
    website: "https://www.mayo.ie/roads/contact",
    source_url: "https://www.mayo.ie/roads/contact",
    council: mayo, categories: [drainage, potholes]
  },
  {
    name: "Mayo County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Mayo",
    phone: "+353 94 906 4000", email: "environment@mayococo.ie",
    website: "https://www.mayo.ie/en-ie/your-council/services/environment/litter-management",
    source_url: "https://www.mayo.ie/en-ie/your-council/services/environment/complaints",
    council: mayo, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Mayo Public Lighting",
    description: "Public lighting contractor for Mayo County Council; report faulty street lights directly",
    phone: "1890 328587", email: "mayo@electricskyline.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wHA%2bPrg6%2bb0tGLGJ0s2GoTc%3d",
    source_url: "https://www.mayo.ie/road-maintenance/public-lighting",
    council: mayo, categories: [lighting]
  },
  {
    name: "Mayo County Council - Parking & Traffic",
    description: "Parking queries, traffic management, and road safety issues in County Mayo; local Municipal Districts handle area-specific permits",
    phone: "+353 94 906 4000", email: "roadsafety@mayococo.ie",
    website: "https://www.mayo.ie/parking-management",
    source_url: "https://www.mayo.ie/en-ie/your-council/services/road-safety/contact-us-for-more-information",
    council: mayo, categories: [parking]
  }
]

louth_agencies_data = [
  {
    name: "Louth County Council - Roads & Drainage",
    description: "Potholes, damaged footpaths, drainage not working on public roads and footpaths, and surface water issues in County Louth",
    phone: "042 933 5457", email: "info@louthcoco.ie",
    website: "https://www.louthcoco.ie/services/operations-environmental-delivery/frequently-asked-questions-faqs/",
    source_url: "https://www.louthcoco.ie/services/operations-environmental-delivery/frequently-asked-questions-faqs/",
    council: louth, categories: [drainage, potholes]
  },
  {
    name: "Louth County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Louth",
    phone: "042 933 5457", email: "environmentalcompliance@louthcoco.ie",
    website: "https://www.louthcoco.ie/en/services/environment/litter",
    source_url: "https://louthcoco.ie/en/services/environment/waste/contact-us",
    council: louth, categories: [graffiti, litter]
  },
  {
    name: "Louth County Council - Public Lighting",
    description: "Faulty public lighting in County Louth; report via the official DeadSure map, ideally with the pole number",
    phone: "042 933 5457", email: "info@louthcoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wB4zu0BrOV%2bN9a1mwqeV%2bnU%3d",
    source_url: "https://www.louthcoco.ie/services/operations-environmental-delivery/frequently-asked-questions-faqs/",
    council: louth, categories: [lighting]
  },
  {
    name: "Louth County Council - Parking & Traffic",
    description: "Pay parking, traffic fines, disabled parking bays, traffic management, and traffic signal faults in County Louth",
    phone: "042 933 5457", email: "info@louthcoco.ie",
    website: "https://www.louthcoco.ie/services/pay-parking-traffic-management/",
    source_url: "https://www.louthcoco.ie/services/pay-parking-traffic-management/",
    council: louth, categories: [parking]
  }
]

offaly_agencies_data = [
  {
    name: "Offaly County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, and surface water drainage issues in County Offaly",
    phone: "057 9357415", email: "RoadsAdmin@offalycoco.ie",
    website: "https://www.offaly.ie/fix-your-street/",
    source_url: "https://www.offaly.ie/fix-your-street/",
    council: offaly, categories: [drainage, potholes]
  },
  {
    name: "Offaly County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Offaly",
    phone: "057 9357403", email: "environment@offalycoco.ie",
    website: "https://www.offaly.ie/grafitti-litter-and-dumping/",
    source_url: "https://www.offaly.ie/waste-pollution-complaint-reporting/",
    council: offaly, categories: [graffiti, litter]
  },
  {
    name: "Offaly County Council - Public Lighting",
    description: "Faulty public lighting in County Offaly; report via the Offaly DeadSure portal or the Roads Section",
    phone: "057 9357415", email: "RoadsAdmin@offalycoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wLs6lSE4TGU%2fo1oaXk5o8XQ%3d",
    source_url: "https://www.offaly.ie/fix-your-street/",
    council: offaly, categories: [lighting]
  },
  {
    name: "Offaly County Council - Parking & Traffic",
    description: "Parking permits, parking fines, traffic management, and on-street parking issues in County Offaly",
    phone: "057 9346800", email: "customerservice@offalycoco.ie",
    website: "https://www.offaly.ie/contact/",
    source_url: "https://www.offaly.ie/contact/",
    council: offaly, categories: [parking]
  }
]

westmeath_agencies_data = [
  {
    name: "Westmeath County Council - Roads & Drainage",
    description: "Potholes, roads, pavements, cycle paths, public rights of way, flooding incidents, and drainage issues in County Westmeath",
    phone: "044 933 2000", email: "customerservice@westmeathcoco.ie",
    website: "https://www.westmeathcoco.ie/en/ourservices/transportationandactivetravel/reportroadissues/",
    source_url: "https://www.westmeathcoco.ie/en/ourservices/transportationandactivetravel/reportroadissues/",
    council: westmeath, categories: [drainage, potholes]
  },
  {
    name: "Westmeath County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental pollution complaints in County Westmeath",
    phone: "1800 819 000", email: "environment@westmeathcoco.ie",
    website: "https://www.westmeathcoco.ie/en/ourservices/environment/pollutioninvestigationcontrol/litter/",
    source_url: "https://www.westmeathcoco.ie/en/media/PollutionReport_It.pdf",
    council: westmeath, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Westmeath Public Lighting",
    description: "Public lighting contractor for Westmeath County Council; report faulty street lights directly",
    phone: "1890 328587", email: "info@electricskyline.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wPP4ND4js4d56BvcyGF0CURzByxC0QpgpfMI3jEHk6Rc",
    source_url: "https://www.westmeathcoco.ie/en/ourservices/transportationandactivetravel/publiclighting/",
    council: westmeath, categories: [lighting]
  },
  {
    name: "Westmeath County Council - Parking & Traffic",
    description: "Parking permits, pay parking, parking fines, traffic signals, and traffic management issues in County Westmeath",
    phone: "044 933 2000", email: "customerservice@westmeathcoco.ie",
    website: "https://www.westmeathcoco.ie/en/ourservices/transportationandactivetravel/parkingandcarparks/",
    source_url: "https://www.westmeathcoco.ie/en/ourservices/transportationandactivetravel/parkingandcarparks/applyforapermit/",
    council: westmeath, categories: [parking]
  }
]

roscommon_agencies_data = [
  {
    name: "Roscommon County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, signage, and traffic issues in County Roscommon",
    phone: "09066 37152", email: "roads@roscommoncoco.ie",
    website: "https://www.roscommoncoco.ie/en/Services/Roads/Contact-Us/",
    source_url: "https://www.roscommoncoco.ie/en/Services/Roads/Contact-Us/",
    council: roscommon, categories: [drainage, potholes]
  },
  {
    name: "Roscommon County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Roscommon",
    phone: "090 6637100", email: "environment@roscommoncoco.ie",
    website: "https://roscommon-self.achieveservice.com/",
    source_url: "https://www.roscommoncoco.ie/en/services/environment/litter/",
    council: roscommon, categories: [graffiti, litter]
  },
  {
    name: "Roscommon County Council - Public Lighting",
    description: "Faulty public lighting in County Roscommon; report via the DeadSure map or council Report It service",
    phone: "090 6637100", email: "customerservices@roscommoncoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wLGE7zLiKX4XaQOhq%2b0cBHcu33zwtfCY7bkwjt%2bhhUXk",
    source_url: "https://www.deadsureapp.com/",
    council: roscommon, categories: [lighting]
  },
  {
    name: "Roscommon County Council - Parking & Traffic",
    description: "Parking, traffic signs, traffic management, and road-related requests in County Roscommon",
    phone: "09066 37152", email: "roads@roscommoncoco.ie",
    website: "https://roscommon-self.achieveservice.com/",
    source_url: "https://www.roscommoncoco.ie/en/Services/Roads/Contact-Us/",
    council: roscommon, categories: [parking]
  }
]

monaghan_agencies_data = [
  {
    name: "Monaghan County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, surface water drainage, flooding, and road issues in County Monaghan",
    phone: "047 30597", email: "roads@monaghancoco.ie",
    website: "https://monaghan.ie/report-it/",
    source_url: "https://monaghan.ie/roadtransport/about-us/",
    council: monaghan, categories: [drainage, potholes]
  },
  {
    name: "Monaghan County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Monaghan",
    phone: "042 9661240", email: "litter@monaghancoco.ie",
    website: "https://monaghan.ie/environment/how-to-make-an-environmental-complaint/",
    source_url: "https://monaghan.ie/environment/illegal-dumping/",
    council: monaghan, categories: [graffiti, litter]
  },
  {
    name: "Monaghan County Council - Public Lighting",
    description: "Faulty public lighting in County Monaghan; report directly through DeadSure after selecting County Monaghan",
    phone: "047 30500", email: "info@monaghancoco.ie",
    website: "https://deadsureapp.com",
    source_url: "https://monaghan.ie/logging-faults-in-the-public-lighting/",
    council: monaghan, categories: [lighting]
  },
  {
    name: "Monaghan County Council - Parking & Traffic",
    description: "Parking fines and appeals, traffic incidents, traffic management, and on-street parking issues in County Monaghan",
    phone: "047 30500", email: "parkingfines@monaghancoco.ie",
    website: "https://monaghan.ie/report-it/",
    source_url: "https://monaghan.ie/wp-content/uploads/2025/02/Traffic-Fine-Appeal-Form-MMD.pdf",
    council: monaghan, categories: [parking]
  }
]

cavan_agencies_data = [
  {
    name: "Cavan County Council - Roads & Drainage",
    description: "Potholes, road and pavement defects, road drainage, surface water drains, and flooding issues in County Cavan",
    phone: "049 437 8300", email: "roads@cavancoco.ie",
    website: "https://www.cavancoco.ie/report-it/road-complaints/",
    source_url: "https://www.cavancoco.ie/report-it/road-complaints/",
    council: cavan, categories: [drainage, potholes]
  },
  {
    name: "Cavan County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Cavan",
    phone: "049 437 8600", email: "waste@cavancoco.ie",
    website: "https://www.cavancoco.ie/services/environment-climate-action/litter-management/reporting-littering-illegal-dumping/",
    source_url: "https://www.cavancoco.ie/services/environment-climate-action/contact-us/",
    council: cavan, categories: [graffiti, litter]
  },
  {
    name: "Cavan County Council - Public Lighting",
    description: "Faulty public lighting in County Cavan; report directly through the Cavan DeadSure portal",
    phone: "049 437 8300", email: "info@cavancoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wANb0u%2bWRh55DKYPIscymo0%3d",
    source_url: "https://www.cavancoco.ie/report-it/broken-or-faulty-street-light/",
    council: cavan, categories: [lighting]
  },
  {
    name: "Cavan County Council - Parking & Traffic",
    description: "Parking fines, permits, parking machine faults, traffic management, and road safety issues in County Cavan",
    phone: "049 4378409", email: "parking@cavancoco.ie",
    website: "https://www.cavancoco.ie/services/parking/",
    source_url: "https://www.cavancoco.ie/services/parking/parking-control/",
    council: cavan, categories: [parking]
  }
]

sligo_agencies_data = [
  {
    name: "Sligo County Council - Roads & Drainage",
    description: "Potholes, road defects, footpaths, road drainage, surface water drainage, and flooding issues in County Sligo",
    phone: "071 911 1488", email: "roadsgeneral@sligococo.ie",
    website: "https://www.sligococo.ie/Services/RoadsandParking/Roads/ContactRoads/",
    source_url: "https://www.sligococo.ie/Services/RoadsandParking/Roads/ContactRoads/",
    council: sligo, categories: [drainage, potholes]
  },
  {
    name: "Sligo County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Sligo",
    phone: "071 9111 457", email: "enviro@sligococo.ie",
    website: "https://www.sligococo.ie/Environment/ContactEnvironment/",
    source_url: "https://www.sligococo.ie/Environment/ContactEnvironment/",
    council: sligo, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Sligo Public Lighting",
    description: "Public lighting contractor for Sligo County Council; report faulty street lights directly",
    phone: "094 936 0954", email: "info@electricskyline.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wBW2AytPH635WbE512C8luM%3d",
    source_url: "https://www.sligococo.ie/Services/RoadsandParking/Roads/ReportaFaultyStreetLight/",
    council: sligo, categories: [lighting]
  },
  {
    name: "Sligo County Council - Parking & Traffic",
    description: "Parking permits, parking fines, illegal parking reports, traffic management, and traffic administration in County Sligo",
    phone: "071 911 1132", email: "traffic@sligococo.ie",
    website: "https://www.sligococo.ie/parking/",
    source_url: "https://www.sligococo.ie/parking/",
    council: sligo, categories: [parking]
  }
]

longford_agencies_data = [
  {
    name: "Longford County Council - Roads & Drainage",
    description: "Potholes, roads, footpaths, laneways, surface water drainage, road gullies, and flooding on public roads in County Longford",
    phone: "043 334 3341", email: "roads@longfordcoco.ie",
    website: "https://www.longfordcoco.ie/services/roads/contact-us/contact-us.html",
    source_url: "https://www.longfordcoco.ie/services/roads/contact-us/contact-us.html",
    council: longford, categories: [drainage, potholes]
  },
  {
    name: "Longford County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in County Longford",
    phone: "043 334 3462", email: "environment@longfordcoco.ie",
    website: "https://www.longfordcoco.ie/services/environment/environmental-complaints/",
    source_url: "https://www.longfordcoco.ie/services/environment/contact-us/contact-us.html",
    council: longford, categories: [graffiti, litter]
  },
  {
    name: "Longford County Council - Public Lighting",
    description: "Faulty public lighting in County Longford; report directly through the DeadSure portal or public lighting email",
    phone: "043 334 3341", email: "publiclighting@longfordcoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wFQk8D%2bUlspSsUx%2bAiKTimHeRiWQGgk3BKeGHxIoV3Z9",
    source_url: "https://www.longfordcoco.ie/services/roads/report-a-public-lighting-fault/",
    council: longford, categories: [lighting]
  },
  {
    name: "Longford County Council - Parking & Traffic",
    description: "Illegal parking reports, parking fines, traffic management, and road traffic issues in County Longford",
    phone: "043 333 1563", email: "parking@longfordcoco.ie",
    website: "https://www.longfordcoco.ie/services/roads/parking/",
    source_url: "https://www.longfordcoco.ie/services/roads/parking/",
    council: longford, categories: [parking]
  }
]

carlow_agencies_data = [
  {
    name: "Carlow County Council - Roads & Drainage",
    description: "Potholes, damaged roads and footpaths, broken kerbs, drains, gullies, surface water, and flooding issues in County Carlow",
    phone: "059 9170378", email: "roadsoffice@carlowcoco.ie",
    website: "https://carlow.ie/roads-and-transport/road-maintenance/damaged-road-and-footpath-reporting",
    source_url: "https://carlow.ie/roads-and-transport/road-maintenance/drain-and-gully-maintenance",
    council: carlow, categories: [drainage, potholes]
  },
  {
    name: "Carlow County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, environmental complaints, and street cleaning issues in County Carlow; graffiti removal requests may be routed to the Municipal District Office",
    phone: "059 9136231", email: "environment@carlowcoco.ie",
    website: "https://carlow.ie/environment/litter-control/litter-regulations-enforcement",
    source_url: "https://carlow.ie/environment/litter-control/graffiti-removal",
    council: carlow, categories: [graffiti, litter]
  },
  {
    name: "Carlow County Council - Public Lighting",
    description: "Faulty public lighting in County Carlow; report directly through the Carlow DeadSure portal",
    phone: "059 9170300", email: "roadsoffice@carlowcoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wFB6Mkmf3aIQ4flncIT4JmU%3d",
    source_url: "https://carlow.ie/roads-and-transport/road-networks/public-lighting-fault-reporting",
    council: carlow, categories: [lighting]
  },
  {
    name: "Carlow County Council - Parking & Traffic",
    description: "Parking fines and appeals, traffic signals, traffic management, and parking issues in County Carlow",
    phone: "059 9170300", email: "parkingfines@carlowcoco.ie",
    website: "https://carlow.ie/roads-and-transport/traffic-and-parking/parking-fine-appeal",
    source_url: "https://carlow.ie/roads-and-transport/traffic-and-parking/traffic-signal-fault-reporting",
    council: carlow, categories: [parking]
  }
]

south_dublin_agencies_data = [
  {
    name: "South Dublin County Council - Roads & Drainage",
    description: "Potholes, road and footpath defects, blocked drains, surface water drainage, and flooding on public roads in South Dublin",
    phone: "+353 1 414 9000", email: "info@sdublincoco.ie",
    website: "https://customercare.southdublin.ie/",
    source_url: "https://www.sdcc.ie/en/services/transport/road-maintenance/",
    council: south_dublin, categories: [drainage, potholes]
  },
  {
    name: "South Dublin County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, street cleaning, and environmental complaints in South Dublin",
    phone: "+353 1 414 9000", email: "info@sdublincoco.ie",
    website: "https://customercare.southdublin.ie/",
    source_url: "https://www.sdcc.ie/en/services/environment/recycling-and-waste/litter-management/",
    council: south_dublin, categories: [graffiti, litter]
  },
  {
    name: "South Dublin County Council - Public Lighting",
    description: "Faulty or damaged public lights in South Dublin; have the pole number ready when reporting",
    phone: "+353 1 414 9294", email: "info@sdublincoco.ie",
    website: "https://www.sdcc.ie/en/services/transport/public-lighting/",
    source_url: "https://www.sdcc.ie/en/services/transport/public-lighting/",
    council: south_dublin, categories: [lighting]
  },
  {
    name: "South Dublin County Council - Parking & Traffic",
    description: "Pay and display parking, parking permits and fines, and parking enforcement in South Dublin",
    phone: "+353 1 542 5678", email: "info@sdps.ie",
    website: "https://www.sdcc.ie/en/services/transport/parking/",
    source_url: "https://www.sdcc.ie/en/services/transport/parking/",
    council: south_dublin, categories: [parking]
  }
]

fingal_agencies_data = [
  {
    name: "Fingal County Council - Roads & Drainage",
    description: "Potholes, road and footpath defects, blocked drains, surface water, and flooding in Fingal; include a location when reporting",
    phone: "+353 1 890 5000", email: "info@fingal.ie",
    website: "https://www.fingal.ie/operations-faqs",
    source_url: "https://www.fingal.ie/operations-faqs",
    council: fingal, categories: [drainage, potholes]
  },
  {
    name: "Fingal County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and environmental complaints in Fingal",
    phone: "+353 1 890 5000", email: "environment@fingal.ie",
    website: "https://www.fingal.ie/how-submit-environmental-complaint",
    source_url: "https://www.fingal.ie/reporting-litter-offence",
    council: fingal, categories: [graffiti, litter]
  },
  {
    name: "Fingal County Council - Public Lighting",
    description: "Faulty or damaged street lights in Fingal; include the pole number when reporting",
    phone: "+353 1 890 5000", email: "publiclighting@fingal.ie",
    website: "https://www.fingal.ie/council/service/public-lighting-maintenance",
    source_url: "https://www.fingal.ie/council/service/public-lighting-maintenance",
    council: fingal, categories: [lighting]
  },
  {
    name: "Fingal County Council - Parking & Traffic",
    description: "Parking permits, fines, pay and display machines, and parking enforcement in Fingal",
    phone: "+353 1 542 5666", email: "info@fingalparkingservices.ie",
    website: "https://fingalparkingservices.ie/contact/",
    source_url: "https://www.fingal.ie/council/service/parking-fine-payment",
    council: fingal, categories: [parking]
  }
]

agencies_data = dcc_agencies_data + donegal_agencies_data + leitrim_agencies_data + kilkenny_agencies_data + clare_agencies_data + meath_agencies_data + tipperary_agencies_data + mayo_agencies_data + louth_agencies_data + offaly_agencies_data + westmeath_agencies_data + roscommon_agencies_data + monaghan_agencies_data + cavan_agencies_data + sligo_agencies_data + longford_agencies_data + carlow_agencies_data + south_dublin_agencies_data + fingal_agencies_data + [
  # ── Cork City ─────────────────────────────────────────────────────────────
  {
    name: "Cork City Council - Roads",
    description: "Road maintenance, pothole repairs, and road damage reports in Cork City",
    phone: "+353 21 4924000", email: "servicecentre@corkcity.ie",
    website: "https://www.corkcity.ie/en/council-services/services/roads-and-traffic-management/report-a-road-defect/report-a-road-defect",
    council: cork_city, categories: [potholes]
  },
  {
    name: "Cork City Council - Drainage",
    description: "Blocked gullies, surface water drainage, and road drainage issues in Cork City",
    phone: "+353 21 4924000", email: "servicecentre@corkcity.ie",
    website: "https://www.corkcity.ie/en/council-services/services/roads-and-traffic-management/report-a-road-defect/report-a-road-defect",
    council: cork_city, categories: [drainage]
  },
  {
    name: "Cork City Council - Litter & Street Cleaning",
    description: "Litter, illegal dumping, and street cleaning in Cork City",
    phone: "1800 283034", email: "servicecentre@corkcity.ie",
    website: "https://www.corkcity.ie/en/council-services/services/environment/litter-street-cleaning/illegal-dumping",
    council: cork_city, categories: [litter]
  },
  {
    name: "Cork City Council - Graffiti & Vandalism",
    description: "Graffiti removal and vandalism reports in Cork City",
    phone: "+353 21 4924000", email: "servicecentre@corkcity.ie",
    website: "https://corkcity.submit.com/show/382",
    council: cork_city, categories: [graffiti]
  },
  {
    name: "Electric Skyline - Cork City Public Lighting",
    description: "Public lighting contractor for Cork City Council; report faulty or damaged street lights directly",
    phone: "+353 21 2066 400", email: "ITS@corkcity.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wMrh+ekHvD+Q3rwEdFNrxbVxsgGdPjhKrPqh/EX6YQbK",
    council: cork_city, categories: [lighting]
  },
  {
    name: "Cork City Council - Parking & Traffic",
    description: "Parking enforcement, traffic management, and parking queries in Cork City",
    phone: "+353 21 4924000", email: "servicecentre@corkcity.ie",
    website: "https://www.corkcity.ie/en/council-services/services/parking-services/contacts-and-faqs",
    council: cork_city, categories: [parking]
  },

  # ── Cork County ────────────────────────────────────────────────────────────
  {
    name: "Cork County Council - Roads",
    description: "Road maintenance, pothole repairs, footpath defects, and road damage reports across County Cork",
    phone: "+353 21 427 6891", email: "roads@corkcoco.ie",
    website: "https://www.yourcouncil.ie/en/AchieveForms/?form_uri=sandbox-publish://AF-Process-25bcded0-b72d-45fd-9ebd-afe5278ef866/AF-Stage-106f4509-2d29-42f8-8c3a-feebc03cf2a1/definition.json&redirectlink=%2F&cancelRedirectLink=%2F&category=AF-Category-f856b0a0-c98c-438e-905f-2f5b0fb8f0d9&noLoginPrompt=1",
    council: cork_county, categories: [potholes]
  },
  {
    name: "Cork County Council - Flooding & Drainage",
    description: "Surface water drainage, road gullies, and flood reports in County Cork",
    phone: "+353 21 427 6891", email: "roads@corkcoco.ie",
    website: "https://www.corkcoco.ie/en/resident/water-services-coastal-and-flood-projects/public-flood-guidance",
    council: cork_county, categories: [drainage]
  },
  {
    name: "Cork County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti removal, and street cleaning in County Cork",
    phone: "+353 21 428 5518", email: "antilitterunit@corkcoco.ie",
    website: "https://www.corkcoco.ie/en/resident/environment/report-pollution",
    council: cork_county, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Cork County Public Lighting",
    description: "Public lighting contractor for Cork County Council; report faulty or damaged street lights directly",
    phone: "1800 150 150", email: "info@electricskyline.ie",
    website: "https://electricskyline.ie/report-a-fault-public-lighting",
    council: cork_county, categories: [lighting]
  },
  {
    name: "Cork County Council - Parking",
    description: "Parking fines, parking enforcement, and parking queries across Cork County Council towns",
    phone: "+353 21 428 5279", email: "parkingfines@corkcoco.ie",
    website: "https://www.corkcoco.ie/en/resident/municipal-districts/general-parking-queries",
    council: cork_county, categories: [parking]
  },

  # ── Galway City ───────────────────────────────────────────────────────────
  {
    name: "Galway City Council - Environment & Street Cleaning",
    description: "Street cleaning, litter removal, and graffiti removal in Galway City",
    phone: "+353 91 536 400", email: "environment@galwaycity.ie",
    website: "https://www.galwaycity.ie/services/environment/environment-services/litter-and-illegal-dumping",
    council: galway_city, categories: [graffiti, litter]
  },

  {
    name: "Galway City Council - Roads",
    description: "Potholes, damaged road surfaces, and footpath defects in Galway City",
    phone: "+353 91 536 400", email: "roads@galwaycity.ie",
    website: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/road-maintenance",
    source_url: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/road-maintenance",
    council: galway_city, categories: [potholes]
  },

  {
    name: "Galway City Council - Drainage",
    description: "Blocked gullies, flooding on roads, driveways or paths, and surface water drainage in Galway City; sewerage issues go to Irish Water",
    phone: "+353 91 536 400", email: "roads@galwaycity.ie",
    website: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/road-maintenance",
    source_url: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/road-maintenance",
    council: galway_city, categories: [drainage]
  },

  {
    name: "Galway City Council - Parking & Traffic",
    description: "Parking payments, fines and appeals, traffic signs, markings, ramps, and traffic management in Galway City",
    phone: "+353 91 536 400", email: "Customerservice@GalwayCity.ie",
    website: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/parking-in-galway-city",
    source_url: "https://www.galwaycity.ie/services/roads-and-transport/roads-and-transport-services/parking-fines",
    council: galway_city, categories: [parking]
  },

  {
    name: "Electric Skyline - Galway City Public Lighting",
    description: "Faulty or damaged street lights in Galway City; include the pole number and text faults to 087 1955076",
    phone: "1890 328587", email: "faults@electricskyline.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wHzCq0D2%2fy6jP2O2WonLxUw%2fqwIXx%2bggWCx9td4c3rOB",
    source_url: "https://www.galwaycity.ie/homepage/report-it",
    council: galway_city, categories: [lighting]
  },

  # ── Galway County ─────────────────────────────────────────────────────────
  {
    name: "Galway County Council - Roads",
    description: "Potholes, road defects, footpath and kerb damage on the public road network in County Galway",
    phone: "+353 91 509 309", email: "roads@galwaycoco.ie",
    website: "https://www.galway.ie/en/physical-infrastructure/report-it",
    council: galway_county, categories: [potholes]
  },
  {
    name: "Galway County Council - Drainage",
    description: "Road drainage, blocked gullies, surface water, and flooding issues handled by the Roads & Transportation Unit in County Galway",
    phone: "+353 91 509 309", email: "roads@galwaycoco.ie",
    website: "https://www.galway.ie/en/physical-infrastructure/area-contact-details/area-office-contact-details",
    council: galway_county, categories: [drainage]
  },
  {
    name: "Galway County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, fly-tipping, graffiti, and street cleaning complaints in County Galway",
    phone: "+353 91 509 510", email: "environment@galwaycoco.ie",
    website: "https://www.galway.ie/en/environment/litter-control",
    council: galway_county, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Galway County Public Lighting",
    description: "Faulty or damaged public street lights in County Galway; report directly to Electric Skyline with the pole number and location",
    phone: "+353 94 9360954", email: "info@electricskyline.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wDvYnMWxi315yrClC7Ji9iY%3d",
    council: galway_county, categories: [lighting]
  },
  {
    name: "Galway County Council - Parking & Traffic",
    description: "Parking fines and appeals, traffic management, and parking queries in County Galway",
    phone: "+353 91 509 309", email: "roads@galwaycoco.ie",
    website: "https://www.galway.ie/en/physical-infrastructure/traffic-management-parking",
    council: galway_county, categories: [parking]
  },

  # ── Limerick ──────────────────────────────────────────────────────────────
  {
    name: "Limerick City & County Council - Roads",
    description: "Road maintenance, pothole repairs, and road damage reports across Limerick city and county",
    phone: "+353 61 556 000", email: "customerservices@limerick.ie",
    website: "https://www.limerick.ie/council/services/roads-and-travel/road-maintenance/public-roads-maintenance",
    council: limerick, categories: [potholes]
  },
  {
    name: "Limerick City & County Council - Water Services & Drainage",
    description: "Surface water drainage, flooding, and water services issues in Limerick",
    phone: "+353 61 556 000", email: "customerservices@limerick.ie",
    website: "https://www.limerick.ie/council/services/water-and-drainage/flooding-and-drainage/flooding-response",
    council: limerick, categories: [drainage]
  },
  {
    name: "Limerick City & County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti removal, and street cleaning in Limerick",
    phone: "1800 201151", email: "customerservices@limerick.ie",
    website: "https://www.limerick.ie/council/services/environment/litter/litter-and-waste",
    council: limerick, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Limerick Public Lighting",
    description: "Public lighting contractor for Limerick City & County Council; report faulty or damaged street lights directly",
    phone: "1800 150 150", email: "info@electricskyline.ie",
    website: "https://electricskyline.ie/report-a-fault-public-lighting",
    council: limerick, categories: [lighting]
  },
  {
    name: "Limerick City & County Council - Traffic & Parking",
    description: "Parking enforcement, traffic management, and parking issues in Limerick city and county",
    phone: "+353 61 557130", email: "traffic@limerick.ie",
    website: "https://www.limerick.ie/council/services/roads-and-travel/traffic-and-parking",
    council: limerick, categories: [parking]
  },

  # ── Waterford ─────────────────────────────────────────────────────────────
  {
    name: "Waterford City & County Council - Roads",
    description: "Potholes, road defects, footpath and kerb damage on the public road network in Waterford",
    phone: "0818 10 20 20", email: "contact@waterfordcouncil.ie",
    website: "https://waterfordcouncil.ie/services/roads-transport/road-maintenance/",
    council: waterford, categories: [potholes]
  },
  {
    name: "Waterford City & County Council - Drainage",
    description: "Surface water, drainage, flooding, and road gully issues handled by the Roads Department in Waterford",
    phone: "0818 10 20 20", email: "contact@waterfordcouncil.ie",
    website: "https://waterfordcouncil.ie/services/water-services",
    council: waterford, categories: [drainage]
  },
  {
    name: "Waterford City & County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and environmental complaints in Waterford",
    phone: "0818 10 20 20", email: "contact@waterfordcouncil.ie",
    website: "https://waterfordcouncil.ie/services/environment/litter-dumping/",
    council: waterford, categories: [graffiti, litter]
  },
  {
    name: "Waterford City & County Council - Public Lighting",
    description: "Faulty or damaged public street lights in Waterford",
    phone: "0818 10 20 20", email: "contact@waterfordcouncil.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wCVdDsPZJyMshaUH6w8R%2bDZvCMlEYEtthJE%2fbMAJyb2z",
    council: waterford, categories: [lighting]
  },
  {
    name: "Waterford City & County Council - Parking & Traffic",
    description: "Parking, traffic management, and parking fine queries in Waterford",
    phone: "0818 10 20 20", email: "contact@waterfordcouncil.ie",
    website: "https://waterfordcouncil.ie/services/roads-transport/parking",
    council: waterford, categories: [parking]
  },

  {
    name: "Dún Laoghaire-Rathdown County Council - Roads",
    description: "Road and footpath defects, potholes, and road maintenance reports in Dún Laoghaire-Rathdown",
    phone: "+353 1 205 4700", email: "roadmaintenance@dlrcoco.ie",
    website: "https://www.dlrcoco.ie/travel-transport/roads/road-maintenance",
    council: dlr, categories: [potholes]
  },
  {
    name: "Dún Laoghaire-Rathdown County Council - Drainage",
    description: "Blocked road gullies, roadside flooding, and surface water drainage issues in Dún Laoghaire-Rathdown",
    phone: "+353 1 205 4700", email: "info@dlrcoco.ie",
    website: "https://www.dlrcoco.ie/water-drainage/road-gullies",
    council: dlr, categories: [drainage]
  },
  {
    name: "Dún Laoghaire-Rathdown County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and street cleaning reports in Dún Laoghaire-Rathdown",
    phone: "1800 403 503", email: "info@dlrcoco.ie",
    website: "https://www.dlrcoco.ie/report-it-form",
    council: dlr, categories: [graffiti, litter]
  },
  {
    name: "Dún Laoghaire-Rathdown County Council - Public Lighting",
    description: "Faulty or damaged public street lights in Dún Laoghaire-Rathdown",
    phone: "+353 1 205 4809", email: "lighting@dlrcoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wLMaF20BOyg0GP9%2bcWhrSMg%3d",
    council: dlr, categories: [lighting]
  },
  {
    name: "Dún Laoghaire-Rathdown County Council - Parking & Traffic",
    description: "Parking, traffic lights, road markings, and traffic management issues in Dún Laoghaire-Rathdown",
    phone: "+353 1 205 4700", email: "traffic@dlrcoco.ie",
    website: "https://www.dlrcoco.ie/report-it-form",
    council: dlr, categories: [parking]
  },
  {
    name: "Wicklow County Council - Roads & Drainage",
    description: "Road defects, potholes, blocked drains, and surface water drainage issues in County Wicklow",
    phone: "+353 404 20100", email: "CustomerService@wicklowcoco.ie",
    website: "https://www.wicklow.ie/Living/Your-Council/Customer-Care/Make-an-Enquiry-or-Complaint/",
    council: wicklow, categories: [drainage, potholes]
  },
  {
    name: "Wicklow County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and environmental complaints in County Wicklow",
    phone: "1800 365 123", email: "envcomplaints@wicklowcoco.ie",
    website: "https://www.wicklow.ie/Living/Your-Council/Customer-Care/Make-an-Enquiry-or-Complaint/",
    council: wicklow, categories: [graffiti, litter]
  },
  {
    name: "Wicklow County Council - Public Lighting",
    description: "Faulty or damaged public street lights in County Wicklow",
    phone: "+353 404 20100", email: "publiclighting@wicklowcoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wONvkZ2mvDI7TLmyZdM8BXU%3D",
    council: wicklow, categories: [lighting]
  },
  {
    name: "Wicklow County Council - Parking",
    description: "Parking permits, fine appeals, and parking queries in County Wicklow",
    phone: "+353 1 274 4900", email: "BrayMD@wicklowcoco.ie",
    website: "https://www.wicklow.ie/Living/Your-Council/Municipal-Districts/Bray/Contact-Us",
    council: wicklow, categories: [parking]
  },
  {
    name: "Kildare County Council - Roads",
    description: "Road defects, potholes, and road maintenance reports in County Kildare",
    phone: "+353 45 980421", email: "transportadmin@kildarecoco.ie",
    website: "https://kildarecoco.ie/AllServices/Transport/RoadNetwork",
    council: kildare, categories: [potholes]
  },
  {
    name: "Kildare County Council - Drainage",
    description: "Flood risk, river drainage, and surface water drainage issues in County Kildare",
    phone: "+353 45 980588", email: "environ@kildarecoco.ie",
    website: "https://kildarecoco.ie/AllServices/Environment/Water/FloodRiskManagementRiverDrainage",
    council: kildare, categories: [drainage]
  },
  {
    name: "Kildare County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, and street cleaning reports in County Kildare",
    phone: "+353 45 980588", email: "environ@kildarecoco.ie",
    website: "https://kildarecoco.ie/AllServices/Environment/Illegaldumpinglitterandgraffiti",
    council: kildare, categories: [graffiti, litter]
  },
  {
    name: "Kildare County Council - Public Lighting",
    description: "Faulty or damaged public street lights in County Kildare",
    phone: "+353 45 980421", email: "customerservice@kildarecoco.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wI0BsCXCU0XsR5WMbUv%2fltk%3d",
    council: kildare, categories: [lighting]
  },
  {
    name: "Kildare County Council - Parking & Traffic",
    description: "Parking queries, traffic lights, and traffic management issues in County Kildare",
    phone: "+353 45 980421", email: "transportadmin@kildarecoco.ie",
    website: "https://kildarecoco.ie/YourCouncil/CustomerService/ContactUs",
    council: kildare, categories: [parking]
  },
  {
    name: "Wexford County Council - Roads & Drainage",
    description: "Potholes, road surface defects, flooding, and road drainage issues in County Wexford",
    phone: "+353 53 9196000", email: "customerservice@wexfordcoco.ie",
    website: "https://www.wexfordcoco.ie/roads-travel-and-parking/road-issues-and-complaints/report-a-road-fault",
    council: wexford, categories: [drainage, potholes]
  },
  {
    name: "Wexford County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, fly-tipping, graffiti, and environmental complaints in County Wexford",
    phone: "+353 53 9196000", email: "customerservice@wexfordcoco.ie",
    website: "https://www.wexfordcoco.ie/waste-and-recycling/report-illegal-dumping",
    council: wexford, categories: [graffiti, litter]
  },
  {
    name: "Wexford County Council - Public Lighting",
    description: "Faulty or damaged public street lights in County Wexford",
    phone: "+353 53 9196000", email: "customerservice@wexfordcoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wBftX%2fzsdN6V5ZftCHiQFXM%3d",
    council: wexford, categories: [lighting]
  },
  {
    name: "Wexford County Council - Parking & Traffic",
    description: "Parking queries, parking fines, and traffic management issues in County Wexford",
    phone: "+353 53 9196000", email: "roadsadmin@wexfordcoco.ie",
    website: "https://www.wexfordcoco.ie/contact-us",
    council: wexford, categories: [parking]
  },
  {
    name: "Laois County Council - Roads",
    description: "Potholes, damaged roads, footpaths, and kerbs in County Laois",
    phone: "+353 57 866 4000", email: "roadsadmin@laoiscoco.ie",
    website: "https://laois.ie/roads-and-transport/road-maintenance/damaged-road-and-footpath-reporting",
    council: laois, categories: [potholes]
  },
  {
    name: "Laois County Council - Drainage",
    description: "Blocked road drains, gullies, and surface water drainage issues in County Laois",
    phone: "+353 57 866 4000", email: "roadsadmin@laoiscoco.ie",
    website: "https://laois.ie/roads-and-transport/road-maintenance/drain-and-gully-maintenance",
    council: laois, categories: [drainage]
  },
  {
    name: "Laois County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, graffiti, waste pollution, and street cleaning in County Laois",
    phone: "1800 32 32 30", email: "environmentadmin@laoiscoco.ie",
    website: "https://laois.ie/environment/waste-management/waste-pollution-complaint-reporting",
    council: laois, categories: [graffiti, litter]
  },
  {
    name: "Laois County Council - Public Lighting",
    description: "Faulty or damaged public street lights in County Laois",
    phone: "+353 57 866 4000", email: "roadsadmin@laoiscoco.ie",
    website: "https://deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wMMBvjMXTvDbUp4razgyROg%3d",
    council: laois, categories: [lighting]
  },
  {
    name: "Laois County Council - Parking & Traffic",
    description: "Parking fines, traffic signal faults, and traffic management issues in County Laois",
    phone: "+353 57 866 4000", email: "roadsadmin@laoiscoco.ie",
    website: "https://laois.ie/roads-and-transport/traffic-and-parking/traffic-signal-fault-reporting",
    council: laois, categories: [parking]
  },
  {
    name: "Kerry County Council - Roads & Drainage",
    description: "Potholes, road surface defects, footpaths, road drainage, and gully issues in County Kerry",
    phone: "+353 66 7183588", email: "roads@kerrycoco.ie",
    website: "https://www.kerrycoco.ie/roads-contact-us/",
    council: kerry, categories: [drainage, potholes]
  },
  {
    name: "Kerry County Council - Environment & Street Cleaning",
    description: "Litter, illegal dumping, fly-tipping, graffiti, and environmental complaints in County Kerry",
    phone: "1800 326 228", email: "environ@kerrycoco.ie",
    website: "https://www.kerrycoco.ie/environment/waste-recycling-litter/litter/",
    council: kerry, categories: [graffiti, litter]
  },
  {
    name: "Electric Skyline - Kerry County Public Lighting",
    description: "Public lighting contractor for Kerry County Council; report faulty or damaged street lights directly",
    phone: "1800 150 150", email: "info@electricskyline.ie",
    website: "https://www.deadsureapp.com/Inventory.aspx?map=ccNEs7ZILs7jc6aWi491wKJBAwqw5BnTAeVIUU1tGAg%3d",
    council: kerry, categories: [lighting]
  },
  {
    name: "Kerry County Council - Parking & Traffic",
    description: "Parking queries, traffic management, road signs, and traffic issues in County Kerry",
    phone: "+353 66 7183588", email: "roads@kerrycoco.ie",
    website: "https://www.kerrycoco.ie/report-it/",
    council: kerry, categories: [parking]
  },

  # ── National agencies ─────────────────────────────────────────────────────
  {
    name: "ESB Networks",
    description: "Responsible for electricity distribution, fault repair, and planned outages across Ireland. Available 24/7 for emergencies.",
    phone: "1800 372 999",
    website: "https://www.esbnetworks.ie/services/power-outages/report-a-fault",
    twitter_url: "https://x.com/ESBNetworks",
    national: true, categories: [electricity]
  },
  {
    name: "Uisce Éireann (Irish Water)",
    description: "National water and wastewater service provider for Ireland. Report leaks, low pressure, water quality issues, and burst mains.",
    phone: "1800 278 278",
    website: "https://www.water.ie/contact/leak-on-public-property",
    twitter_url: "https://x.com/IrishWater",
    bluesky_url: "https://bsky.app/profile/uisce-eireann.bsky.social",
    national: true, categories: [water_supply, drainage]
  },
  {
    name: "Gas Networks Ireland",
    description: "Gas network emergency line for smells of gas, suspected leaks, and damaged gas infrastructure. Call from a safe location.",
    phone: "1800 20 50 50",
    website: "https://www.gasnetworks.ie/gas-safety/emergency-numbers",
    twitter_url: "https://x.com/GasNetIrl",
    national: true, categories: [gas]
  },
  {
    name: "Transport Infrastructure Ireland",
    description: "Motorway Traffic Control Centre for incidents, hazards, and faults on motorways, the M50, and national roads.",
    phone: "0818 715 100", email: "info@mtcc.ie",
    website: "https://www.tii.ie/contact/",
    twitter_url: "https://x.com/TIITraffic",
    national: true, categories: [national_roads]
  },
  {
    name: "Iarnród Éireann (Irish Rail)",
    description: "National rail operator for station, lift, escalator, level-crossing, and rail infrastructure faults.",
    phone: "0818 294 015",
    website: "https://www.transportforireland.ie/support/send-a-message/",
    twitter_url: "https://x.com/IrishRail",
    bluesky_url: "https://bsky.app/profile/irishrail.bsky.social",
    national: true, categories: [rail]
  },
  {
    name: "Office of Public Works - Flood Risk Management",
    description: "Flood information and event reporting for flood defences, arterial drainage, and major flood-risk infrastructure.",
    phone: "+353 46 942 2000", email: "floodinfo@opw.ie",
    website: "https://www.floodinfo.ie/contact/",
    twitter_url: "https://x.com/opwireland",
    bluesky_url: "https://bsky.app/profile/opwireland.bsky.social",
    national: true, categories: [flood_defences]
  },
  {
    name: "Environmental Protection Agency (EPA)",
    description: "National environmental regulator for serious pollution complaints and breaches at licensed or permitted sites.",
    phone: "053 916 0600", email: "info@epa.ie",
    website: "https://lema.epa.ie/complaints",
    twitter_url: "https://x.com/EPAIreland",
    bluesky_url: "https://bsky.app/profile/epaireland.bsky.social",
    national: true, categories: [pollution]
  },
]

agencies_data.each do |data|
  category_ids = data[:categories]
  attributes = data.except(:categories, :name)
  agency = Agency.find_or_create_by!(name: data[:name]) do |record|
    record.assign_attributes(attributes)
    record.source_url ||= record.website
    record.last_verified_at ||= Time.current
  end
  if agency.bluesky_url.blank? && data[:bluesky_url].present?
    agency.update!(bluesky_url: data[:bluesky_url])
  end
  category_ids.each do |category_id|
    AgencyCategoryMapping.find_or_create_by!(agency: agency, problem_category_id: category_id)
  end
end

(dcc_agencies_data + donegal_agencies_data + leitrim_agencies_data + kilkenny_agencies_data + clare_agencies_data + meath_agencies_data + tipperary_agencies_data + mayo_agencies_data + louth_agencies_data + offaly_agencies_data + westmeath_agencies_data + roscommon_agencies_data + monaghan_agencies_data + cavan_agencies_data + sligo_agencies_data + longford_agencies_data + carlow_agencies_data + south_dublin_agencies_data + fingal_agencies_data).each do |data|
  agency = Agency.find_by!(name: data[:name])
  agency.assign_attributes(data.except(:categories))
  if agency.changed?
    agency.last_verified_at = Time.current
    agency.save!
  end
  agency.agency_category_mappings.where.not(problem_category_id: data[:categories]).destroy_all
end

puts "✓ #{ProblemCategory.count} problem categories ready"
puts "✓ #{Council.count} Irish councils ready"
puts "✓ #{Agency.count} agencies ready"
puts "✓ #{AgencyCategoryMapping.count} category mappings ready"

# ── Seed anonymous lookup data (6 months of plausible historical data) ──────
if Rails.env.production? || Rails.env.test?
  puts "✓ Skipping lookup trends seed in #{Rails.env}"
elsif Lookup.exists?
  puts "✓ Lookup trends already seeded (#{Lookup.count} records) - skipping"
else
  puts "Seeding lookup trends data..."

# Reload category IDs after creation
  cats = ProblemCategory.all.index_by(&:name)
  drainage  = cats["Drainage Issues"]&.id
  potholes  = cats["Pothole & Road Damage"]&.id
  graffiti  = cats["Graffiti & Vandalism"]&.id
  litter    = cats["Litter & Illegal Dumping"]&.id
  lighting  = cats["Street Lighting"]&.id
  parking   = cats["Parking & Traffic"]&.id

# County → [category_id, weight] — higher weight = more likely
# Weights roughly reflect population density and known Irish civic issues
  COUNTY_DISTRIBUTIONS = {
    "Dublin"     => { potholes => 30, lighting => 25, litter => 20, drainage => 15, graffiti => 7, parking => 3 },
    "Cork"       => { potholes => 28, drainage => 22, litter => 18, lighting => 20, graffiti => 8, parking => 4 },
    "Galway"     => { drainage => 30, potholes => 28, litter => 15, lighting => 18, graffiti => 6, parking => 3 },
    "Limerick"   => { potholes => 25, litter => 22, lighting => 20, drainage => 20, graffiti => 8, parking => 5 },
    "Waterford"  => { potholes => 30, drainage => 25, litter => 20, lighting => 18, graffiti => 5, parking => 2 },
    "Kildare"    => { potholes => 32, lighting => 20, drainage => 20, litter => 18, graffiti => 6, parking => 4 },
    "Meath"      => { potholes => 35, drainage => 25, litter => 15, lighting => 15, graffiti => 5, parking => 5 },
    "Wicklow"    => { drainage => 30, potholes => 30, litter => 15, lighting => 15, graffiti => 7, parking => 3 },
    "Wexford"    => { drainage => 30, potholes => 28, litter => 18, lighting => 15, graffiti => 6, parking => 3 },
    "Tipperary"  => { potholes => 35, drainage => 28, litter => 15, lighting => 14, graffiti => 5, parking => 3 },
    "Donegal"    => { drainage => 35, potholes => 30, litter => 15, lighting => 12, graffiti => 5, parking => 3 },
    "Mayo"       => { drainage => 38, potholes => 28, litter => 14, lighting => 12, graffiti => 5, parking => 3 },
    "Kerry"      => { drainage => 32, potholes => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
    "Clare"      => { drainage => 32, potholes => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
    "Louth"      => { potholes => 28, lighting => 22, litter => 20, drainage => 18, graffiti => 8, parking => 4 },
    "Kilkenny"   => { potholes => 30, drainage => 28, litter => 18, lighting => 16, graffiti => 5, parking => 3 },
    "Laois"      => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
    "Offaly"     => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
    "Westmeath"  => { potholes => 30, drainage => 28, litter => 18, lighting => 16, graffiti => 5, parking => 3 },
    "Roscommon"  => { drainage => 35, potholes => 30, litter => 14, lighting => 13, graffiti => 5, parking => 3 },
    "Monaghan"   => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
    "Cavan"      => { drainage => 33, potholes => 30, litter => 16, lighting => 13, graffiti => 5, parking => 3 },
    "Sligo"      => { drainage => 32, potholes => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
    "Leitrim"    => { drainage => 38, potholes => 28, litter => 14, lighting => 12, graffiti => 5, parking => 3 },
    "Longford"   => { potholes => 32, drainage => 30, litter => 16, lighting => 14, graffiti => 5, parking => 3 },
    "Carlow"     => { potholes => 32, drainage => 28, litter => 18, lighting => 14, graffiti => 5, parking => 3 },
  }.freeze

# Volume per county (roughly proportional to population)
  COUNTY_VOLUMES = {
    "Dublin" => 1800, "Cork" => 950, "Galway" => 580, "Limerick" => 480,
    "Waterford" => 320, "Kildare" => 420, "Meath" => 380, "Wicklow" => 310,
    "Wexford" => 280, "Tipperary" => 260, "Donegal" => 250, "Mayo" => 240,
    "Kerry" => 230, "Clare" => 210, "Louth" => 200, "Kilkenny" => 190,
    "Laois" => 160, "Offaly" => 155, "Westmeath" => 170, "Roscommon" => 140,
    "Monaghan" => 130, "Cavan" => 140, "Sligo" => 145, "Leitrim" => 100,
    "Longford" => 110, "Carlow" => 140,
  }.freeze

  lookups_to_insert = []
  six_months_ago = 180.days.ago

  COUNTY_DISTRIBUTIONS.each do |county, weights|
    volume = COUNTY_VOLUMES[county] || 150
    total_weight = weights.values.sum.to_f

    volume.times do
      # Weighted random category selection
      r = rand * total_weight
      cumulative = 0
      chosen_id = weights.keys.last
      weights.each do |cat_id, w|
        cumulative += w
        if r <= cumulative
          chosen_id = cat_id
          break
        end
      end

      next unless chosen_id

      # Random timestamp in last 6 months, more recent = more likely
      days_ago = (rand ** 0.7 * 180).to_i
      timestamp = six_months_ago + (180 - days_ago).days + rand(86400).seconds

      lookups_to_insert << {
        county: county,
        problem_category_id: chosen_id,
        created_at: timestamp,
        updated_at: timestamp
      }
    end
  end

  Lookup.insert_all(lookups_to_insert)

  puts "✓ Seeded #{Lookup.count} anonymous lookup records across #{Lookup.distinct.count(:county)} counties"
end
