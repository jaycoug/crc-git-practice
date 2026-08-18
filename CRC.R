#Clear existing data and graphics
rm(list=ls())
graphics.off()
#Load Hmisc library
library(Hmisc)
#Read Data
data=read.csv('data/CRC.csv')
#Setting Labels

label(data$record_id) = "Record ID"
label(data$createdt) = "Creation Date"
label(data$calculatedage) = "Age at Screening Calculation"
label(data$gender) = "Gender"
label(data$race) = "Race"
label(data$otherrace) = "If Other Race:"
label(data$ethnicity) = "Ethnicity"
label(data$otherethnicity) = "If Other Ethnicity:"
label(data$county) = "County of Residence"
label(data$insurance) = "Uninsured or Underinsured"
label(data$povertylevel) = "Income at or below 300% of the Federal Poverty Level"
label(data$outofpocketexpenses) = "Out of pocket maximum expenses is 5% or more of individuals annual income"
label(data$fit) = "Positive FIT"
label(data$stooldna) = "Positive StoolDNA"
label(data$crc) = "Previous Diagnosis of CRC"
label(data$adenoma) = "Previous Adenoma Removal"
label(data$age60) = "Family History of CRC or Adenoma Less than Age 60"
label(data$fap) = "Family History of FAP"
label(data$lynch) = "Family History of Lynch Syndrome"
label(data$colitis) = "Ulcerative Colitis"
label(data$crohns) = "Crohns Disease"
label(data$weight) = "Unexplained 10% of Weight Loss"
label(data$blood) = "Blood in Stool"
label(data$bowel) = "Recent Change in Bowel Habits"
label(data$averagerisk) = "Average Risk"
label(data$kccspsite) = "Practice Name/KCCSP Funded Site"
label(data$otherpractice) = "If Other Practice Name:"
label(data$provider) = "Colonoscopy Provider Name"
label(data$otherprovidername) = "If Other Provider Name:"
label(data$specialty) = "Provider Specialty"
label(data$otherproviderspecialty) = "If Other Provider Specialty:"
label(data$proceduredate) = "Date of Procedure"
label(data$resultsdate) = "Date Pathology Results from Lab"
label(data$quality) = "Bowel Prep Quality"
label(data$cecum) = "Was Cecum Reached and Entered?"
label(data$biopsy) = "Was a  Biopsy or Polypectomy Performed?"
label(data$numberpolyps) = "Total Number of Polyps/Lesions Biopsied"
label(data$size) = "Size of Largest Polyp"
label(data$complications) = "Complications of Endoscopy"
label(data$complicationsother) = "If Other:"
label(data$diagnosis) = "Final Diagnosis"
label(data$otherdiagnosis) = "If Other Diagnosis:"
label(data$referred) = "Referred for Cancer Treatment"
label(data$wherereferred) = "Where was the patient referred for treatment?"
label(data$weeks) = "Weeks"
label(data$months) = "Months"
label(data$years) = "Years"
label(data$colonoscopytype) = "Type of Colonoscopy"
label(data$othercolonoscopytype) = "If Other Type of Colonoscopy:"
label(data$cologuardfollowip) = "KCCSP Cologuard Follow-up Colonoscopy"
label(data$cologuardprovider) = "Cologuard Company Provider Name"
label(data$colotherprovider) = "If Other Company Provider Name:"
label(data$coloauthprovider) = "Cologuard Authorizing Provider Name"
label(data$otherauthprovider) = "If Other Authorizing Provider Name:"
label(data$cologuarddate) = "Specimen Collected Date"
label(data$specimenreceived) = "Specimen Received Date"
label(data$cologuardresdate) = "Cologuard Report Date"
label(data$cologuardresult) = "Cologuard Results"
label(data$colonextcrcscreen) = "Recommended Colorectal Cancer Screening"
label(data$colonextscreenweeks) = "Cologuard Next CRC Screening Weeks"
label(data$colonextscreenmonths) = "Cologuard Next CRC Screening Months"
label(data$colonextscreenyears) = "Cologuard Next CRC Screening Years"
label(data$cologuardcolonoscopy) = "Patient Referred for Follow-up Colonoscopy"
label(data$colrefkccspsite) = "Colonoscopy Referral Site KCCSP Sponsored"
label(data$colrefsitename) = "Colonoscopy Referral Site Name"
label(data$kccsp_crc_data_complete) = "Complete?"
#Setting Units


