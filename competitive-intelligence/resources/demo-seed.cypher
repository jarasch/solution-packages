// ==========================================================================
// COMPETITIVE INTELLIGENCE DEMO SEED
// Mock/simulated data inspired by — but not reflecting — real-world pipelines.
// Covers: Pipeline Intelligence, Patent Intelligence, Publication Intelligence
// ==========================================================================

// ============================================
// SECTION 1: PIPELINE INTELLIGENCE
// Top 10 pharma + specialist biotechs
// ============================================

// --- Phases ---
MERGE (phase1:Phase {name: 'Phase 1', number: 1})
MERGE (phase2:Phase {name: 'Phase 2', number: 2})
MERGE (phase3:Phase {name: 'Phase 3', number: 3})
MERGE (approved:Phase {name: 'Approved', number: 4})
MERGE (discontinued:Phase {name: 'Discontinued', number: -1})

// --- Diseases ---
MERGE (alzheimers:Disease {name: "Alzheimer's Disease", icd10: 'G30', prevalence: '6.7M US patients', market_size: '13B USD'})
MERGE (parkinsons:Disease {name: "Parkinson's Disease", icd10: 'G20', prevalence: '1M US patients', market_size: '5.2B USD'})
MERGE (nsclc:Disease {name: 'Non-Small Cell Lung Cancer', icd10: 'C34', prevalence: '238K new US cases/year', market_size: '22B USD'})
MERGE (ra:Disease {name: 'Rheumatoid Arthritis', icd10: 'M05', prevalence: '1.3M US patients', market_size: '27B USD'})
MERGE (ms:Disease {name: 'Multiple Sclerosis', icd10: 'G35', prevalence: '1M US patients', market_size: '25B USD'})

// --- Proteins (targets) ---
MERGE (bace1:Protein {name: 'BACE1', uniprot: 'P56817', function: 'Beta-secretase enzyme', type: 'Enzyme'})
MERGE (amyloid:Protein {name: 'Amyloid-beta', uniprot: 'P05067', function: 'Peptide fragment', type: 'Peptide'})
MERGE (tau:Protein {name: 'Tau protein', uniprot: 'P10636', function: 'Microtubule-associated', type: 'Structural protein'})
MERGE (trem2:Protein {name: 'TREM2', uniprot: 'Q9NZC2', function: 'Microglial immune receptor', type: 'Receptor'})
MERGE (lrrk2:Protein {name: 'LRRK2', uniprot: 'Q5S007', function: 'Leucine-rich repeat kinase 2', type: 'Kinase'})
MERGE (alphasyn:Protein {name: 'Alpha-synuclein', uniprot: 'P37840', function: 'Presynaptic nerve terminal protein', type: 'Structural protein'})
MERGE (pd1:Protein {name: 'PD-1', uniprot: 'Q15116', function: 'Programmed death receptor 1', type: 'Receptor'})
MERGE (pdl1:Protein {name: 'PD-L1', uniprot: 'Q9NZQ7', function: 'Programmed death ligand 1', type: 'Ligand'})
MERGE (alk:Protein {name: 'ALK', uniprot: 'Q9UM73', function: 'Anaplastic lymphoma kinase', type: 'Kinase'})
MERGE (egfr:Protein {name: 'EGFR', uniprot: 'P00533', function: 'Epidermal growth factor receptor', type: 'Receptor'})
MERGE (jak1:Protein {name: 'JAK1', uniprot: 'P23458', function: 'Janus kinase 1', type: 'Kinase'})
MERGE (il6r:Protein {name: 'IL-6R', uniprot: 'P08887', function: 'Interleukin-6 receptor', type: 'Receptor'})
MERGE (il17a:Protein {name: 'IL-17A', uniprot: 'Q16552', function: 'Interleukin-17A', type: 'Cytokine'})
MERGE (il23:Protein {name: 'IL-23', uniprot: 'Q9NPF7', function: 'Interleukin-23 subunit alpha', type: 'Cytokine'})

// --- Genes (link to proteins for publication-pipeline bridge) ---
MERGE (bace1_gene:Gene {symbol: 'BACE1', name: 'Beta-site APP cleaving enzyme 1', chromosome: '11'})
MERGE (trem2_gene:Gene {symbol: 'TREM2', name: 'Triggering receptor expressed on myeloid cells 2', chromosome: '6'})
MERGE (mapt_gene:Gene {symbol: 'MAPT', name: 'Microtubule associated protein tau', chromosome: '17'})
MERGE (app_gene:Gene {symbol: 'APP', name: 'Amyloid precursor protein', chromosome: '21'})
MERGE (apoe_gene:Gene {symbol: 'APOE', name: 'Apolipoprotein E', chromosome: '19'})
MERGE (lrrk2_gene:Gene {symbol: 'LRRK2', name: 'Leucine-rich repeat kinase 2', chromosome: '12'})

MERGE (bace1_gene)-[:CODES_FOR]->(bace1)
MERGE (trem2_gene)-[:CODES_FOR]->(trem2)
MERGE (mapt_gene)-[:CODES_FOR]->(tau)
MERGE (app_gene)-[:CODES_FOR]->(amyloid)
MERGE (lrrk2_gene)-[:CODES_FOR]->(lrrk2)

// --- Companies ---
MERGE (pfizer:Company {name: 'Pfizer Inc.', country: 'US', market_cap: 135000000000, focus: 'Oncology, Immunology, Infectious Disease'})
MERGE (roche:Company {name: 'Roche Holdings', country: 'CH', market_cap: 225000000000, focus: 'Oncology, Immunology, Neuroscience'})
MERGE (novartis:Company {name: 'Novartis AG', country: 'CH', market_cap: 255000000000, focus: 'Cardiovascular, Oncology, Immunology'})
MERGE (abbvie:Company {name: 'AbbVie Inc.', country: 'US', market_cap: 340000000000, focus: 'Immunology, Oncology, Neuroscience'})
MERGE (jnj:Company {name: 'Johnson & Johnson', country: 'US', market_cap: 395000000000, focus: 'Immunology, Oncology, Neuroscience'})
MERGE (merck:Company {name: 'Merck & Co.', country: 'US', market_cap: 235000000000, focus: 'Oncology, Vaccines, Infectious Disease'})
MERGE (bms:Company {name: 'Bristol-Myers Squibb', country: 'US', market_cap: 115000000000, focus: 'Oncology, Immunology, Cardiovascular'})
MERGE (astrazeneca:Company {name: 'AstraZeneca', country: 'GB', market_cap: 280000000000, focus: 'Oncology, Cardiovascular, Rare Disease'})
MERGE (lilly:Company {name: 'Eli Lilly', country: 'US', market_cap: 795000000000, focus: 'Diabetes, Obesity, Neuroscience'})
MERGE (sanofi:Company {name: 'Sanofi', country: 'FR', market_cap: 165000000000, focus: 'Immunology, Rare Disease, Vaccines'})
MERGE (biogen:Company {name: 'Biogen Inc.', country: 'US', market_cap: 22000000000, focus: 'Neurology, Rare Disease'})
MERGE (eisai:Company {name: 'Eisai Co.', country: 'JP', market_cap: 9000000000, focus: 'Neurology, Oncology'})
MERGE (alector:Company {name: 'Alector Inc.', country: 'US', market_cap: 480000000, focus: 'Neurodegeneration'})
MERGE (denali:Company {name: 'Denali Therapeutics', country: 'US', market_cap: 1600000000, focus: 'Neurodegenerative diseases'})

// ============================================
// PFIZER PIPELINE
// ============================================

