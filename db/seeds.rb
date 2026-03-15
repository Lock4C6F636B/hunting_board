puts "Clearing data..."
Hunt.destroy_all
Hunter.destroy_all
Monster.destroy_all
 
ActiveRecord::Base.connection.execute("ALTER TABLE hunts AUTO_INCREMENT = 1")
ActiveRecord::Base.connection.execute("ALTER TABLE hunters AUTO_INCREMENT = 1")
ActiveRecord::Base.connection.execute("ALTER TABLE monsters AUTO_INCREMENT = 1")
 
def attach_image(record, filename)
  path = Rails.root.join("db/seed_images/#{filename}")
  return unless File.exist?(path)
  record.portrait.attach(
    io: File.open(path),
    filename: filename,
    content_type: "image/png"
  )
end
 

puts "Creating hunters..."
h1 = Hunter.create!(name: "Geralt of Rivia", rank: "A", profession: "Witcher", origin: "Rivia", skills: "Silver sword, Signs, Alchemy, Witcher senses", description: "Legendary witcher of the Wolf School. White hair, no emotions, lots of problems.")
attach_image(h1, "geralt.png")
 
h2 = Hunter.create!(name: "Y'shtola Rhul", rank: "S", profession: "Conjurer", origin: "Sharlayan", skills: "Flow, Stone, Succor, True Magic", description: "Sharlayan scholar and powerful mage. Do not underestimate her because she is small.")
attach_image(h2, "yshtola.png")
 
h3 = Hunter.create!(name: "Mononoke Hunter", rank: "C", profession: "Exorcist", origin: "Edo, Japan", skills: "Medicine scroll, Form revelation, Mononoke binding", description: "Wandering medicine seller. Hunts mononoke by revealing truth, form and reason.")
 
h4 = Hunter.create!(name: "Athena", rank: "SSS", profession: "Goddess", origin: "Olympus", skills: "Divine wisdom, Combat strategy, Spear mastery, Aegis shield", description: "Goddess of wisdom and warfare. Has never lost a battle she planned herself.")
attach_image(h4, "athena.png")
 
h5 = Hunter.create!(name: "Sakata Kintoki", rank: "A", profession: "Warrior", origin: "Kyoto, Japan", skills: "Superhuman strength, Axe combat, Demon binding, Sake resistance", description: "One of Minamoto no Raiko's Four Heavenly Kings. Instrumental in the defeat of Shuten-doji. Suspiciously good hair.")
attach_image(h5, "kintoki.png")

h6 = Hunter.create!(name: "Clive Rosfield", rank: "SS", profession: "Dominant", origin: "Rosaria", skills: "Ifrit's flame, Eikon abilities, Sword mastery, Phoenix blessing", description: "First Shield of Rosaria turned wielder of multiple Eikon powers. Carries the weight of the world literally.")
attach_image(h6, "clive.png")
 
h7 = Hunter.create!(name: "Ada Wong", rank: "B", profession: "Operative", origin: "Unknown", skills: "Grappling hook, Bioweapon analysis, Infiltration, Crossbow", description: "Works for no one and everyone simultaneously. Always has her own agenda. Always three steps ahead.")
attach_image(h7, "ada.png")
 
h8 = Hunter.create!(name: "Takiyasha-hime", rank: "A", profession: "Dark Sorceress", origin: "Soma, Japan", skills: "Skeleton summoning, Dark incantations, Toad magic, Rebel army command", description: "Daughter of Taira no Masakado. Uses forbidden arts to avenge her father. The line between hunter and hunted is thin here.")
attach_image(h8, "takiyasha_hime.png")
 
h9 = Hunter.create!(name: "Cecil Harvey", rank: "S", profession: "Paladin", origin: "Baron", skills: "Holy sword, Dark wave, Light barriers, Cover", description: "Former Dark Knight who chose the path of light. One of the few people who has literally fought the moon.")
attach_image(h9, "cecil.png")

h10 = Hunter.create!(name: "Bayonetta", rank: "SSS", profession: "Umbra Witch", origin: "Vigrid", skills: "Bullet arts, Witch Time, Climax summons, Hair weapons", description: "Last of the Umbra Witches. Hunts angels for sport. Has never broken a sweat. Has never lost a shoe.")
attach_image(h10, "bayonetta.png")
 
