extends Node
const human_names = [
	"Goddard","Beem","Haldor","Gingon","Disdus","Harrion","Henrietta","Dandelion",
	"Maximus","Paulo","Leo","Leonard","Beth","Morchael","Mordechai","Rigby","Finn",
	"Hilda","Pondo","Baseem","Lombo","Baderdus","Philleus","Philoctetes","Archander",
	"Darius","Aeon","Godrick",""
]

const territory_names = [
	"Nargathrond", "Gondolin", "Prause", "Merz", "Vetz", "Haramondo", "Gorgusai",
	"Tembilton", "Dorthonion", "Anbadan", "Alamaren", ""
	]

const fountain_nymph_names = [
	"Bubbles","Turbia","Splish","Splash","Wetbottom","Sploosh","Pam","Diedra",
	"Baikal","Daphne","Nomia","Dryadia","Nadia","Syrinx","Mythne","Minthe","Arethusa",
	"Callirhoe", "Ababrea", "Achelois", "Acrea", "Aeglea", "Aganippe", "Alicone",
	"Alexirrhoe", "Anippe", "Anthedon", "Anippe", "Appias", "Apis", "Harpina", 
	"Heiromneme","Iasis", "Argya", "Batea", "Bolbe", "Borysthenes", "Caliadne",
	"Callphaea", "Cassotis", "Cassotia", "Ceto", "Chalcis", "Charybdis", "Chelone",
	"Chione", "Chlidanope", "Cleocharia", "Cleone", "Comaetho", "Combe", "Corcyra",
	"Crateis", "Corycia", "Creusa", "Crocale", "Cyane", "Cyllene", "Daulis",
	"Deino", "Diogenia", "Diopatra", "Drosera", "Egeria", "Euboea", "Eunoe",
	"Eurryoe", "Euryanassa", "Eurythemista", "Iasis", "Ionides", "Ismene", 
	"Ismenis", "Jutarna", "Krenaiai", "Larunda", "Lilaea", "Limnades", "Liriope",
	"Maera", "Maliya", "Melania", "Melanethea", "Melite", "Memphis", "Menippe",
	"Messeis", "Metope", "Minthe", "Moria", "Mycene", "Zeuxippe", "Xanthe",
	"Tiasa", "Thyia", "Thronia", "Thisbe", "Thespia", "Themisto","Thebe",
	"Telephassa", "Tangra", "Synallaxis", "Styx", "Stropia", "Spercheides",
	"Sinope", "Salmacis", "Salamis", "Rhodos", "Rhodope", "Rhinemaidens",
	"Prosymna", "Pronoe", "Praxithea", "Polyxo", "Plataea", "Pitanae",
	"Phoenissa", "Philyra", "Philodice", "Periobea", "Pegasides", "Pegaea",
	"Pasithea", "Pallas", "Orseis", "Ornea", "Ocyrrhe", "Nicaea", "Nemea" 
]

const gnome_names = [
	"Baserdash","Gumdropos","Kallero","Abracadabrus","Frodo","Samwise","Merridock",
	"Perrigrin", "Bolderbum", "Bingbam", "Papi", "Dummpy", "Trompidoo", "Bergmin",
	 "Manikin", "Kobel", "Kobokom", "Mormos", "Beepideep", "Noldo", "Melgin", "Elgin",
	"Cogsworth", "Tomte", "Gernumbli", "Numbum", "Nibblebits", "Bramplebum",
	"Tata", "Lala", "Popomomo",
]

const fey_names = [
	"Adelina", "Anya", "Aurora", "Celeste", "Cover", "Elvina", "Faye", "Flora",
	"Lilac", "Posey", "Peoney", "Rose", "Lily", "Leaf", "Maeve", "Perri", "Willow",
	"Alastor", "Bran", "Faelan", "Fintan", "Flynn", "Jude", "Oberon", "Titania",
	"Puck", "Ren", "Rowan", "Alette", "Fayette", "Cosmo", "Julia", "Morgan",
	"Nova", "Peri", "Raine", "Verine", "Poliopse", "Dandelion", "Nimbus","Nadia",
	"Springshine", ""
	
]

const dryad_names = [
	"Atlantaea", "Pheobe", "Chryseopeia", "Dryope", "Erato", "Eurydice", "Phigalia",
	"Tithorea", "Frixus", "Melissa", "Erato", "Quercus", "Ulmus", "Betula", "Sequoia",
	"Adoxa", "Sambucus", "Viburum", "Anacadia", "Mangifera", "Pistacia", "Pachypodia",
	"Harmsi", "Kalopanax", "Alnus", "Carpinus", "Corylus", "Jacardana", "Catalpa",
	"Tabebuia", "Celtis", "Hackberry", "Arni", "Apo", "Bequa", "Brexiella",
	"Cassine", "Catha", "Cheilo", "Denhamia", "Dendron", "Euon", "Petalum", "Gyminda",
	"Sporia", "Hart", "Hayden", "Cornus", "Garjan", "Shorea", "Diospyros",
	"Arbutus", "Acacia", "Bauhinia", "Caeselopia", "Treebeard", "Fabacaea",
	"Arbutus", "" 
]