MERGE (pf_bace:Drug {id: 'PF-06751979', name: 'PF-06751979', mechanism: 'BACE1 Inhibitor', administration: 'Oral', status: 'Active'})
MERGE (pf_bace_trial:ClinicalTrial {nct_id: 'NCT03131453', title: 'Safety and Efficacy of PF-06751979 in Early Alzheimers', status: 'Completed', start_date: '2021-06-15', enrollment: 450})
MERGE (pfizer)-[:IN_PIPELINE]->(pf_bace)
MERGE (pf_bace)-[:TARGETS]->(bace1)
MERGE (pf_bace)-[:TREATS]->(alzheimers)
MERGE (pf_bace)-[:INVESTIGATED_IN]->(pf_bace_trial)
MERGE (pf_bace_trial)-[:HAS_PHASE]->(phase2)
MERGE (pf_bace_trial)-[:FOR_DISEASE]->(alzheimers)

MERGE (pf_lorlatinib:Drug {id: 'LORLATINIB', name: 'Lorlatinib (Lorbrena)', mechanism: 'ALK/ROS1 Inhibitor', administration: 'Oral', status: 'Approved'})
MERGE (pf_lor_trial:ClinicalTrial {nct_id: 'NCT03052608', title: 'Lorlatinib in ALK-Positive NSCLC', status: 'Completed', start_date: '2017-04-01', enrollment: 296})
MERGE (pfizer)-[:IN_PIPELINE]->(pf_lorlatinib)
MERGE (pf_lorlatinib)-[:TARGETS]->(alk)
MERGE (pf_lorlatinib)-[:TREATS]->(nsclc)
MERGE (pf_lorlatinib)-[:INVESTIGATED_IN]->(pf_lor_trial)
MERGE (pf_lor_trial)-[:HAS_PHASE]->(approved)
MERGE (pf_lor_trial)-[:FOR_DISEASE]->(nsclc)

// ============================================
// ROCHE PIPELINE — BACE1 failure + tau pivot
// ============================================

MERGE (roche_bace:Drug {id: 'RG7129', name: 'RG7129', mechanism: 'BACE1 Inhibitor', administration: 'Oral', status: 'Discontinued'})
MERGE (roche_bace_trial:ClinicalTrial {nct_id: 'NCT03127657', title: 'RG7129 Phase 2/3 in Alzheimers', status: 'Terminated', start_date: '2020-01-15', enrollment: 520, termination_reason: 'Safety concerns — cognitive worsening'})
MERGE (roche)-[:IN_PIPELINE]->(roche_bace)
MERGE (roche_bace)-[:TARGETS]->(bace1)
MERGE (roche_bace)-[:TREATS]->(alzheimers)
MERGE (roche_bace)-[:INVESTIGATED_IN]->(roche_bace_trial)
MERGE (roche_bace_trial)-[:HAS_PHASE]->(discontinued)
MERGE (roche_bace_trial)-[:FOR_DISEASE]->(alzheimers)

MERGE (roche_tau:Drug {id: 'SEMORINEMAB', name: 'Semorinemab', mechanism: 'Anti-tau antibody', administration: 'IV infusion', status: 'Active'})
MERGE (roche_tau_trial:ClinicalTrial {nct_id: 'NCT04828747', title: 'Semorinemab in Mild-to-Moderate Alzheimers', status: 'Active', start_date: '2023-04-10', enrollment: 780})
MERGE (roche)-[:IN_PIPELINE]->(roche_tau)
MERGE (roche_tau)-[:TARGETS]->(tau)
MERGE (roche_tau)-[:TREATS]->(alzheimers)
MERGE (roche_tau)-[:INVESTIGATED_IN]->(roche_tau_trial)
MERGE (roche_tau_trial)-[:HAS_PHASE]->(phase3)
MERGE (roche_tau_trial)-[:FOR_DISEASE]->(alzheimers)

MERGE (roche_pd1:Drug {id: 'ATEZOLIZUMAB', name: 'Atezolizumab (Tecentriq)', mechanism: 'PD-L1 Inhibitor', administration: 'IV infusion', status: 'Approved'})
MERGE (roche_pd1_trial:ClinicalTrial {nct_id: 'NCT02367781', title: 'IMpower110 — Atezolizumab in NSCLC', status: 'Completed', start_date: '2015-03-01', enrollment: 555})
MERGE (roche)-[:IN_PIPELINE]->(roche_pd1)
MERGE (roche_pd1)-[:TARGETS]->(pdl1)
MERGE (roche_pd1)-[:TREATS]->(nsclc)
MERGE (roche_pd1)-[:INVESTIGATED_IN]->(roche_pd1_trial)
MERGE (roche_pd1_trial)-[:HAS_PHASE]->(approved)
MERGE (roche_pd1_trial)-[:FOR_DISEASE]->(nsclc)

// ============================================
// NOVARTIS PIPELINE
// ============================================

MERGE (nov_cosentyx:Drug {id: 'SECUKINUMAB', name: 'Secukinumab (Cosentyx)', mechanism: 'IL-17A Inhibitor', administration: 'Subcutaneous', status: 'Approved'})
MERGE (nov_cosent_trial:ClinicalTrial {nct_id: 'NCT01989126', title: 'MEASURE 1 — Secukinumab in Ankylosing Spondylitis', status: 'Completed', start_date: '2014-01-01', enrollment: 371})
MERGE (novartis)-[:IN_PIPELINE]->(nov_cosentyx)
MERGE (nov_cosentyx)-[:TARGETS]->(il17a)
MERGE (nov_cosentyx)-[:TREATS]->(ra)
MERGE (nov_cosentyx)-[:INVESTIGATED_IN]->(nov_cosent_trial)
MERGE (nov_cosent_trial)-[:HAS_PHASE]->(approved)
MERGE (nov_cosent_trial)-[:FOR_DISEASE]->(ra)

MERGE (nov_kesimpta:Drug {id: 'OFATUMUMAB', name: 'Ofatumumab (Kesimpta)', mechanism: 'Anti-CD20 antibody', administration: 'Subcutaneous', status: 'Approved'})
MERGE (nov_keims_trial:ClinicalTrial {nct_id: 'NCT02792218', title: 'Ofatumumab vs Teriflunomide in MS', status: 'Completed', start_date: '2016-06-10', enrollment: 946})
MERGE (novartis)-[:IN_PIPELINE]->(nov_kesimpta)
MERGE (nov_kesimpta)-[:TREATS]->(ms)
MERGE (nov_kesimpta)-[:INVESTIGATED_IN]->(nov_keims_trial)
MERGE (nov_keims_trial)-[:HAS_PHASE]->(approved)
MERGE (nov_keims_trial)-[:FOR_DISEASE]->(ms)

// ============================================
// ABBVIE PIPELINE
// ============================================

MERGE (abv_rinvoq:Drug {id: 'UPADACITINIB', name: 'Upadacitinib (Rinvoq)', mechanism: 'JAK1 Inhibitor', administration: 'Oral', status: 'Approved'})
MERGE (abv_rinvoq_trial:ClinicalTrial {nct_id: 'NCT02706951', title: 'SELECT-COMPARE — Upadacitinib in RA', status: 'Completed', start_date: '2016-05-01', enrollment: 1629})
MERGE (abbvie)-[:IN_PIPELINE]->(abv_rinvoq)
MERGE (abv_rinvoq)-[:TARGETS]->(jak1)
MERGE (abv_rinvoq)-[:TREATS]->(ra)
MERGE (abv_rinvoq)-[:INVESTIGATED_IN]->(abv_rinvoq_trial)
MERGE (abv_rinvoq_trial)-[:HAS_PHASE]->(approved)
MERGE (abv_rinvoq_trial)-[:FOR_DISEASE]->(ra)

// ============================================
// JOHNSON & JOHNSON PIPELINE
// ============================================