#Setting Factors(will create new variable for factors)
mapping_gender = c(
	"1" = "Female",
	"2" = "Male",
	"3" = "Other",
	"4" = "Unknown"
)
data$gender.factor = factor(data$gender, levels = names(mapping_gender), labels = mapping_gender)

mapping_race = c(
	"1" = "American Indian/Alaskan Native",
	"2" = "Asian or Pacific Islander",
	"3" = "Black",
	"6" = "White, Caucasian",
	"7" = "Other",
	"8" = "Unknown"
)
data$race.factor = factor(data$race, levels = names(mapping_race), labels = mapping_race)

mapping_ethnicity = c(
	"1" = "Hispanic",
	"2" = "Non-Hispanic",
	"3" = "Other",
	"4" = "Unknown"
)
data$ethnicity.factor = factor(data$ethnicity, levels = names(mapping_ethnicity), labels = mapping_ethnicity)

mapping_county = c(
	"1" = "Adair",
	"2" = "Allen",
	"3" = "Anderson",
	"4" = "Ballard",
	"5" = "Barren",
	"6" = "Bath",
	"7" = "Bell",
	"8" = "Boone",
	"9" = "Bourbon",
	"10" = "Boyd",
	"11" = "Boyle",
	"12" = "Bracken",
	"13" = "Breathitt",
	"14" = "Breckinridge",
	"15" = "Bullitt",
	"16" = "Butler",
	"17" = "Caldwell",
	"18" = "Calloway",
	"19" = "Campbell",
	"20" = "Carlisle",
	"21" = "Carroll",
	"22" = "Carter",
	"23" = "Casey",
	"24" = "Christian",
	"25" = "Clark",
	"26" = "Clay",
	"27" = "Clinton",
	"28" = "Crittenden",
	"29" = "Cumberland",
	"30" = "Daviess",
	"31" = "Edmonson",
	"32" = "Elliott",
	"33" = "Estill",
	"34" = "Fayette",
	"35" = "Fleming",
	"36" = "Floyd",
	"37" = "Franklin",
	"38" = "Fulton",
	"39" = "Gallatin",
	"40" = "Garrard",
	"41" = "Grant",
	"42" = "Graves",
	"43" = "Grayson",
	"44" = "Green",
	"45" = "Greenup",
	"46" = "Hancock",
	"47" = "Hardin",
	"48" = "Harlan",
	"49" = "Harrison",
	"50" = "Hart",
	"51" = "Henderson",
	"52" = "Henry",
	"53" = "Hickman",
	"54" = "Hopkins",
	"55" = "Jackson",
	"56" = "Jefferson",
	"57" = "Jessamine",
	"58" = "Johnson",
	"59" = "Kenton",
	"60" = "Knott",
	"61" = "Knox",
	"62" = "LaRue",
	"63" = "Laurel",
	"64" = "Lawrence",
	"65" = "Lee",
	"66" = "Leslie",
	"67" = "Letcher",
	"68" = "Lewis",
	"69" = "Lincoln",
	"70" = "Livingston",
	"71" = "Logan",
	"72" = "Lyon",
	"73" = "McCracken",
	"74" = "McCreary",
	"75" = "McLean",
	"76" = "Madison",
	"77" = "Magoffin",
	"78" = "Marion",
	"79" = "Marshall",
	"80" = "Martin",
	"81" = "Mason",
	"82" = "Meade",
	"83" = "Menifee",
	"84" = "Mercer",
	"85" = "Metcalfe",
	"86" = "Monroe",
	"87" = "Montgomery",
	"88" = "Morgan",
	"89" = "Muhlenberg",
	"90" = "Nelson",
	"91" = "Nicholas",
	"92" = "Ohio",
	"93" = "Oldham",
	"94" = "Owen",
	"95" = "Owsley",
	"96" = "Pendleton",
	"97" = "Perry",
	"98" = "Pike",
	"99" = "Powell",
	"100" = "Pulaski",
	"101" = "Robertson",
	"102" = "Rockcastle",
	"103" = "Rowan",
	"104" = "Russell",
	"105" = "Scott",
	"106" = "Shelby",
	"107" = "Simpson",
	"108" = "Spencer",
	"109" = "Taylor",
	"110" = "Todd",
	"111" = "Trigg",
	"112" = "Trimble",
	"113" = "Union",
	"114" = "Warren",
	"115" = "Washington",
	"116" = "Wayne",
	"117" = "Webster",
	"118" = "Whitley",
	"119" = "Wolfe",
	"120" = "Woodford",
	"121" = "Unknown"
)
data$county.factor = factor(data$county, levels = names(mapping_county), labels = mapping_county)