h11 = Hunter.create!(name: "Abraham Van Helsing", rank: "B", profession: "Professor", origin: "Amsterdam", skills: "Vampire lore, Garlic, Silver, Stake and hammer, Hypnosis", description: "Doctor, lawyer, philosopher and the foremost authority on vampires in the world. Old but absolutely does not quit.")
attach_image(h11, "abraham.png")
 
h12 = Hunter.create!(name: "Sakata Gintoki", rank: "S", profession: "Samurai", origin: "Edo, Japan", skills: "Bokuto mastery, Lake Toya strength, Yorozuya contracts, Eating too much parfait", description: "The White Yaksha. Former samurai of the Joui war turned odd jobs man. Lazy until he isn't, then everyone regrets it.")
attach_image(h12, "gintoki.png")
 
h13 = Hunter.create!(name: "Noctis Lucis Caelum", rank: "SS", profession: "Summoner", origin: "Lucis", skills: "Phantom weapons, Armiger arsenal, Ring of the Lucii, Royal arms", description: "Crown prince of Lucis. Can wield the power of kings and summon the weapons of his ancestors. Chosen by the Crystal. Terrible at waking up on time.")
attach_image(h13, "noctis.png")
 
h14 = Hunter.create!(name: "Sun Wukong", rank: "SSS", profession: "Great Sage Equal to Heaven", origin: "Flower Fruit Mountain", skills: "72 transformations, Staff of golden clouds, Cloud somersault, Immortality", description: "Born from stone, achieved immortality through sheer stubbornness. Caused havoc in heaven, was imprisoned under a mountain for 500 years, and still came out ahead. The staff weighs 13,500 jin.")
attach_image(h14, "sun_wu_kong.png")
 

puts "Creating monsters..."
# Witcher
m1 = Monster.create!(name: "Drowner", rank: "F", race: "Necrophage", origin: "Riverbanks and coasts", skills: "Claw swipe, Group ambush, Waterbreathing", description: "Reanimated corpse of a drowned person. Dangerous only in groups or to the unprepared.")
 
m2 = Monster.create!(name: "Foglet", rank: "D", race: "Relict", origin: "Swamps and marshes", skills: "Fog generation, Illusion clones, Slash attack", description: "Creates thick fog and uses clones to confuse prey. Irritating rather than truly dangerous.")
 
m3 = Monster.create!(name: "Bruxa", rank: "A", race: "Vampire", origin: "Unknown", skills: "Shriek attack, Bat swarm, Regeneration, Human disguise", description: "Powerful higher vampire capable of taking human form. Far more dangerous than common vampires.")
attach_image(m3, "bruxa.png")
 
m4 = Monster.create!(name: "Striga", rank: "A", race: "Cursed One", origin: "Temeria", skills: "Superhuman strength, Burrowing, Regeneration, Feral claws", description: "Human transformed into monster by a curse placed before birth. Tragic and extremely dangerous.")
attach_image(m4, "striga.png")
 
# Japanese
m5 = Monster.create!(name: "Shuten-doji", rank: "SSS", race: "Oni", origin: "Mount Ooe, Japan", skills: "Superhuman strength, Sake poisoning, Army command, Shapeshifting", description: "King of oni who terrorized Kyoto. Defeated only through trickery by Minamoto no Raiko.")
attach_image(m5, "shuten_doji.png")
 
m6 = Monster.create!(name: "Gashadokuro", rank: "SS", race: "Undead", origin: "Japan", skills: "Silent movement, Paralysing bite, Bone spear, Night stalking", description: "Giant skeleton formed from bones of soldiers who starved to death. Hunts silently at night.")
 
m7 = Monster.create!(name: "Yamata no Orochi", rank: "SSS", race: "Divine Serpent", origin: "Izumo, Japan", skills: "Eight heads, Poison breath, River flooding, Immortal regeneration", description: "Eight headed serpent that demanded yearly virgin sacrifices. Slain by Susanoo using sake as bait.")
 