MERGE (jnj_tremfya:Drug {id: 'GUSELKUMAB', name: 'Guselkumab (Tremfya)', mechanism: 'IL-23 Inhibitor', administration: 'Subcutaneous', status: 'Approved'})
MERGE (jnj_tremfya_trial:ClinicalTrial {nct_id: 'NCT02203032', title: 'VOYAGE 1 — Guselkumab in Psoriatic Arthritis', status: 'Completed', start_date: '2014-08-01', enrollment: 837})
MERGE (jnj)-[:IN_PIPELINE]->(jnj_tremfya)
MERGE (jnj_tremfya)-[:TARGETS]->(il23)
MERGE (jnj_tremfya)-[:TREATS]->(ra)
MERGE (jnj_tremfya)-[:INVESTIGATED_IN]->(jnj_tremfya_trial)
MERGE (jnj_tremfya_trial)-[:HAS_PHASE]->(approved)
MERGE (jnj_tremfya_trial)-[:FOR_DISEASE]->(ra)

MERGE (jnj_seltorexant:Drug {id: 'SELTOREXANT', name: 'Seltorexant', mechanism: 'Orexin-2 receptor antagonist', administration: 'Oral', status: 'Active'})
MERGE (jnj_seltor_trial:ClinicalTrial {nct_id: 'NCT04748965', title: 'Seltorexant in Alzheimers-Related Insomnia', status: 'Active', start_date: '2021-03-15', enrollment: 900})
MERGE (jnj)-[:IN_PIPELINE]->(jnj_seltorexant)
MERGE (jnj_seltorexant)-[:TREATS]->(alzheimers)
MERGE (jnj_seltorexant)-[:INVESTIGATED_IN]->(jnj_seltor_trial)
MERGE (jnj_seltor_trial)-[:HAS_PHASE]->(phase3)
MERGE (jnj_seltor_trial)-[:FOR_DISEASE]->(alzheimers)

// ============================================
// MERCK PIPELINE
// ============================================

MERGE (mck_keytruda:Drug {id: 'PEMBROLIZUMAB', name: 'Pembrolizumab (Keytruda)', mechanism: 'PD-1 Inhibitor', administration: 'IV infusion', status: 'Approved'})
MERGE (mck_key_trial:ClinicalTrial {nct_id: 'NCT02142738', title: 'KEYNOTE-024 — Pembrolizumab in NSCLC', status: 'Completed', start_date: '2014-09-01', enrollment: 305})
MERGE (merck)-[:IN_PIPELINE]->(mck_keytruda)
MERGE (mck_keytruda)-[:TARGETS]->(pd1)
MERGE (mck_keytruda)-[:TREATS]->(nsclc)
MERGE (mck_keytruda)-[:INVESTIGATED_IN]->(mck_key_trial)
MERGE (mck_key_trial)-[:HAS_PHASE]->(approved)
MERGE (mck_key_trial)-[:FOR_DISEASE]->(nsclc)

// ============================================
// BRISTOL-MYERS SQUIBB PIPELINE
// ============================================

MERGE (bms_opdivo:Drug {id: 'NIVOLUMAB', name: 'Nivolumab (Opdivo)', mechanism: 'PD-1 Inhibitor', administration: 'IV infusion', status: 'Approved'})
MERGE (bms_opdivo_trial:ClinicalTrial {nct_id: 'NCT01642004', title: 'CheckMate-017 — Nivolumab in Squamous NSCLC', status: 'Completed', start_date: '2012-10-01', enrollment: 272})
MERGE (bms)-[:IN_PIPELINE]->(bms_opdivo)
MERGE (bms_opdivo)-[:TARGETS]->(pd1)
MERGE (bms_opdivo)-[:TREATS]->(nsclc)
MERGE (bms_opdivo)-[:INVESTIGATED_IN]->(bms_opdivo_trial)
MERGE (bms_opdivo_trial)-[:HAS_PHASE]->(approved)
MERGE (bms_opdivo_trial)-[:FOR_DISEASE]->(nsclc)

// ============================================
// ASTRAZENECA PIPELINE
// ============================================

MERGE (az_tagrisso:Drug {id: 'OSIMERTINIB', name: 'Osimertinib (Tagrisso)', mechanism: 'EGFR Inhibitor', administration: 'Oral', status: 'Approved'})
MERGE (az_tagr_trial:ClinicalTrial {nct_id: 'NCT02151981', title: 'FLAURA — Osimertinib vs Standard EGFR-TKI in NSCLC', status: 'Completed', start_date: '2014-10-01', enrollment: 556})
MERGE (astrazeneca)-[:IN_PIPELINE]->(az_tagrisso)
MERGE (az_tagrisso)-[:TARGETS]->(egfr)
MERGE (az_tagrisso)-[:TREATS]->(nsclc)
MERGE (az_tagrisso)-[:INVESTIGATED_IN]->(az_tagr_trial)
MERGE (az_tagr_trial)-[:HAS_PHASE]->(approved)
MERGE (az_tagr_trial)-[:FOR_DISEASE]->(nsclc)

MERGE (az_medi1341:Drug {id: 'MEDI1341', name: 'MEDI1341', mechanism: 'Anti-alpha-synuclein antibody', administration: 'IV infusion', status: 'Active'})
MERGE (az_medi_trial:ClinicalTrial {nct_id: 'NCT03272048', title: 'MEDI1341 Phase 1 in Parkinsons Disease', status: 'Completed', start_date: '2018-09-01', enrollment: 48})
MERGE (astrazeneca)-[:IN_PIPELINE]->(az_medi1341)
MERGE (az_medi1341)-[:TARGETS]->(alphasyn)
MERGE (az_medi1341)-[:TREATS]->(parkinsons)
MERGE (az_medi1341)-[:INVESTIGATED_IN]->(az_medi_trial)
MERGE (az_medi_trial)-[:HAS_PHASE]->(phase1)
MERGE (az_medi_trial)-[:FOR_DISEASE]->(parkinsons)

// ============================================
// ELI LILLY PIPELINE
// ============================================

MERGE (lilly_donanemab:Drug {id: 'DONANEMAB', name: 'Donanemab (Kisunla)', mechanism: 'Anti-amyloid antibody', administration: 'IV infusion', status: 'Approved'})
MERGE (lilly_dona_trial:ClinicalTrial {nct_id: 'NCT03367403', title: 'TRAILBLAZER-ALZ 2 — Donanemab in Early Alzheimers', status: 'Completed', start_date: '2020-07-01', enrollment: 1736})
MERGE (lilly)-[:IN_PIPELINE]->(lilly_donanemab)
MERGE (lilly_donanemab)-[:TARGETS]->(amyloid)
MERGE (lilly_donanemab)-[:TREATS]->(alzheimers)
MERGE (lilly_donanemab)-[:INVESTIGATED_IN]->(lilly_dona_trial)
MERGE (lilly_dona_trial)-[:HAS_PHASE]->(approved)
MERGE (lilly_dona_trial)-[:FOR_DISEASE]->(alzheimers)

// ============================================
// SANOFI PIPELINE
// ============================================

MERGE (san_kevzara:Drug {id: 'SARILUMAB', name: 'Sarilumab (Kevzara)', mechanism: 'IL-6R Inhibitor', administration: 'Subcutaneous', status: 'Approved'})
MERGE (san_kevz_trial:ClinicalTrial {nct_id: 'NCT01061736', title: 'MOBILITY — Sarilumab in RA', status: 'Completed', start_date: '2012-01-01', enrollment: 1197})
MERGE (sanofi)-[:IN_PIPELINE]->(san_kevzara)
MERGE (san_kevzara)-[:TARGETS]->(il6r)
MERGE (san_kevzara)-[:TREATS]->(ra)
MERGE (san_kevzara)-[:INVESTIGATED_IN]->(san_kevz_trial)
MERGE (san_kevz_trial)-[:HAS_PHASE]->(approved)
MERGE (san_kevz_trial)-[:FOR_DISEASE]->(ra)

// ============================================
// BIOGEN + EISAI PIPELINE (co-development)
// ============================================