mapping_insurance = c(
	"1" = "Uninsured",
	"2" = "Underinsured",
	"3" = "Unknown"
)
data$insurance.factor = factor(data$insurance, levels = names(mapping_insurance), labels = mapping_insurance)

mapping_povertylevel = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$povertylevel.factor = factor(data$povertylevel, levels = names(mapping_povertylevel), labels = mapping_povertylevel)

mapping_outofpocketexpenses = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "N/A",
	"4" = "Unknown"
)
data$outofpocketexpenses.factor = factor(data$outofpocketexpenses, levels = names(mapping_outofpocketexpenses), labels = mapping_outofpocketexpenses)

mapping_fit = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$fit.factor = factor(data$fit, levels = names(mapping_fit), labels = mapping_fit)

mapping_stooldna = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$stooldna.factor = factor(data$stooldna, levels = names(mapping_stooldna), labels = mapping_stooldna)

mapping_crc = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$crc.factor = factor(data$crc, levels = names(mapping_crc), labels = mapping_crc)

mapping_adenoma = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$adenoma.factor = factor(data$adenoma, levels = names(mapping_adenoma), labels = mapping_adenoma)

mapping_age60 = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$age60.factor = factor(data$age60, levels = names(mapping_age60), labels = mapping_age60)

mapping_fap = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$fap.factor = factor(data$fap, levels = names(mapping_fap), labels = mapping_fap)

mapping_lynch = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$lynch.factor = factor(data$lynch, levels = names(mapping_lynch), labels = mapping_lynch)

mapping_colitis = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$colitis.factor = factor(data$colitis, levels = names(mapping_colitis), labels = mapping_colitis)

mapping_crohns = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$crohns.factor = factor(data$crohns, levels = names(mapping_crohns), labels = mapping_crohns)

mapping_weight = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$weight.factor = factor(data$weight, levels = names(mapping_weight), labels = mapping_weight)

mapping_blood = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$blood.factor = factor(data$blood, levels = names(mapping_blood), labels = mapping_blood)

mapping_bowel = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$bowel.factor = factor(data$bowel, levels = names(mapping_bowel), labels = mapping_bowel)

mapping_averagerisk = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$averagerisk.factor = factor(data$averagerisk, levels = names(mapping_averagerisk), labels = mapping_averagerisk)

mapping_kccspsite = c(
	"1" = "ARH Hazard",
	"2" = "Colorectal Surgical & Gastroenterology Associates",
	"3" = "Graves Gilbert Clinic",
	"4" = "Ohio County Hospital",
	"5" = "Little Flower Clinic",
	"6" = "Livingston Hospital and Healthcare",
	"7" = "Louisville Endoscopy Center",
	"8" = "Mercy Health",
	"9" = "Pikeville Medical Center",
	"10" = "St. Elizabeth Endoscopy Center",
	"11" = "Gastroenterology Health Partners",
	"12" = "Eddyville Family Medical",
	"13" = "Unknown",
	"14" = "Other",
	"15" = "Mary and Elizabeth Hospital",
	"16" = "Kings Daughters Medical Center",
	"17" = "Clark Regional Medical Center",
	"18" = "Georgetown Community Hospital",
	"19" = "Middlesboro ARH",
	"20" = "Barbourville ARH",
	"21" = "Tug Valley ARH Regional Medical Center",
	"22" = "Whitesburg ARH",
	"23" = "Harlan ARH",
	"24" = "Highlands ARH Regional Medical Center",
	"25" = "Our Lady of the Way ARH",
	"26" = "Owensboro Health Regional Hospital",
	"27" = "Bourbon Community Hospital"
)
data$kccspsite.factor = factor(data$kccspsite, levels = names(mapping_kccspsite), labels = mapping_kccspsite)