m8 = Monster.create!(name: "Tengu", rank: "B", race: "Yokai", origin: "Mountain forests, Japan", skills: "Wind manipulation, Sword mastery, Shapeshifting, Flight", description: "Proud mountain spirits somewhere between human and bird. Dangerous when disrespected, occasionally helpful when not.")
attach_image(m8, "tengu.png")
 
m9 = Monster.create!(name: "Kappa", rank: "D", race: "Yokai", origin: "Rivers and ponds, Japan", skills: "Drowning grip, Sumo wrestling, Water manipulation, Shell defense", description: "River creature with a water dish on its head. Polite to a fault — will bow and spill its own weakness.")
attach_image(m9, "kappa.png")
 
# Greek
m10 = Monster.create!(name: "Medusa", rank: "SS", race: "Gorgon", origin: "Ancient Greece", skills: "Petrifying gaze, Venomous hair, Flight, Immortal sisters", description: "Once a beautiful priestess, cursed by Athena. Her gaze turns living creatures to stone.")
attach_image(m10, "medusa.png")
 
m11 = Monster.create!(name: "Minotaur", rank: "A", race: "Chimera", origin: "Crete, Greece", skills: "Superhuman strength, Labyrinth mastery, Charge attack, Unbreakable horns", description: "Half man half bull lurking in the labyrinth beneath Knossos. Fed with Athenian tributes.")
attach_image(m11, "minotaur.png")
 
m12 = Monster.create!(name: "Scylla", rank: "SS", race: "Sea Monster", origin: "Strait of Messina", skills: "Six heads, Sailor snatching, Whirlpool coordination with Charybdis, Immortality", description: "Six headed sea monster. Odysseus lost six men to her in one pass.")
attach_image(m12, "scylla.png")
 
m13 = Monster.create!(name: "Hydra", rank: "SS", race: "Serpent", origin: "Lerna, Greece", skills: "Regenerating heads, Venomous breath, Immortal center head, Poisonous blood", description: "Cut off one head, two grow back. Heracles had to burn each stump. The center head cannot die.")
 
m14 = Monster.create!(name: "Charybdis", rank: "SS", race: "Sea Monster", origin: "Strait of Messina", skills: "Whirlpool generation, Ship destruction, Three daily tides, Immortality", description: "Swallows the sea three times a day creating catastrophic whirlpools. Works in tandem with Scylla.")
 
m15 = Monster.create!(name: "Typhon", rank: "SSS", race: "Titan", origin: "Tartarus, Greece", skills: "Hundred serpent heads, Storm generation, Mountain hurling, Divine venom", description: "Most fearsome monster in Greek mythology. Father of most monsters. Nearly defeated Zeus himself.")
 
# Norse
m16 = Monster.create!(name: "Jörmungandr", rank: "SSS", race: "World Serpent", origin: "Midgard depths", skills: "World encirclement, Venom tide, Earthquake coils, Ragnarok trigger", description: "The Midgard Serpent. So large it encircles the entire world. Destined to kill Thor at Ragnarok.")
attach_image(m16, "jormungandr.png")
 
m17 = Monster.create!(name: "Fenrir", rank: "SSS", race: "Wolf", origin: "Norse — Asgard", skills: "God devouring, Chain breaking, Boundless growth, Ragnarok trigger", description: "Monstrous wolf bound by magic ribbon Gleipnir. Will break free at Ragnarok and swallow Odin whole.")
attach_image(m17, "fenrir.png")
 
m18 = Monster.create!(name: "Draugr", rank: "D", race: "Undead", origin: "Norse burial mounds", skills: "Superhuman strength, Shapeshifting, Corpse stench, Treasure guarding", description: "Undead warrior guarding its burial mound. Stronger than it looks. Smells worse than it looks.")
 
m19 = Monster.create!(name: "Nidhogg", rank: "SSS", race: "Dragon", origin: "Niflheim — roots of Yggdrasil", skills: "Gnawing the World Tree, Corpse devouring, Eternal persistence, Reality destabilization", description: "Dragon endlessly gnawing at the roots of Yggdrasil. When the tree falls, so does reality.")
attach_image(m19, "nidhogg.png")
 
# Slavic / Celtic
m20 = Monster.create!(name: "Kikimora", rank: "C", race: "Household Spirit", origin: "Slavic settlements", skills: "Nightmare weaving, Spinning thread at night, Livestock harassment, Invisibility", description: "Malevolent household spirit that torments families with nightmares and tangles thread. Prefers dirty homes.")
 