MERGE (bg_lecanemab:Drug {id: 'LECANEMAB', name: 'Lecanemab (Leqembi)', mechanism: 'Anti-amyloid antibody', administration: 'IV infusion', status: 'Approved'})
MERGE (bg_leca_trial:ClinicalTrial {nct_id: 'NCT03887455', title: 'CLARITY AD — Lecanemab in Early Alzheimers', status: 'Completed', start_date: '2019-03-10', enrollment: 1795})
MERGE (biogen)-[:IN_PIPELINE]->(bg_lecanemab)
MERGE (eisai)-[:IN_PIPELINE]->(bg_lecanemab)
MERGE (bg_lecanemab)-[:TARGETS]->(amyloid)
MERGE (bg_lecanemab)-[:TREATS]->(alzheimers)
MERGE (bg_lecanemab)-[:INVESTIGATED_IN]->(bg_leca_trial)
MERGE (bg_leca_trial)-[:HAS_PHASE]->(approved)
MERGE (bg_leca_trial)-[:FOR_DISEASE]->(alzheimers)

MERGE (bg_trem2:Drug {id: 'AL002', name: 'AL002', mechanism: 'TREM2 agonist antibody', administration: 'IV infusion', status: 'Active'})
MERGE (bg_trem2_trial:ClinicalTrial {nct_id: 'NCT04592874', title: 'AL002 in Frontotemporal Dementia', status: 'Recruiting', start_date: '2023-08-20', enrollment: 180})
MERGE (biogen)-[:IN_PIPELINE]->(bg_trem2)
MERGE (bg_trem2)-[:TARGETS]->(trem2)
MERGE (bg_trem2)-[:TREATS]->(alzheimers)
MERGE (bg_trem2)-[:INVESTIGATED_IN]->(bg_trem2_trial)
MERGE (bg_trem2_trial)-[:HAS_PHASE]->(phase2)
MERGE (bg_trem2_trial)-[:FOR_DISEASE]->(alzheimers)

// ============================================
// ALECTOR — TREM2 specialist biotech
// ============================================

MERGE (alec_al001:Drug {id: 'AL001', name: 'AL001', mechanism: 'TREM2 agonist antibody', administration: 'IV infusion', status: 'Active'})
MERGE (alec_trial1:ClinicalTrial {nct_id: 'NCT04592315', title: 'AL001 Phase 2 in Early Alzheimers', status: 'Active', start_date: '2022-11-10', enrollment: 285})
MERGE (alector)-[:IN_PIPELINE]->(alec_al001)
MERGE (alec_al001)-[:TARGETS]->(trem2)
MERGE (alec_al001)-[:TREATS]->(alzheimers)
MERGE (alec_al001)-[:INVESTIGATED_IN]->(alec_trial1)
MERGE (alec_trial1)-[:HAS_PHASE]->(phase2)
MERGE (alec_trial1)-[:FOR_DISEASE]->(alzheimers)

// ============================================
// DENALI — BBB platform, LRRK2 focus
// ============================================

MERGE (den_dnl151:Drug {id: 'DNL151', name: 'DNL151 (BIIB122)', mechanism: 'LRRK2 inhibitor', administration: 'Oral', status: 'Active'})
MERGE (den_trial1:ClinicalTrial {nct_id: 'NCT04551534', title: 'DNL151 in Parkinsons Disease', status: 'Active', start_date: '2023-06-20', enrollment: 600})
MERGE (denali)-[:IN_PIPELINE]->(den_dnl151)
MERGE (den_dnl151)-[:TARGETS]->(lrrk2)
MERGE (den_dnl151)-[:TREATS]->(parkinsons)
MERGE (den_dnl151)-[:INVESTIGATED_IN]->(den_trial1)
MERGE (den_trial1)-[:HAS_PHASE]->(phase2)
MERGE (den_trial1)-[:FOR_DISEASE]->(parkinsons)

// ============================================
// SECTION 2: PATENT INTELLIGENCE
// Company label replaces Owner for cross-domain connectivity
// ============================================

// --- Mechanisms ---
MERGE (baceInhibMech:Mechanism {name: 'BACE Inhibition', class: 'Small molecule'})
MERGE (antiInflammMech:Mechanism {name: 'Anti-inflammatory', class: 'Biologic'})
MERGE (immunomodMech:Mechanism {name: 'Immune modulation', class: 'Antibody'})
MERGE (tauAggMech:Mechanism {name: 'Tau aggregation inhibitor', class: 'Small molecule'})
MERGE (pd1Mech:Mechanism {name: 'PD-1/PD-L1 Checkpoint Inhibition', class: 'Antibody'})

// --- Inventors ---
MERGE (inv_smith:Inventor {name: 'Dr. Sarah Smith', expertise: 'Neuroscience'})
MERGE (inv_zhang:Inventor {name: 'Dr. Wei Zhang', expertise: 'Medicinal Chemistry'})
MERGE (inv_mueller:Inventor {name: 'Dr. Klaus Mueller', expertise: 'Immunology'})
MERGE (inv_patel:Inventor {name: 'Dr. Raj Patel', expertise: 'Structural Biology'})
MERGE (inv_nakamura:Inventor {name: 'Dr. Yuki Nakamura', expertise: 'Oncology'})

// --- Patent families ---
MERGE (fam1:Family {id: 'FAM-BACE-001', priority_date: '2022-03-15'})
MERGE (fam2:Family {id: 'FAM-TAU-001', priority_date: '2022-08-10'})
MERGE (fam3:Family {id: 'FAM-PD1-001', priority_date: '2021-05-20'})

// --- Patents ---
MERGE (pat1:Patent {id: 'US10123456', title: 'Novel BACE1 inhibitors for treatment of neurodegenerative diseases', filing_date: '2022-03-15', status: 'Active'})
MERGE (pat1)-[:HAS_OWNER]->(pfizer)
MERGE (pat1)-[:HAS_INVENTOR]->(inv_smith)
MERGE (pat1)-[:HAS_INVENTOR]->(inv_zhang)
MERGE (pat1)-[:TARGETS]->(bace1)
MERGE (pat1)-[:TREATS]->(alzheimers)
MERGE (pat1)-[:USES_MECHANISM]->(baceInhibMech)
MERGE (pat1)-[:BELONGS_TO]->(fam1)

MERGE (pat2:Patent {id: 'US10234567', title: 'Anti-inflammatory compounds for cognitive disorders', filing_date: '2023-01-20', status: 'Active'})
MERGE (pat2)-[:HAS_OWNER]->(pfizer)
MERGE (pat2)-[:HAS_INVENTOR]->(inv_smith)
MERGE (pat2)-[:TARGETS]->(trem2)
MERGE (pat2)-[:TREATS]->(alzheimers)
MERGE (pat2)-[:USES_MECHANISM]->(immunomodMech)

MERGE (pat3:Patent {id: 'EP3456789', title: 'Tau protein aggregation inhibitors', filing_date: '2022-08-10', status: 'Active'})
MERGE (pat3)-[:HAS_OWNER]->(roche)
MERGE (pat3)-[:HAS_INVENTOR]->(inv_mueller)
MERGE (pat3)-[:TARGETS]->(tau)
MERGE (pat3)-[:TREATS]->(alzheimers)
MERGE (pat3)-[:TREATS]->(parkinsons)
MERGE (pat3)-[:USES_MECHANISM]->(tauAggMech)
MERGE (pat3)-[:BELONGS_TO]->(fam2)

MERGE (pat4:Patent {id: 'WO2022123456', title: 'Beta-secretase inhibitors with enhanced selectivity', filing_date: '2022-06-01', status: 'Active'})
MERGE (pat4)-[:HAS_OWNER]->(roche)
MERGE (pat4)-[:HAS_INVENTOR]->(inv_patel)
MERGE (pat4)-[:TARGETS]->(bace1)
MERGE (pat4)-[:TREATS]->(alzheimers)
MERGE (pat4)-[:USES_MECHANISM]->(baceInhibMech)