mapping_provider = c(
	"1" = "Ashish Tiwari, MD",
	"2" = "Avinash Aravantagi, MD",
	"3" = "Bruce Belin, MD",
	"4" = "Chad Brashear, DO",
	"5" = "Chardwick Knight, MD",
	"6" = "Charles Riccio, MD",
	"7" = "Charles Papp, MD",
	"8" = "David J. Svetich, MD",
	"9" = "Donald Rauh, MD",
	"10" = "Cory Felding, MD",
	"11" = "William E. Barnes, MD",
	"12" = "Grady J. Stephens, MD",
	"13" = "Jennifer Rea, MD",
	"14" = "John Dvorak, MD",
	"15" = "Kartika Reddy, MD",
	"16" = "Lingaian Chandrashekar, MD",
	"17" = "Michael Krease, DO",
	"18" = "Nathan Massey, MD",
	"19" = "Ross Jones, MD",
	"20" = "Stephen P. Schindler, MD",
	"21" = "Suma Chennubholta, MD",
	"22" = "Suzana Brozovic, MD",
	"23" = "Thomas Knopp, DO",
	"24" = "Christopher Yeary, DO",
	"25" = "Phillip Williams, MD",
	"28" = "Frank Rutigliano, MD",
	"29" = "Barry Hadiatou, MD",
	"30" = "Thomas Wells, DO",
	"31" = "Aswathi Chandran, MD",
	"32" = "Mark Bronner, MD",
	"33" = "Timothy Wright, DO",
	"34" = "Kartikkumar Jinjuvadia, MD",
	"35" = "Thomas Wells, DO",
	"26" = "Unknown",
	"27" = "Other",
	"36" = "Joseph Blanford Jr., MD",
	"37" = "Amber Peace, DO",
	"38" = "Ann Monardo",
	"39" = "Arthur Gaing, MD",
	"40" = "Diane Settles, MD",
	"41" = "John Horlander, MD",
	"42" = "Sunana Sohi, MD",
	"43" = "Thomas Moore, MD",
	"44" = "Garfield Grandison, MD",
	"45" = "Brendan Collins",
	"46" = "Chike Anusionwu, MD"
)
data$provider.factor = factor(data$provider, levels = names(mapping_provider), labels = mapping_provider)

mapping_specialty = c(
	"1" = "Colorectal Surgery",
	"2" = "Gastroenterology",
	"3" = "General Surgery",
	"4" = "Endoscopy",
	"5" = "Other",
	"6" = "Unknown"
)
data$specialty.factor = factor(data$specialty, levels = names(mapping_specialty), labels = mapping_specialty)

mapping_quality = c(
	"1" = "Excellent",
	"2" = "Good",
	"3" = "Fair",
	"4" = "Poor",
	"5" = "Unknown"
)
data$quality.factor = factor(data$quality, levels = names(mapping_quality), labels = mapping_quality)

mapping_cecum = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$cecum.factor = factor(data$cecum, levels = names(mapping_cecum), labels = mapping_cecum)

mapping_biopsy = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$biopsy.factor = factor(data$biopsy, levels = names(mapping_biopsy), labels = mapping_biopsy)

mapping_numberpolyps = c(
	"1" = "0",
	"2" = "1-3",
	"3" = "4-5",
	"4" = "6-10",
	"5" = "11 or more",
	"6" = "NA",
	"7" = "Unknown"
)
data$numberpolyps.factor = factor(data$numberpolyps, levels = names(mapping_numberpolyps), labels = mapping_numberpolyps)

mapping_size = c(
	"1" = "< 1 cm",
	"2" = "≥ 1 cm",
	"3" = "NA",
	"4" = "Unknown"
)
data$size.factor = factor(data$size, levels = names(mapping_size), labels = mapping_size)