m21 = Monster.create!(name: "Leshy", rank: "B", race: "Forest Spirit", origin: "Slavic forests", skills: "Path confusion, Shapeshifting, Animal control, Thunderclap shout", description: "Master of the forest who leads travelers astray. Can be reasoned with if you know the customs.")
attach_image(m21, "leshen.png")

m22 = Monster.create!(name: "Rusalka", rank: "B", race: "Water Spirit", origin: "Slavic rivers and lakes", skills: "Drowning lure, Enchanting song, Shapeshifting, Cursing crops", description: "Spirit of a woman who died violently near water. Lures men to their deaths with song and beauty.")
 
m23 = Monster.create!(name: "Dullahan", rank: "A", race: "Death Herald", origin: "Ireland", skills: "Decapitation, Death calling, Gold spine whip, Unstoppable ride", description: "Headless horseman carrying its own skull. Stops at the door of someone about to die and calls their name.")
attach_image(m23, "dullahan.png")
 
# Final Fantasy
m24 = Monster.create!(name: "Omega", rank: "SSS", race: "Weapon", origin: "Unknown — ancient civilization", skills: "Atomic Ray, Wave Cannon, Encircle, Ultima", description: "Ultimate weapon of an ancient civilization. Purpose unknown. Threat level immeasurable.")
attach_image(m24, "omega.png")
 
m25 = Monster.create!(name: "Ifrit", rank: "SS", race: "Primal", origin: "Eorzea — Ifrit's Haunt", skills: "Hellfire, Eruption, Radiant Plume, Searing Wind", description: "Lord of the Inferno. Seeks to temper all living things to his will.")
attach_image(m25, "ifrit.png")
 
m26 = Monster.create!(name: "Bahamut", rank: "SSS", race: "Primal", origin: "Eorzea — Dalamud", skills: "Megaflare, Teraflare, Gigaflare, Flatten", description: "The Dragon King. Imprisoned within the lesser moon Dalamud for five thousand years. His release nearly ended the world.")
attach_image(m26, "bahamut.png")
 
m27 = Monster.create!(name: "Ultima Weapon", rank: "SSS", race: "Weapon", origin: "Ancient Allag", skills: "Ultima, Homing Lasers, Tank Purge, Ceruleum Vent", description: "Most powerful of the ancient Allagan weapons. Absorbs primals to grow stronger. Has no concept of mercy.")
 
# Monster Hunter
m28 = Monster.create!(name: "Rathalos", rank: "S", race: "Wyvern", origin: "Ancient Forest", skills: "Fire breath, Aerial supremacy, Poison talons, Territory marking", description: "King of the skies. Apex predator of the Ancient Forest. Fiercely territorial.")
attach_image(m28, "rathalos.png")
 
m29 = Monster.create!(name: "Nergigante", rank: "SS", race: "Elder Dragon", origin: "Elder's Recess", skills: "Diving slam, Spike regeneration, Demolisher, Territorial dominance", description: "Elder dragon that feeds on other elder dragons. Spikes regenerate black and harder after breaking. Relentless.")
attach_image(m29, "nergigante.png")
 
m30 = Monster.create!(name: "Fatalis", rank: "SSS", race: "Elder Dragon", origin: "Schrade Castle", skills: "Black flame, Castle melting breath, Hatred aura, Resentment empowerment", description: "Black dragon of legend. Said to be made of pure hatred. Has destroyed entire kingdoms. No confirmed kills.")
attach_image(m30, "fatalis.png")
 
m31 = Monster.create!(name: "Great Jagras", rank: "F", race: "Fanged Beast", origin: "Ancient Forest", skills: "Swallow whole, Spit back, Pack leadership, Pounce", description: "Alpha of the Jagras pack. Swallows prey whole and regurgitates it as a weapon. New hunters start here.")
 
m32 = Monster.create!(name: "Zinogre", rank: "A", race: "Fanged Wyvern", origin: "Frost Islands", skills: "Lightning charge, Thunderblight, Aerial pounce, Fulgurbug symbiosis", description: "Thunderwolf wyvern that harnesses lightning through fulgurbugs. Charges up before unleashing full power.")
 