MERGE (pat5:Patent {id: 'US10345678', title: 'TREM2 agonist antibodies for neurodegeneration', filing_date: '2023-03-10', status: 'Active'})
MERGE (pat5)-[:HAS_OWNER]->(biogen)
MERGE (pat5)-[:HAS_INVENTOR]->(inv_patel)
MERGE (pat5)-[:TARGETS]->(trem2)
MERGE (pat5)-[:TREATS]->(alzheimers)
MERGE (pat5)-[:USES_MECHANISM]->(immunomodMech)

MERGE (pat6:Patent {id: 'US11456789', title: 'PD-1 antibody variants with improved half-life', filing_date: '2021-05-20', status: 'Active'})
MERGE (pat6)-[:HAS_OWNER]->(merck)
MERGE (pat6)-[:HAS_INVENTOR]->(inv_nakamura)
MERGE (pat6)-[:TARGETS]->(pd1)
MERGE (pat6)-[:TREATS]->(nsclc)
MERGE (pat6)-[:USES_MECHANISM]->(pd1Mech)
MERGE (pat6)-[:BELONGS_TO]->(fam3)

MERGE (pat7:Patent {id: 'US11567890', title: 'Anti-PD-1 monoclonal antibody formulations', filing_date: '2021-08-15', status: 'Active'})
MERGE (pat7)-[:HAS_OWNER]->(bms)
MERGE (pat7)-[:HAS_INVENTOR]->(inv_nakamura)
MERGE (pat7)-[:TARGETS]->(pd1)
MERGE (pat7)-[:TREATS]->(nsclc)
MERGE (pat7)-[:USES_MECHANISM]->(pd1Mech)

// ============================================
// SECTION 3: PUBLICATION INTELLIGENCE
// Shares Gene, Protein, Disease nodes with pipeline
// ============================================

// --- Institutions ---
MERGE (inst_mit:Institution {name: 'MIT', type: 'Academic', country: 'US'})
MERGE (inst_stanford:Institution {name: 'Stanford University', type: 'Academic', country: 'US'})
MERGE (inst_ucl:Institution {name: 'University College London', type: 'Academic', country: 'UK'})
MERGE (inst_dzne:Institution {name: 'DZNE', type: 'Academic', country: 'DE'})
MERGE (inst_genentech:Institution {name: 'Genentech Research', type: 'Industry', country: 'US'})
MERGE (inst_biogen_res:Institution {name: 'Biogen Research', type: 'Industry', country: 'US'})

// --- Authors ---
MERGE (auth_chen:Author {name: 'Dr. Li Chen', h_index: 45, expertise: 'Neurogenetics'})
MERGE (auth_rodriguez:Author {name: 'Dr. Maria Rodriguez', h_index: 52, expertise: 'Immunology'})
MERGE (auth_tanaka:Author {name: 'Dr. Kenji Tanaka', h_index: 38, expertise: 'Structural Biology'})
MERGE (auth_schmidt:Author {name: 'Dr. Anna Schmidt', h_index: 41, expertise: 'Neuroscience'})
MERGE (auth_williams:Author {name: 'Dr. James Williams', h_index: 35, expertise: 'Genomics'})
MERGE (auth_kumar:Author {name: 'Dr. Priya Kumar', h_index: 29, expertise: 'Clinical Genetics'})

MERGE (auth_chen)-[:AFFILIATED_WITH]->(inst_mit)
MERGE (auth_rodriguez)-[:AFFILIATED_WITH]->(inst_stanford)
MERGE (auth_tanaka)-[:AFFILIATED_WITH]->(inst_genentech)
MERGE (auth_schmidt)-[:AFFILIATED_WITH]->(inst_dzne)
MERGE (auth_williams)-[:AFFILIATED_WITH]->(inst_ucl)
MERGE (auth_kumar)-[:AFFILIATED_WITH]->(inst_biogen_res)

// --- Journals ---
MERGE (j_nature:Journal {name: 'Nature', impact_factor: 49.9})
MERGE (j_cell:Journal {name: 'Cell', impact_factor: 41.6})
MERGE (j_natgenet:Journal {name: 'Nature Genetics', impact_factor: 31.7})
MERGE (j_neuron:Journal {name: 'Neuron', impact_factor: 16.2})

// --- SNPs ---
MERGE (snp_trem2:SNP {rsid: 'rs75932628', variant: 'R47H', clinical_significance: 'Pathogenic', allele_freq: 0.002})
MERGE (snp_apoe:SNP {rsid: 'rs429358', variant: 'ε4 allele', clinical_significance: 'Risk factor', allele_freq: 0.14})
MERGE (snp_trem2)-[:ASSOCIATED_WITH]->(trem2_gene)
MERGE (snp_apoe)-[:ASSOCIATED_WITH]->(apoe_gene)

// --- Keywords ---
MERGE (kw_neuroinflamm:Keyword {term: 'Neuroinflammation'})
MERGE (kw_microglia:Keyword {term: 'Microglia'})
MERGE (kw_geneticrisk:Keyword {term: 'Genetic Risk Factors'})
MERGE (kw_proteinagg:Keyword {term: 'Protein Aggregation'})
MERGE (kw_immunotherapy:Keyword {term: 'Immunotherapy'})
MERGE (kw_microglia)-[:IS_A]->(kw_neuroinflamm)
MERGE (kw_immunotherapy)-[:IS_A]->(kw_neuroinflamm)

// --- Publications ---
MERGE (pub1:Publication {pmid: 'PMID35123456', title: 'TREM2 variants confer risk for Alzheimers disease through microglial dysfunction', year: 2023, citations: 342})
MERGE (pub1)-[:PUBLISHED_IN]->(j_natgenet)
MERGE (pub1)-[:HAS_AUTHOR]->(auth_chen)
MERGE (pub1)-[:HAS_AUTHOR]->(auth_rodriguez)
MERGE (pub1)-[:HAS_KEYWORD]->(kw_neuroinflamm)
MERGE (pub1)-[:HAS_KEYWORD]->(kw_microglia)
MERGE (pub1)-[:HAS_KEYWORD]->(kw_geneticrisk)
MERGE (pub1)-[:MENTIONS]->(trem2_gene)
MERGE (pub1)-[:MENTIONS]->(alzheimers)
MERGE (pub1)-[:MENTIONS_VARIANT]->(snp_trem2)

MERGE (pub2:Publication {pmid: 'PMID35234567', title: 'APOE4: The most significant genetic risk factor for late-onset Alzheimers', year: 2023, citations: 589})
MERGE (pub2)-[:PUBLISHED_IN]->(j_neuron)
MERGE (pub2)-[:HAS_AUTHOR]->(auth_williams)
MERGE (pub2)-[:HAS_KEYWORD]->(kw_geneticrisk)
MERGE (pub2)-[:MENTIONS]->(apoe_gene)
MERGE (pub2)-[:MENTIONS]->(alzheimers)
MERGE (pub2)-[:MENTIONS_VARIANT]->(snp_apoe)
MERGE (pub2)-[:CITES]->(pub1)

MERGE (pub3:Publication {pmid: 'PMID35345678', title: 'Therapeutic targeting of TREM2 in neurodegenerative diseases', year: 2024, citations: 127})
MERGE (pub3)-[:PUBLISHED_IN]->(j_cell)
MERGE (pub3)-[:HAS_AUTHOR]->(auth_tanaka)
MERGE (pub3)-[:HAS_AUTHOR]->(auth_rodriguez)
MERGE (pub3)-[:HAS_KEYWORD]->(kw_immunotherapy)
MERGE (pub3)-[:HAS_KEYWORD]->(kw_microglia)
MERGE (pub3)-[:MENTIONS]->(trem2_gene)
MERGE (pub3)-[:MENTIONS]->(alzheimers)
MERGE (pub3)-[:MENTIONS]->(parkinsons)
MERGE (pub3)-[:CITES]->(pub1)