mapping_complications = c(
	"1" = "None",
	"2" = "Bleeding- no transfusion needed",
	"3" = "Bleeding, transfusion needed",
	"4" = "Cardiopulmonary Event",
	"5" = "Anesthesia related complication",
	"6" = "Bowel perforation",
	"7" = "Post-polypectomy syndrome/excessive abdominal pain",
	"8" = "Death",
	"9" = "Other",
	"10" = "Unknown"
)
data$complications.factor = factor(data$complications, levels = names(mapping_complications), labels = mapping_complications)

mapping_diagnosis = c(
	"1" = "Negative/Normal (includes Diverticulitis/Hemorrhoids)",
	"2" = "Hyperplastic polyps",
	"3" = "Adenomatous polyp no high grade dysplasia",
	"4" = "Adenomatous polyp with high grade dysplasia, in situ carcinoma",
	"5" = "Rectal Cancer",
	"6" = "Colon Cancer",
	"7" = "Other Type of Cancer",
	"8" = "Unknown",
	"9" = "Other",
	"10" = "Not Completed"
)
data$diagnosis.factor = factor(data$diagnosis, levels = names(mapping_diagnosis), labels = mapping_diagnosis)

mapping_referred = c(
	"1" = "Not applicable, not needed",
	"2" = "Started and/or completed",
	"3" = "Not needed due to polypectomy",
	"4" = "Treatment not recommended",
	"5" = "Treatment refused",
	"6" = "Lost to follow-up",
	"7" = "Unknown"
)
data$referred.factor = factor(data$referred, levels = names(mapping_referred), labels = mapping_referred)

mapping_colonoscopytype = c(
	"1" = "Screening",
	"2" = "Surveillance",
	"3" = "Diagnostic",
	"4" = "Other",
	"5" = "Unknown"
)
data$colonoscopytype.factor = factor(data$colonoscopytype, levels = names(mapping_colonoscopytype), labels = mapping_colonoscopytype)

mapping_cologuardfollowip = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Other",
	"4" = "Unknown"
)
data$cologuardfollowip.factor = factor(data$cologuardfollowip, levels = names(mapping_cologuardfollowip), labels = mapping_cologuardfollowip)

mapping_cologuardprovider = c(
	"1" = "Exact Sciences",
	"2" = "Other",
	"3" = "N/A",
	"4" = "Unknown"
)
data$cologuardprovider.factor = factor(data$cologuardprovider, levels = names(mapping_cologuardprovider), labels = mapping_cologuardprovider)

mapping_coloauthprovider = c(
	"1" = "Connie G. White, MD",
	"2" = "Other",
	"3" = "N/A",
	"4" = "Unknown"
)
data$coloauthprovider.factor = factor(data$coloauthprovider, levels = names(mapping_coloauthprovider), labels = mapping_coloauthprovider)

mapping_cologuardresult = c(
	"1" = "Positive",
	"2" = "Negative",
	"3" = "Unknown"
)
data$cologuardresult.factor = factor(data$cologuardresult, levels = names(mapping_cologuardresult), labels = mapping_cologuardresult)

mapping_colonextcrcscreen = c(
	"1" = "Cologuard",
	"2" = "Colonoscopy",
	"3" = "Other",
	"4" = "N/A",
	"5" = "Unknown"
)
data$colonextcrcscreen.factor = factor(data$colonextcrcscreen, levels = names(mapping_colonextcrcscreen), labels = mapping_colonextcrcscreen)

mapping_cologuardcolonoscopy = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$cologuardcolonoscopy.factor = factor(data$cologuardcolonoscopy, levels = names(mapping_cologuardcolonoscopy), labels = mapping_cologuardcolonoscopy)

mapping_colrefkccspsite = c(
	"1" = "Yes",
	"2" = "No",
	"3" = "Unknown"
)
data$colrefkccspsite.factor = factor(data$colrefkccspsite, levels = names(mapping_colrefkccspsite), labels = mapping_colrefkccspsite)

mapping_kccsp_crc_data_complete = c(
	"0" = "Incomplete",
	"1" = "Unverified",
	"2" = "Complete"
)
data$kccsp_crc_data_complete.factor = factor(data$kccsp_crc_data_complete, levels = names(mapping_kccsp_crc_data_complete), labels = mapping_kccsp_crc_data_complete)