# Vampire
m33 = Monster.create!(name: "Count Orlok", rank: "B", race: "Vampire", origin: "Transylvania", skills: "Plague spreading, Shadow control, Rat command, Hypnotic gaze", description: "Ancient vampire of hideous aspect. Brings plague and rats wherever he travels. Not the romantic kind.")
attach_image(m33, "orlok.png")
 


#Hunts
puts "Creating hunts..."
Hunt.create!(hunters_id: h1.id, monsters_id: m1.id, location: "Crookback Bog", start_date: "2024-01-10", end_date: "2024-01-14", status: "monster_slayed", notes: "Leshen had cursed the nearby village. Ritual performed before elimination.")
Hunt.create!(hunters_id: h2.id, monsters_id: m29.id, location: "Phoenix's Gate", start_date: "2024-02-01", end_date: "2024-02-02", status: "monster_slayed", notes: "Primal summoning interrupted. Ifrit untempered and destroyed.")
Hunt.create!(hunters_id: h4.id, monsters_id: m11.id, location: "Libya, Ancient Greece", start_date: "2024-02-20", end_date: "2024-02-20", status: "monster_slayed", notes: "Athena guided Perseus. Medusa slain using reflective shield.")
Hunt.create!(hunters_id: h3.id, monsters_id: m6.id, location: "Mount Ooe, Japan", start_date: "2024-03-05", end_date: "2024-03-07", status: "monster_slayed", notes: "Shuten-doji revealed in true form. Bound after truth and reason established.")
Hunt.create!(hunters_id: h5.id, monsters_id: m6.id, location: "Mount Ooe, Japan", start_date: "2024-03-05", end_date: "2024-03-07", status: "monster_slayed", notes: "Kintoki led the assault. Sake trap was his idea.")
Hunt.create!(hunters_id: h6.id, monsters_id: m32.id, location: "Ancient Forest", start_date: "2024-04-01", end_date: nil, status: "active", notes: "Rathalos nest located near the canopy. Tracking ongoing.")
Hunt.create!(hunters_id: h1.id, monsters_id: m28.id, location: "Unknown Ruins", start_date: "2024-04-15", end_date: nil, status: "active", notes: "Omega detected in ancient ruins. Origin and purpose unknown. Extreme caution advised.")
Hunt.create!(hunters_id: h4.id, monsters_id: m12.id, location: "Labyrinth of Knossos, Crete", start_date: "2024-05-01", end_date: "2024-05-01", status: "monster_slayed", notes: "Athena assisted Theseus. Minotaur cornered and slain.")
Hunt.create!(hunters_id: h7.id, monsters_id: m2.id, location: "Oxenfurt riverbank", start_date: "2024-05-10", end_date: "2024-05-10", status: "monster_slayed", notes: "Three drowners. Tomasz took a hit but finished the job. Paid in advance so no complaints.")
Hunt.create!(hunters_id: h9.id, monsters_id: m3.id, location: "Velen swamps", start_date: "2024-05-15", end_date: nil, status: "active", notes: "Brother Aldric got lost in the fog. Currently missing. Search party dispatched.")
Hunt.create!(hunters_id: h8.id, monsters_id: m7.id, location: "Outskirts of Edo", start_date: "2024-06-01", end_date: "2024-06-01", status: "monster_slayed", notes: "Contract completed before dawn. Method unknown. Sable left no report as usual.")
Hunt.create!(hunters_id: h2.id, monsters_id: m28.id, location: "Unknown Ruins", start_date: "2024-06-10", end_date: nil, status: "active", notes: "Y'shtola joined Omega investigation. Magic analysis ongoing.")
Hunt.create!(hunters_id: h4.id, monsters_id: m17.id, location: "Midgard Ocean", start_date: "2024-07-01", end_date: nil, status: "active", notes: "Jörmungandr stirring. Ragnarok indicators rising. Athena observing with concern.")
Hunt.create!(hunters_id: h1.id, monsters_id: m7.id, location: "Outskirts of Novigrad", start_date: "2024-07-15", end_date: "2024-07-17", status: "hunter_killed", notes: "Gashadokuro struck silently. Geralt did not hear it coming. Unusual.")
Hunt.create!(hunters_id: h6.id, monsters_id: m13.id, location: "Strait of Messina", start_date: "2024-08-01", end_date: nil, status: "active", notes: "Eira attempting to map Scylla movement patterns from safe distance. Emphasis on safe.")
Hunt.create!(hunters_id: h10.id, monsters_id: m21.id, location: "Redanian farmhouse", start_date: "2024-08-10", end_date: "2024-08-10", status: "monster_slayed", notes: "Kikimora infestation. Veda sold the farmer a purification compound then dealt with it herself. Double income.")
Hunt.create!(hunters_id: h7.id, monsters_id: m10.id, location: "Riverside, Japan", start_date: "2024-08-15", end_date: "2024-08-15", status: "monster_slayed", notes: "Tomasz bowed. Kappa bowed back and spilled its head water. Tomasz then stabbed it. Efficient.")
Hunt.create!(hunters_id: h3.id, monsters_id: m9.id, location: "Hakone mountains", start_date: "2024-09-01", end_date: nil, status: "active", notes: "Tengu observed but not yet confronted. Studying its form and reason before approach.")
Hunt.create!(hunters_id: h5.id, monsters_id: m33.id, location: "Elder's Recess", start_date: "2024-09-10", end_date: nil, status: "active", notes: "Kintoki volunteered. Guild concerned. Nergigante has not met anyone with his strength before.")
Hunt.create!(hunters_id: h4.id, monsters_id: m16.id, location: "Mount Etna, Sicily", start_date: "2024-09-20", end_date: "2024-09-25", status: "monster_slayed", notes: "Typhon nearly won. Athena called in Zeus as backup. Neither will discuss what happened inside the volcano.")
Hunt.create!(hunters_id: h1.id, monsters_id: m34.id, location: "Schrade Castle ruins", start_date: "2024-10-01", end_date: nil, status: "active", notes: "Fatalis sighted. Geralt accepted contract. Guild has quietly begun composing memorial.")
Hunt.create!(hunters_id: h8.id, monsters_id: m25.id, location: "Rural Ireland", start_date: "2024-10-10", end_date: "2024-10-10", status: "monster_slayed", notes: "Sable was already at the door when the Dullahan arrived. It never got to speak the name.")
Hunt.create!(hunters_id: h6.id, monsters_id: m35.id, location: "Ancient Forest outskirts", start_date: "2024-10-15", end_date: "2024-10-15", status: "monster_slayed", notes: "First hunt for Eira in the New World. Great Jagras. She is unimpressed and wants something harder.")
Hunt.create!(hunters_id: h2.id, monsters_id: m30.id, location: "Carteneau Flats, Eorzea", start_date: "2024-11-01", end_date: nil, status: "active", notes: "Bahamut partially manifested. Y'shtola coordinating response with the Scions. Situation critical.")
Hunt.create!(hunters_id: h17.id, monsters_id: m37.id, location: "Wisborg, Germany", start_date: "2024-11-10", end_date: "2024-11-11", status: "monster_slayed", notes: "Van Helsing tracked Orlok to his estate. Exposed to sunlight at dawn. Disintegrated.")
Hunt.create!(hunters_id: h18.id, monsters_id: m6.id, location: "Kabuki District, Edo", start_date: "2024-11-15", end_date: "2024-11-15", status: "monster_slayed", notes: "Gintoki took the contract for the money. Finished it between two parfaits. Filed no paperwork.")
Hunt.create!(hunters_id: h19.id, monsters_id: m31.id, location: "Centran Subterrane", start_date: "2024-12-01", end_date: nil, status: "active", notes: "Noctis and his retinue descended into the ruins. Royal arms responding to the Weapon's presence.")
Hunt.create!(hunters_id: h20.id, monsters_id: m8.id, location: "Izumo Province, Japan", start_date: "2024-12-10", end_date: "2024-12-10", status: "monster_slayed", notes: "Sun Wukong wagered he could do it faster than Susanoo. He was right. Did not use sake.")
 
puts "Done! #{Hunter.count} hunters, #{Monster.count} monsters, #{Hunt.count} hunts."
 