MERGE (pub4:Publication {pmid: 'PMID35456789', title: 'Integrated genomics reveals novel Alzheimers disease susceptibility loci', year: 2024, citations: 234})
MERGE (pub4)-[:PUBLISHED_IN]->(j_nature)
MERGE (pub4)-[:HAS_AUTHOR]->(auth_schmidt)
MERGE (pub4)-[:HAS_AUTHOR]->(auth_kumar)
MERGE (pub4)-[:HAS_AUTHOR]->(auth_chen)
MERGE (pub4)-[:HAS_KEYWORD]->(kw_geneticrisk)
MERGE (pub4)-[:MENTIONS]->(trem2_gene)
MERGE (pub4)-[:MENTIONS]->(apoe_gene)
MERGE (pub4)-[:MENTIONS]->(alzheimers)

MERGE (pub5:Publication {pmid: 'PMID35567890', title: 'BACE1 inhibitor resistance mechanisms in Alzheimers models', year: 2023, citations: 178})
MERGE (pub5)-[:PUBLISHED_IN]->(j_neuron)
MERGE (pub5)-[:HAS_AUTHOR]->(auth_kumar)
MERGE (pub5)-[:HAS_KEYWORD]->(kw_proteinagg)
MERGE (pub5)-[:MENTIONS]->(bace1_gene)
MERGE (pub5)-[:MENTIONS]->(mapt_gene)
MERGE (pub5)-[:MENTIONS]->(alzheimers)

MERGE (pub6:Publication {pmid: 'PMID35678901', title: 'Clinical validation of TREM2 R47H variant in diverse populations', year: 2024, citations: 95})
MERGE (pub6)-[:PUBLISHED_IN]->(j_natgenet)
MERGE (pub6)-[:HAS_AUTHOR]->(auth_tanaka)
MERGE (pub6)-[:HAS_AUTHOR]->(auth_williams)
MERGE (pub6)-[:HAS_AUTHOR]->(auth_schmidt)
MERGE (pub6)-[:HAS_KEYWORD]->(kw_geneticrisk)
MERGE (pub6)-[:MENTIONS]->(trem2_gene)
MERGE (pub6)-[:MENTIONS]->(alzheimers)
MERGE (pub6)-[:MENTIONS_VARIANT]->(snp_trem2)
MERGE (pub6)-[:CITES]->(pub1)
MERGE (pub6)-[:CITES]->(pub3)

// ============================================
// CROSS-DOMAIN LINKS
// Patent → Publication citations
// ============================================

MERGE (pat1)-[:CITES]->(pub5)
MERGE (pat4)-[:CITES]->(pub5)
MERGE (pat2)-[:CITES]->(pub1)
MERGE (pat5)-[:CITES]->(pub1)
MERGE (pat5)-[:CITES]->(pub3)

// ============================================
// SECTION 4: GLP-1 / METABOLIC PIPELINE
// Novo Nordisk vs Eli Lilly — the obesity race
// Includes next-gen oral and multi-agonist drugs
// ============================================

// --- Novo Nordisk ---
MERGE (novonordisk:Company {name: 'Novo Nordisk A/S', country: 'DK', market_cap: 555000000000, focus: 'Diabetes, Obesity, Cardiovascular'})

// --- GLP-1 target proteins ---
MERGE (glp1r:Protein {name: 'GLP-1R', uniprot: 'P43220', function: 'Glucagon-like peptide-1 receptor', type: 'Receptor'})
MERGE (gipr:Protein {name: 'GIPR', uniprot: 'P48546', function: 'Glucose-dependent insulinotropic polypeptide receptor', type: 'Receptor'})
MERGE (gcgr:Protein {name: 'GCGR', uniprot: 'P47871', function: 'Glucagon receptor', type: 'Receptor'})

// --- GLP-1 target genes ---
MERGE (glp1r_gene:Gene {symbol: 'GLP1R', name: 'Glucagon-like peptide 1 receptor', chromosome: '6'})
MERGE (gipr_gene:Gene {symbol: 'GIPR', name: 'Gastric inhibitory polypeptide receptor', chromosome: '19'})
MERGE (gcg_gene:Gene {symbol: 'GCG', name: 'Glucagon / GLP-1 precursor', chromosome: '2'})

MERGE (glp1r_gene)-[:CODES_FOR]->(glp1r)
MERGE (gipr_gene)-[:CODES_FOR]->(gipr)
MERGE (gcg_gene)-[:CODES_FOR]->(gcgr)

// --- Metabolic diseases ---
MERGE (t2d:Disease {name: 'Type 2 Diabetes', icd10: 'E11', prevalence: '37M US patients', market_size: '50B USD'})
MERGE (obesity:Disease {name: 'Obesity', icd10: 'E66', prevalence: '100M US adults', market_size: '20B USD'})

// ============================================
// NOVO NORDISK PIPELINE
// ============================================

// Liraglutide — first-generation GLP-1 (Victoza / Saxenda)
MERGE (nn_lira:Drug {id: 'LIRAGLUTIDE', name: 'Liraglutide (Victoza / Saxenda)', mechanism: 'GLP-1R Agonist', administration: 'Subcutaneous', status: 'Approved'})
MERGE (nn_lira_trial:ClinicalTrial {nct_id: 'NCT01179048', title: 'LEAD-6 — Liraglutide vs Exenatide in Type 2 Diabetes', status: 'Completed', start_date: '2008-03-01', enrollment: 464})
MERGE (novonordisk)-[:IN_PIPELINE]->(nn_lira)
MERGE (nn_lira)-[:TARGETS]->(glp1r)
MERGE (nn_lira)-[:TREATS]->(t2d)
MERGE (nn_lira)-[:TREATS]->(obesity)
MERGE (nn_lira)-[:INVESTIGATED_IN]->(nn_lira_trial)
MERGE (nn_lira_trial)-[:HAS_PHASE]->(approved)
MERGE (nn_lira_trial)-[:FOR_DISEASE]->(t2d)

// Semaglutide — flagship GLP-1 (Ozempic for T2D / Wegovy for obesity)
MERGE (nn_sema:Drug {id: 'SEMAGLUTIDE', name: 'Semaglutide (Ozempic / Wegovy)', mechanism: 'GLP-1R Agonist', administration: 'Subcutaneous', status: 'Approved'})
MERGE (nn_sema_trial_t2d:ClinicalTrial {nct_id: 'NCT01930188', title: 'SUSTAIN 1 — Semaglutide in Type 2 Diabetes', status: 'Completed', start_date: '2014-01-01', enrollment: 388})
MERGE (nn_sema_trial_ob:ClinicalTrial {nct_id: 'NCT03548935', title: 'STEP 1 — Semaglutide 2.4 mg in Obesity', status: 'Completed', start_date: '2018-10-01', enrollment: 1961})
MERGE (novonordisk)-[:IN_PIPELINE]->(nn_sema)
MERGE (nn_sema)-[:TARGETS]->(glp1r)
MERGE (nn_sema)-[:TREATS]->(t2d)
MERGE (nn_sema)-[:TREATS]->(obesity)
MERGE (nn_sema)-[:INVESTIGATED_IN]->(nn_sema_trial_t2d)
MERGE (nn_sema_trial_t2d)-[:HAS_PHASE]->(approved)
MERGE (nn_sema_trial_t2d)-[:FOR_DISEASE]->(t2d)
MERGE (nn_sema)-[:INVESTIGATED_IN]->(nn_sema_trial_ob)
MERGE (nn_sema_trial_ob)-[:HAS_PHASE]->(approved)
MERGE (nn_sema_trial_ob)-[:FOR_DISEASE]->(obesity)

// CagriSema — next-gen amylin/GLP-1 combination (Phase 3)
MERGE (nn_cagri:Drug {id: 'CAGRISEMA', name: 'CagriSema (Cagrilintide + Semaglutide)', mechanism: 'Amylin / GLP-1R Combination', administration: 'Subcutaneous', status: 'Active'})
MERGE (nn_cagri_trial:ClinicalTrial {nct_id: 'NCT05552989', title: 'REDEFINE 1 — CagriSema in Obesity', status: 'Active', start_date: '2023-01-15', enrollment: 3400})
MERGE (novonordisk)-[:IN_PIPELINE]->(nn_cagri)
MERGE (nn_cagri)-[:TARGETS]->(glp1r)
MERGE (nn_cagri)-[:TREATS]->(obesity)
MERGE (nn_cagri)-[:INVESTIGATED_IN]->(nn_cagri_trial)
MERGE (nn_cagri_trial)-[:HAS_PHASE]->(phase3)
MERGE (nn_cagri_trial)-[:FOR_DISEASE]->(obesity)

// ============================================
// ELI LILLY — GLP-1 EXPANSION
// ============================================

// Tirzepatide — GIP/GLP-1 dual agonist (Mounjaro for T2D / Zepbound for obesity)
MERGE (lilly_tirze:Drug {id: 'TIRZEPATIDE', name: 'Tirzepatide (Mounjaro / Zepbound)', mechanism: 'GLP-1R / GIPR Dual Agonist', administration: 'Subcutaneous', status: 'Approved'})
MERGE (lilly_tirze_trial_t2d:ClinicalTrial {nct_id: 'NCT03954834', title: 'SURPASS-2 — Tirzepatide vs Semaglutide in Type 2 Diabetes', status: 'Completed', start_date: '2019-12-01', enrollment: 1879})
MERGE (lilly_tirze_trial_ob:ClinicalTrial {nct_id: 'NCT04184622', title: 'SURMOUNT-1 — Tirzepatide in Obesity', status: 'Completed', start_date: '2020-12-01', enrollment: 2539})
MERGE (lilly)-[:IN_PIPELINE]->(lilly_tirze)
MERGE (lilly_tirze)-[:TARGETS]->(glp1r)
MERGE (lilly_tirze)-[:TARGETS]->(gipr)
MERGE (lilly_tirze)-[:TREATS]->(t2d)
MERGE (lilly_tirze)-[:TREATS]->(obesity)
MERGE (lilly_tirze)-[:INVESTIGATED_IN]->(lilly_tirze_trial_t2d)
MERGE (lilly_tirze_trial_t2d)-[:HAS_PHASE]->(approved)
MERGE (lilly_tirze_trial_t2d)-[:FOR_DISEASE]->(t2d)
MERGE (lilly_tirze)-[:INVESTIGATED_IN]->(lilly_tirze_trial_ob)
MERGE (lilly_tirze_trial_ob)-[:HAS_PHASE]->(approved)
MERGE (lilly_tirze_trial_ob)-[:FOR_DISEASE]->(obesity)

// Orforglipron — oral small-molecule GLP-1R agonist (Phase 3, differentiated by oral delivery)
MERGE (lilly_orfor:Drug {id: 'ORFORGLIPRON', name: 'Orforglipron', mechanism: 'Oral GLP-1R Agonist', administration: 'Oral', status: 'Active'})
MERGE (lilly_orfor_trial_t2d:ClinicalTrial {nct_id: 'NCT05048719', title: 'ATTAIN-1 — Orforglipron in Type 2 Diabetes', status: 'Completed', start_date: '2021-09-01', enrollment: 559})
MERGE (lilly_orfor_trial_ob:ClinicalTrial {nct_id: 'NCT05394519', title: 'ATTAIN-3 — Orforglipron vs Semaglutide in Obesity', status: 'Active', start_date: '2022-04-01', enrollment: 2250})
MERGE (lilly)-[:IN_PIPELINE]->(lilly_orfor)
MERGE (lilly_orfor)-[:TARGETS]->(glp1r)
MERGE (lilly_orfor)-[:TREATS]->(t2d)
MERGE (lilly_orfor)-[:TREATS]->(obesity)
MERGE (lilly_orfor)-[:INVESTIGATED_IN]->(lilly_orfor_trial_t2d)
MERGE (lilly_orfor_trial_t2d)-[:HAS_PHASE]->(phase3)
MERGE (lilly_orfor_trial_t2d)-[:FOR_DISEASE]->(t2d)
MERGE (lilly_orfor)-[:INVESTIGATED_IN]->(lilly_orfor_trial_ob)
MERGE (lilly_orfor_trial_ob)-[:HAS_PHASE]->(phase3)
MERGE (lilly_orfor_trial_ob)-[:FOR_DISEASE]->(obesity)

// Retatrutide — GLP-1R/GIP/glucagon triple agonist (Phase 3, next-generation pipeline)
MERGE (lilly_reta:Drug {id: 'RETATRUTIDE', name: 'Retatrutide', mechanism: 'GLP-1R / GIP / Glucagon Triple Agonist', administration: 'Subcutaneous', status: 'Active'})
MERGE (lilly_reta_trial:ClinicalTrial {nct_id: 'NCT05785390', title: 'TRIUMPH-1 — Retatrutide in Obesity', status: 'Active', start_date: '2023-05-01', enrollment: 2100})
MERGE (lilly)-[:IN_PIPELINE]->(lilly_reta)
MERGE (lilly_reta)-[:TARGETS]->(glp1r)
MERGE (lilly_reta)-[:TARGETS]->(gipr)
MERGE (lilly_reta)-[:TARGETS]->(gcgr)
MERGE (lilly_reta)-[:TREATS]->(obesity)
MERGE (lilly_reta)-[:INVESTIGATED_IN]->(lilly_reta_trial)
MERGE (lilly_reta_trial)-[:HAS_PHASE]->(phase3)
MERGE (lilly_reta_trial)-[:FOR_DISEASE]->(obesity)

// ============================================
// GLP-1 PATENT LAYER
// ============================================

MERGE (glp1Mech:Mechanism {name: 'GLP-1R Agonism', class: 'Peptide / Small molecule'})
MERGE (dualAgonistMech:Mechanism {name: 'GIP/GLP-1 Dual Agonism', class: 'Peptide'})
MERGE (tripleAgonistMech:Mechanism {name: 'GLP-1/GIP/Glucagon Triple Agonism', class: 'Peptide'})

MERGE (inv_hansen:Inventor {name: 'Dr. Lotte Hansen', expertise: 'Peptide Chemistry'})
MERGE (inv_bhatt:Inventor {name: 'Dr. Deepak Bhatt', expertise: 'Cardiovascular Medicine'})
MERGE (inv_tschop:Inventor {name: 'Dr. Matthias Tschop', expertise: 'Metabolic Biology'})

MERGE (pat_sema:Patent {id: 'US9458220', title: 'Semaglutide GLP-1 receptor agonist derivatives', filing_date: '2013-06-14', status: 'Active'})
MERGE (pat_sema)-[:HAS_OWNER]->(novonordisk)
MERGE (pat_sema)-[:HAS_INVENTOR]->(inv_hansen)
MERGE (pat_sema)-[:TARGETS]->(glp1r)
MERGE (pat_sema)-[:TREATS]->(t2d)
MERGE (pat_sema)-[:TREATS]->(obesity)
MERGE (pat_sema)-[:USES_MECHANISM]->(glp1Mech)

MERGE (pat_tirze:Patent {id: 'US10851157', title: 'Novel GIP/GLP-1 co-agonist peptides for diabetes and obesity', filing_date: '2016-03-10', status: 'Active'})
MERGE (pat_tirze)-[:HAS_OWNER]->(lilly)
MERGE (pat_tirze)-[:HAS_INVENTOR]->(inv_tschop)
MERGE (pat_tirze)-[:TARGETS]->(gipr)
MERGE (pat_tirze)-[:TARGETS]->(glp1r)
MERGE (pat_tirze)-[:TREATS]->(t2d)
MERGE (pat_tirze)-[:TREATS]->(obesity)
MERGE (pat_tirze)-[:USES_MECHANISM]->(dualAgonistMech)

MERGE (pat_reta:Patent {id: 'US11542309', title: 'Triple receptor agonist compounds targeting GLP-1, GIP and glucagon receptors', filing_date: '2020-08-21', status: 'Active'})
MERGE (pat_reta)-[:HAS_OWNER]->(lilly)
MERGE (pat_reta)-[:HAS_INVENTOR]->(inv_tschop)
MERGE (pat_reta)-[:TARGETS]->(glp1r)
MERGE (pat_reta)-[:TARGETS]->(gipr)
MERGE (pat_reta)-[:TARGETS]->(gcgr)
MERGE (pat_reta)-[:TREATS]->(obesity)
MERGE (pat_reta)-[:USES_MECHANISM]->(tripleAgonistMech)

MERGE (pat_orfor:Patent {id: 'US10988506', title: 'Non-peptide oral GLP-1 receptor agonist small molecules', filing_date: '2019-11-05', status: 'Active'})
MERGE (pat_orfor)-[:HAS_OWNER]->(lilly)
MERGE (pat_orfor)-[:HAS_INVENTOR]->(inv_bhatt)
MERGE (pat_orfor)-[:TARGETS]->(glp1r)
MERGE (pat_orfor)-[:TREATS]->(t2d)
MERGE (pat_orfor)-[:TREATS]->(obesity)
MERGE (pat_orfor)-[:USES_MECHANISM]->(glp1Mech)

// ============================================
// GLP-1 PUBLICATION LAYER
// ============================================

MERGE (inst_nidd:Institution {name: 'Novo Nordisk Research', type: 'Industry', country: 'DK'})
MERGE (inst_lilly_res:Institution {name: 'Eli Lilly Research Labs', type: 'Industry', country: 'US'})
MERGE (inst_helmholtz:Institution {name: 'Helmholtz Diabetes Center', type: 'Academic', country: 'DE'})

MERGE (auth_wilding:Author {name: 'Dr. John Wilding', h_index: 67, expertise: 'Metabolic Medicine'})
MERGE (auth_jastreboff:Author {name: 'Dr. Ania Jastreboff', expertise: 'Obesity Medicine', h_index: 42})
MERGE (auth_frías:Author {name: 'Dr. Juan Frías', h_index: 55, expertise: 'Diabetes / Endocrinology'})
MERGE (auth_tschop_pub:Author {name: 'Dr. Matthias Tschop', h_index: 89, expertise: 'Metabolic Biology'})

MERGE (auth_wilding)-[:AFFILIATED_WITH]->(inst_ucl)
MERGE (auth_jastreboff)-[:AFFILIATED_WITH]->(inst_lilly_res)
MERGE (auth_frías)-[:AFFILIATED_WITH]->(inst_lilly_res)
MERGE (auth_tschop_pub)-[:AFFILIATED_WITH]->(inst_helmholtz)

MERGE (j_nejm:Journal {name: 'New England Journal of Medicine', impact_factor: 96.2})
MERGE (j_lancet:Journal {name: 'The Lancet', impact_factor: 98.4})

MERGE (kw_glp1:Keyword {term: 'GLP-1 Receptor Agonist'})
MERGE (kw_obesity:Keyword {term: 'Obesity Pharmacotherapy'})
MERGE (kw_incretin:Keyword {term: 'Incretin Therapy'})
MERGE (kw_weightloss:Keyword {term: 'Weight Loss'})
MERGE (kw_obesity)-[:IS_A]->(kw_weightloss)
MERGE (kw_glp1)-[:IS_A]->(kw_incretin)

// STEP 1 — landmark semaglutide obesity trial publication
MERGE (pub_step1:Publication {pmid: 'PMID33567185', title: 'Once-Weekly Semaglutide in Adults with Overweight or Obesity', year: 2021, citations: 4820})
MERGE (pub_step1)-[:PUBLISHED_IN]->(j_nejm)
MERGE (pub_step1)-[:HAS_AUTHOR]->(auth_wilding)
MERGE (pub_step1)-[:HAS_KEYWORD]->(kw_glp1)
MERGE (pub_step1)-[:HAS_KEYWORD]->(kw_obesity)
MERGE (pub_step1)-[:MENTIONS]->(glp1r_gene)
MERGE (pub_step1)-[:MENTIONS]->(obesity)

// SURMOUNT-1 — landmark tirzepatide obesity trial publication
MERGE (pub_surm1:Publication {pmid: 'PMID36219213', title: 'Tirzepatide Once Weekly for the Treatment of Obesity', year: 2022, citations: 3150})
MERGE (pub_surm1)-[:PUBLISHED_IN]->(j_nejm)
MERGE (pub_surm1)-[:HAS_AUTHOR]->(auth_jastreboff)
MERGE (pub_surm1)-[:HAS_KEYWORD]->(kw_glp1)
MERGE (pub_surm1)-[:HAS_KEYWORD]->(kw_obesity)
MERGE (pub_surm1)-[:MENTIONS]->(glp1r_gene)
MERGE (pub_surm1)-[:MENTIONS]->(gipr_gene)
MERGE (pub_surm1)-[:MENTIONS]->(obesity)
MERGE (pub_surm1)-[:CITES]->(pub_step1)

// SURPASS-2 — head-to-head tirzepatide vs semaglutide in T2D
MERGE (pub_surp2:Publication {pmid: 'PMID34170647', title: 'Tirzepatide versus Semaglutide Once Weekly in Patients with Type 2 Diabetes', year: 2021, citations: 2680})
MERGE (pub_surp2)-[:PUBLISHED_IN]->(j_nejm)
MERGE (pub_surp2)-[:HAS_AUTHOR]->(auth_frías)
MERGE (pub_surp2)-[:HAS_KEYWORD]->(kw_incretin)
MERGE (pub_surp2)-[:MENTIONS]->(glp1r_gene)
MERGE (pub_surp2)-[:MENTIONS]->(gipr_gene)
MERGE (pub_surp2)-[:MENTIONS]->(t2d)

// Multi-agonist review — triple agonist science
MERGE (pub_triple:Publication {pmid: 'PMID35609402', title: 'Triple hormone receptor agonism as a treatment paradigm for obesity', year: 2022, citations: 890})
MERGE (pub_triple)-[:PUBLISHED_IN]->(j_cell)
MERGE (pub_triple)-[:HAS_AUTHOR]->(auth_tschop_pub)
MERGE (pub_triple)-[:HAS_KEYWORD]->(kw_obesity)
MERGE (pub_triple)-[:HAS_KEYWORD]->(kw_incretin)
MERGE (pub_triple)-[:MENTIONS]->(glp1r_gene)
MERGE (pub_triple)-[:MENTIONS]->(gipr_gene)
MERGE (pub_triple)-[:MENTIONS]->(gcg_gene)
MERGE (pub_triple)-[:MENTIONS]->(obesity)
MERGE (pub_triple)-[:MENTIONS]->(t2d)
MERGE (pub_triple)-[:CITES]->(pub_surm1)
MERGE (pub_triple)-[:CITES]->(pub_step1)

// ============================================
// GLP-1 CROSS-DOMAIN LINKS
// ============================================

MERGE (pat_sema)-[:CITES]->(pub_step1)
MERGE (pat_tirze)-[:CITES]->(pub_surp2)
MERGE (pat_reta)-[:CITES]->(pub_triple)
MERGE (pat_reta)-[:CITES]->(pub_surm1)
