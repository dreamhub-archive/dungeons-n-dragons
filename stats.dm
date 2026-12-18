mob
	var
		kills
		killed
		inbattle = 0
		initiate
		target
		damage = 0
		defend = 0
		totaldamage = 0
		firsttime
		battletime = 0
		clan
		clanleader

		damageRoll
		damageDice
		damage2Roll
		damage2Dice

		head
		lefthand
		righthand
		body
		necklace
		feet
		accessory1
		accessory2

		weapon = "Bare Hands"
		style = "Blungeon"
		critical

		age
		deity = "Zero, Lord of Hatred"
		race
		height
		weight
		size = "Medium"
		class
		alignment
		gold
		level
		str
		dex
		con
		int
		wis
		cha

		hp
		hpmax
		xp
		xpmax
		ac
		skill
		totalstr
		totaldex
		totalcon
		totalint
		totalwis
		totalcha

		baseatk1
		baseatk2
		baseatk3
		baseatk4
		baseatk5

		monkbaseatk1
		monkbaseatk2
		monkbaseatk3
		monkbaseatk4
		monkbaseatk5

		monkdiceatk
		monkac

		fortsave
		refsave
		willsave

		hair
		eye
		skin
		build
		marks
		resi
		religion
		friends
		enemies
		phobias

		birthplace
		birthdate
		familyties

		lvl1spellpt
		lvl2spellpt
		lvl3spellpt
		lvl4spellpt
		lvl5spellpt
		lvl6spellpt
		lvl7spellpt
		lvl8spellpt
		lvl9spellpt
		lvl10spellpt

		maxlvl1spellpt
		maxlvl2spellpt
		maxlvl3spellpt
		maxlvl4spellpt
		maxlvl5spellpt
		maxlvl6spellpt
		maxlvl7spellpt
		maxlvl8spellpt
		maxlvl9spellpt
		maxlvl10spellpt

		lvl1learnpt
		lvl2learnpt
		lvl3learnpt
		lvl4learnpt
		lvl5learnpt
		lvl6learnpt
		lvl7learnpt
		lvl8learnpt
		lvl9learnpt
		lvl10learnpt

		weapontype
		attacktype
		handed

		armourbonus
		maxdexlimit
		arcanepenalty

		carryweight
		carryweightmax

		bankamount
	verb/resetchar()
		set name = "Reset Character"
		set category = "Action"
		switch(input("Are you sure you want to reset your character?","Are you sure?","No") in list("Yes","No"))
			if("Yes")
				resetstats()
				resetskills()
				makednd()
	proc
		resetstats()
			usr.bankamount = 0
			usr.carryweight = 0
			usr.carryweightmax = 0
			usr.kills = 0
			usr.killed = 0
			usr.age = 0
			usr.damageRoll = 0
			usr.damageDice = 0
			usr.deity = "Zero, Lord of Hatred"
			usr.race = ""
			usr.height = 0
			usr.weight = 0
			usr.size = "Medium"
			usr.class = ""
			usr.alignment = ""
			usr.gold = 0
			usr.level = 1
			usr.str = 0
			usr.dex = 0
			usr.con = 0
			usr.int = 0
			usr.wis = 0
			usr.cha = 0
			usr.hp = 0
			usr.hpmax = 0
			usr.xp = 0
			usr.xpmax = 0
			usr.ac = 0
			usr.skill = 0
			usr.totalstr = 0
			usr.totaldex = 0
			usr.totalcon= 0
			usr.totalint= 0
			usr.totalwis= 0
			usr.totalcha= 0
			usr.baseatk1 = 0
			usr.baseatk2 = 0
			usr.baseatk3 = 0
			usr.baseatk4 = 0
			usr.fortsave = 0
			usr.refsave = 0
			usr.willsave = 0
			usr.clan = null
			usr.clanleader = 0

			usr.damageRoll = 0
			usr.damageDice = 0
			usr.damage2Roll = 0
			usr.damage2Dice = 0
			usr.head = null
			usr.lefthand = null
			usr.righthand = null
			usr.body = null
			usr.necklace = null
			usr.feet = null
			usr.accessory1 = null
			usr.accessory2 = null

			usr.monkbaseatk1 = 0
			usr.monkbaseatk2 = 0
			usr.monkbaseatk3 = 0
			usr.monkbaseatk4 = 0
			usr.monkbaseatk5 = 0
			usr.monkdiceatk = 0
			usr.monkac = 0
			usr.lvl1spellpt = 0
			usr.lvl2spellpt = 0
			usr.lvl3spellpt = 0
			usr.lvl4spellpt = 0
			usr.lvl5spellpt = 0
			usr.lvl6spellpt = 0
			usr.lvl7spellpt = 0
			usr.lvl8spellpt = 0
			usr.lvl9spellpt = 0
			usr.lvl10spellpt = 0
			usr.maxlvl1spellpt = 0
			usr.maxlvl2spellpt = 0
			usr.maxlvl3spellpt = 0
			usr.maxlvl4spellpt = 0
			usr.maxlvl5spellpt = 0
			usr.maxlvl6spellpt = 0
			usr.maxlvl7spellpt = 0
			usr.maxlvl8spellpt = 0
			usr.maxlvl9spellpt = 0
			usr.maxlvl10spellpt = 0
			usr.lvl1learnpt  = 0
			usr.lvl2learnpt  = 0
			usr.lvl3learnpt  = 0
			usr.lvl4learnpt  = 0
			usr.lvl5learnpt  = 0
			usr.lvl6learnpt  = 0
			usr.lvl7learnpt  = 0
			usr.lvl8learnpt  = 0
			usr.lvl9learnpt  = 0
			usr.lvl10learnpt  = 0
			usr.weapontype = null
			usr.attacktype = null
			usr.handed = null
			usr.armourbonus = 0
			usr.maxdexlimit = 0
			usr.arcanepenalty = 0

			usr.weapon = "Bare Hands"
			usr.style = "Blungeon"
			usr.critical = 1
			usr.hair = ""
			usr.eye = ""
			usr.skin = ""
			usr.build = "Medium"
			usr.marks = "no"
			usr.resi = ""
			usr.religion = ""
			usr.friends = ""
			usr.enemies = ""
			usr.phobias = ""
			usr.birthplace = ""
			usr.birthdate = ""
			usr.familyties = ""
			usr.firsttime = 0
			for(var/obj/O in usr)
				del(O)

	proc/makednd()
		var/name = input("Enter your name.","Character name","[usr.key]")
		usr.name = name
		rollstats()
		switch(input("Choose your Race.","Race","Human") in list("Human","Shield Dwarf","Gold Dwarf","Moon Elf","Sun Elf","Wild Elf","Wood Elf","Rock Gnome","Half Orc","Half Elf","Koblod","Hobgoblin","Goblin","Drow Elf","Deep Gnome","Deep Dwarf","Blue Goblin","Strongheart Halfling","Ghostwise Halfling","Lightfoot Halfling","Koblod","Orc"))
			if("Human")
				usr.race = "Human"
				usr.height = rand(1,10) + rand(1,10) + 59
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) +100
				usr.age = rand(1,4) + 15
				usr.size = "Medium"
			if("Shield Dwarf")
				usr.race = "Shield Dwarf"
				usr.height = rand(1,10) + 41
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) + 105
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 40
				usr.size = "Medium"
				usr.con += 2
				usr.cha += -2
			if("Gold Dwarf")
				usr.race = "Gold Dwarf"
				usr.height = rand(1,10) + 41
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) + 105
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 40
				usr.size = "Medium"
				usr.con += 2
				usr.cha += -2
			if("Moon Elf")
				usr.race = "Moon Elf"
				usr.height = rand(1,10) + 50
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + 70
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 100
				usr.size = "Medium"
				usr.dex += 2
				usr.con += -2
			if("Sun Elf")
				usr.race = "Sun Elf"
				usr.height = rand(1,10) + 50
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + 70
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 100
				usr.size = "Medium"
				usr.dex += 2
				usr.con += -2
			if("Wild Elf")
				usr.race = "Wild Elf"
				usr.height = rand(1,10) + 50
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + 70
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 100
				usr.size = "Medium"
				usr.dex += 2
				usr.con += -2
			if("Wood Elf")
				usr.race = "Wood Elf"
				usr.height = rand(1,10) + 50
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + 70
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 100
				usr.size = "Medium"
				usr.dex += 2
				usr.con += -2
			if("Rock Gnome")
				usr.race = "Rock Gnome"
				usr.height = rand(1,6) + 36
				usr.weight = rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + 68
				usr.age = rand(1,12) + rand(1,12) + rand(1,12) + 60
				usr.size = "Small"
				usr.con += 2
				usr.str += -2
			if("Half Elf")
				usr.race = "Half Elf"
				usr.height = rand(1,6) + rand(1,6) + 58
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 85
				usr.age = rand(1,6) + 15
				usr.size = "Medium"
			if("Half Orc")
				usr.race = "Half Orc"
				usr.height = rand(1,6) + rand(1,6) + 70
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 105
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Medium"
				usr.str += 2
				usr.int += -2
				usr.cha += -2
			if("Ghostwise Halfling")
				usr.race = "Ghostwise Halfling"
				usr.height = rand(1,8) + rand(1,8) + 30
				usr.weight = rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + 48
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Small"
				usr.dex += 2
				usr.str += -2
			if("Lightfoot Halfling")
				usr.race = "Lightfoot Halfling"
				usr.height = rand(1,8) + rand(1,8) + 30
				usr.weight = rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + 48
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Small"
				usr.dex += 2
				usr.str += -2
			if("Strongheart Halfling")
				usr.race = "Strongheart Halfling"
				usr.height = rand(1,8) + rand(1,8) + 30
				usr.weight = rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + 48
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Small"
				usr.dex += 2
				usr.str += -2
			if("Blue Goblin")
				usr.race = "Blue Goblin"
				usr.height = rand(1,6) + rand(1,6) + 50
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 55
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Small"
				usr.dex += 2
				usr.str += -2
				usr.cha += -2
			if("Deep Dwarf")
				usr.race = "Deep Dwarf"
				usr.height = rand(1,10) + 41
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + rand(1,10) + 105
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 40
				usr.size = "Medium"
				usr.con += 2
				usr.cha += -2
			if("Deep Gnome")
				usr.race = "Deep Gnome"
				usr.height = rand(1,6) + 36
				usr.weight = rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + 68
				usr.age = rand(1,12) + rand(1,12) + rand(1,12) + 60
				usr.size = "Small"
				usr.con += 2
				usr.str += -2
			if("Drow Elf")
				usr.race = "Drow Elf"
				usr.height = rand(1,10) + 50
				usr.weight = rand(1,10) + rand(1,10) + rand(1,10) + 70
				usr.age = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6) + 100
				usr.size = "Medium"
				usr.dex += 2
				usr.con += -2
			if("Goblin")
				usr.race = "Goblin"
				usr.height = rand(1,6) + rand(1,6) + 50
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 55
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Medium"
				usr.dex += 2
				usr.str += -2
				usr.cha += -2
			if("Hobgoblin")
				usr.race = "Hobgoblin"
				usr.height = rand(1,6) + rand(1,6) + 50
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 55
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Medium"
				usr.dex += 2
				usr.str += -2
				usr.cha += -2
			if("Koblod")
				usr.race = "Koblod"
				usr.height = rand(1,6) + rand(1,6) + 50
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + 55
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Medium"
				usr.dex += 2
				usr.str += -2
				usr.cha += -2
			if("Orc")
				usr.race = "Orc"
				usr.height = rand(1,6) + rand(1,6) + rand(1,6) + 75
				usr.weight = rand(1,12) + rand(1,12) + rand(1,12) + rand(1,12) + rand(1,12) + 115
				usr.age = rand(1,4) + rand(1,4) + rand(1,4) + 20
				usr.size = "Big"
				usr.str += 2
				usr.int += -2
				usr.cha += -2
		switch(input("Choose your Alignment.","Alignment","Neutral") in list("Lawful Good","Lawful Neutral","Lawful Evil","Neutral Good","Neutral","Neutral Evil","Chaotic Good","Chaotic Neutral","Chaotic Evil"))
			if("Lawful Good")
				usr.alignment = "Lawful Good"
			if("Lawful Neutral")
				usr.alignment = "Lawful Neutral"
			if("Lawful Evil")
				usr.alignment = "Lawful Evil"
			if("Neutral Good")
				usr.alignment = "Neutral Good"
			if("Neutral")
				usr.alignment = "Neutral"
			if("Neutral Evil")
				usr.alignment = "Neutral Evil"
			if("Chaotic Good")
				usr.alignment = "Chaotic Good"
			if("Chaotic Neutral")
				usr.alignment = "Chaotic Neutral"
			if("Chaotic Evil")
				usr.alignment = "Chaotic Evil"
		switch(input("Choose your Class.","Class","Barbarian") in list("Barbarian","Bard","Cleric","Druid","Fighter","Monk","Paladin","Ranger","Rogue","Sorcerer","Wizard"))
			if("Barbarian")
				usr.class = "Barbarian"
				usr.hpmax = 12
				usr.skill = (4+usr.totalint)*4+usr.totalint
				usr.gold += (rand(1,6) + rand(1,6) + rand(1,6) + rand(1,6))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 0
			if("Bard")
				usr.class = "Bard"
				usr.hpmax = 6
				usr.skill = (4+usr.totalint)*4+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4))*10
				usr.fortsave = 0
				usr.refsave = 2
				usr.willsave = 2
				usr.lvl1spellpt = 2
				usr.lvl1learnpt = 4
			if("Cleric")
				usr.class = "Cleric"
				usr.hpmax = 8
				usr.skill = (2+usr.totalint)*2+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4) + rand(1,4))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 2
				usr.lvl1spellpt = 3
				usr.lvl2spellpt = 1
			if("Druid")
				usr.class = "Druid"
				usr.hpmax = 8
				usr.skill = (4+usr.totalint)*4+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 2
				usr.lvl1spellpt = 3
				usr.lvl2spellpt = 1
			if("Fighter")
				usr.class = "Fighter"
				usr.hpmax = 10
				usr.skill = (2+usr.totalint)*2+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 0
			if("Monk")
				usr.class = "Monk"
				usr.hpmax = 8
				usr.skill = (4+usr.totalint)*4+usr.totalint
				usr.gold += rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4)
				usr.fortsave = 2
				usr.refsave = 2
				usr.willsave = 2
				monkdiceatk =6
				monkac =0
			if("Paladin")
				usr.class = "Paladin"
				usr.hpmax = 10
				usr.skill = (2+usr.totalint)*2+usr.totalint
				usr.gold += (rand(1,8) + rand(1,8) + rand(1,8) + rand(1,8))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 0
			if("Ranger")
				usr.class = "Ranger"
				usr.hpmax = 10
				usr.skill = (4+usr.totalint)*4+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4) + rand(1,4))*10
				usr.fortsave = 2
				usr.refsave = 0
				usr.willsave = 0
			if("Rogue")
				usr.class = "Rogue"
				usr.hpmax = 6
				usr.skill = (8+usr.totalint)*8+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4) + rand(1,4))*10
				usr.fortsave = 0
				usr.refsave = 2
				usr.willsave = 0
				usr.lvl1spellpt = 3
				usr.lvl2spellpt = 1
			if("Sorcerer")
				usr.class = "Sorcerer"
				usr.hpmax = 4
				usr.skill = (2+usr.totalint)*2+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4))*10
				usr.fortsave = 0
				usr.refsave = 0
				usr.willsave = 2
				usr.lvl1spellpt = 5
				usr.lvl2spellpt = 3
				usr.lvl1learnpt = 4
				usr.lvl2learnpt = 2
			if("Wizard")
				usr.class = "Wizard"
				usr.hpmax = 4
				usr.skill = (2+usr.totalint)*2+usr.totalint
				usr.gold += (rand(1,4) + rand(1,4))*10
				usr.fortsave = 0
				usr.refsave = 0
				usr.willsave = 2
				usr.lvl1spellpt = 3
				usr.lvl2spellpt = 1
		if(usr.race=="Human")
			usr.skill += 4
		usr.totalcon = (usr.con - 10)/2
		usr.totalstr = (usr.str - 10)/2
		usr.totaldex = (usr.dex - 10)/2
		usr.totalint = (usr.int - 10)/2
		usr.totalwis = (usr.wis - 10)/2
		usr.totalcha = (usr.cha - 10)/2

		usr.totalcon = round(usr.totalcon)
		usr.totalstr = round(usr.totalstr)
		usr.totaldex = round(usr.totaldex)
		usr.totalint = round(usr.totalint)
		usr.totalwis = round(usr.totalwis)
		usr.totalcha = round(usr.totalcha)

		usr.hpmax += usr.totalcon
		usr.ac = usr.totaldex
		usr.hp = usr.hpmax
		usr.xpmax = 1000

		if(usr.class == "Fighter" || usr.class == "Barbarian" || usr.class == "Paladin" || usr.class == "Ranger")
			baseatk1 = 1
		if(usr.class == "Cleric" || usr.class == "Druid" || usr.class == "Rogue" || usr.class == "Bard" || usr.class == "Monk")
			baseatk1 = 0
		if(usr.class == "Wizard" || usr.class == "Sorcerer")
			baseatk1 = 0
		selectdeity()
		var/hair = input("Hair Colour?","Hair Colour","Blonde")
		usr.hair = hair
		var/eye = input("Eye Colour?","Eye Colour","Sky Blue")
		usr.eye = eye
		var/skin = input("Skin Colour?","Skin Colour","White")
		usr.skin = skin
		var/marks = input("Particular Body Marks?","Body Marks","None")
		usr.marks = marks
		var/birthplace = input("Birth Place?","Birth Place","Draven")
		usr.birthplace = birthplace
		var/birthdate = input("Birth Date?","Birth Date","Oct 19th")
		usr.birthdate = birthdate
		var/familyties = input("Family Ties?","Family Members","Deceased")
		usr.familyties = familyties
		var/resi = input("Where do you live?","Residence","Castle Draven")
		usr.resi = resi
		var/religion = input("What's your religion?","Religion","Sylvania")
		usr.religion = religion
		var/phobias = input("What's your phobias?","Phobias","Fire Breathing Dragons that can roast my ass.")
		usr.phobias = phobias
		usr.setcarryweight()
		usr.firsttime = 1
		usr << "Your character is successfully created."
	proc/setcarryweight()
		if(usr.str <= 10)
			usr.carryweightmax = usr.str * 10
		else if(usr.str <= 15 && usr.str >= 11)
			usr.carryweightmax = usr.str * 20
		else if(usr.str <= 20 && usr.str >= 16)
			usr.carryweightmax = usr.str * 40
		else if(usr.str >= 21)
			usr.carryweightmax = usr.str * 80
	proc/selectdeity()
		switch(input("Choose your Diety.","Diety","Project Zero,God of Coding") in list("Project Zero,God of Coding","Boccob,God of Magic","Corellon Larethian,God of Elves","Ehlonna,Goddess of the Woodlands","Erythnul,God of Slaughter","Fharlanghn,God of Roads","Garl Glittergold,God of Gnomes","Gruumsh,God of Orcs","Heironeous,God of Valor","Hextor,God of Tyranny","Kord,God of Strength","Moradin,God of Dwarves","Nerull,God of Death","Obad-Hai,God of Nature","Olidammara,God of Rogues","Pelor,God of the Sun","St.Cuthbert,God of Retribution","Vecna,God of Secrets","Wee Jas,Goddess of Death and Magic","Yondalla,Goddess of Halflings"))
			if("Project Zero,God of Coding")
				usr.deity = "Project Zero,God of Coding"
			if("Boccob,God of Magic")
				if(usr.class == "Bard" || usr.class == "Cleric" || usr.class == "Druid" || usr.class == "Wizard" || usr.class == "Sorcerer")
					usr.deity = "Boccob,God of Magic"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Corellon Larethian,God of Elves")
				if(usr.race == "Moon Elf" || usr.race=="Sun Elf" || usr.race =="Wild Elf" || usr.race=="Wood Elf" || usr.race=="Drow Elf")
					usr.deity = "Corellon Larethian,God of Elves"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Ehlonna,Goddess of the Woodlands")
				if(usr.class=="Ranger")
					usr.deity = "Ehlonna,Goddess of the Woodlands"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Erythnul,God of Slaughter")
				if(usr.class=="Barbarian" || usr.class=="Fighter")
					usr.deity = "Erythnul,God of Slaughter"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Fharlanghn,God of Roads")
				usr.deity = "Fharlanghn,God of Roads"
			if("Garl Glittergold,God of Gnomes")
				if(usr.race=="Deep Gnome")
					usr.deity = "Garl Glittergold,God of Gnomes"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Gruumsh,God of Orcs")
				if(usr.race=="Orc")
					usr.deity = "Gruumsh,God of Orcs"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Heironeous,God of Valor")
				if(usr.class=="Paladin")
					usr.deity = "Heironeous,God of Valor"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Hextor,God of Tyranny")
				if(usr.alignment == "Chaotic Evil")
					usr.deity = "Nerull,God of Death"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Kord,God of Strength")
				if(usr.class=="Barbarian" || usr.class=="Fighter")
					usr.deity = "Kord,God of Strength"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Moradin,God of Dwarves")
				if(usr.race=="Shield Dwarf" || usr.race=="Gold Dwarf" || usr.race=="Deep Dwarf")
					usr.deity = "Heironeous,God of Valor"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Nerull,God of Death")
				if(usr.alignment == "Chaotic Evil")
					usr.deity = "Nerull,God of Death"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Obad-Hai,God of Nature")
				if(usr.class=="Ranger")
					usr.deity = "Obad-Hai,God of Nature"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Olidammara,God of Rogues")
				if(usr.class=="Rogue")
					usr.deity = "Olidammara,God of Rogues"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Pelor,God of the Sun")
				if(usr.race=="Sun Elf")
					usr.deity = "Pelor,God of the Sun"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("St.Cuthbert,God of Retribution")
				if(usr.class=="Paladin" || usr.class=="Cleric")
					usr.deity = "St.Cuthbert,God of Retribution"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Vecna,God of Secrets")
				if(usr.class=="Rogue")
					usr.deity = "Vecna,God of Secrets"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Wee Jas,Goddess of Death and Magic")
				if(usr.alignment == "Chaotic Evil")
					usr.deity = "Nerull,God of Death"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()
			if("Yondalla,Goddess of Halflings")
				if(usr.race=="Half Orc" || usr.race=="Half Elf"|| usr.race=="Strongheart Halfling"|| usr.race=="Ghostwise Halfling"|| usr.race=="Lightfoot Halfling")
					usr.deity = "Yondalla,Goddess of Halflings"
				else
					usr << "<font color=red>You do not have the requirements."
					selectdeity()


	proc/rollstats()
		usr.str = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)
		usr.dex = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)
		usr.con = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)
		usr.int = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)
		usr.wis = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)
		usr.cha = rand(1,6) + rand(1,6) + rand(1,6) + rand(1,2)

		askstats()
	proc/askstats()
		switch(input("Reroll Stats?","Stats","Yes") in list("Yes","No","---------------","[usr.name]'s Statistics","Strength:[usr.str]","Dexterity:[usr.dex]","Constitution:[usr.con]","Intelligence:[usr.int]","Wisdom:[usr.wis]","Charisma:[usr.cha]"))
			if("Yes")
				rollstats()
			if("No")
				if(usr.str<6)
					usr.strview = "very weak"
				if(usr.str>5 && usr.str<10)
					usr.strview = "weak"
				if(usr.str>9 && usr.str<16)
					usr.strview = "fit"
				if(usr.str>15 && usr.str<20)
					usr.strview = "strong"
				if(usr.str>19)
					usr.strview = "very strong"

				if(usr.dex<6)
					usr.dexview = "very slow reaction"
				if(usr.str>5 && usr.str<10)
					usr.strview = "slow reaction"
				if(usr.dex>9 && usr.dex<16)
					usr.dexview = "normal reaction"
				if(usr.dex>15 && usr.dex<20)
					usr.dexview = "fast reaction"
				if(usr.dex>19)
					usr.dexview = "very fast reaction"

				if(usr.int<6)
					usr.intview = "a dumb looking"
				if(usr.str>5 && usr.str<10)
					usr.strview = "a stupid looking"
				if(usr.int>9 && usr.int<16)
					usr.intview = "an average looking"
				if(usr.int>15 && usr.int<20)
					usr.intview = "an intellegent looking"
				if(usr.int>19)
					usr.intview = "a wise looking"

				if(usr.cha<6)
					usr.chaview = "monsterous"
				if(usr.str>5 && usr.str<10)
					usr.strview = "ugly"
				if(usr.cha>9 && usr.cha<16)
					usr.chaview = "normal"
				if(usr.cha>15 && usr.cha<20)
					usr.chaview = "nice"
				if(usr.cha>19)
					usr.chaview = "handsome"

			else
				askstats()
	proc/checkxp()
		if(usr.xp >= usr.xpmax)
			levelup()
	proc/levelup()
		usr.level += 1
		usr.xpmax += usr.xpmax*2
		if(usr.class=="Barbarian")
			usr.hpmax += rand(1,12) + usr.totalcon
			usr.skill += 4 + usr.totalint
			if(usr.level == 2)
				fortsave = 3
				refsave = 0
				willsave = 0
			if(usr.level == 3)
				fortsave = 3
				refsave = 1
				willsave = 1
			if(usr.level == 4)
				fortsave = 4
				refsave = 1
				willsave = 1
			if(usr.level == 6)
				fortsave = 5
				refsave = 2
				willsave = 2
			if(usr.level == 8)
				fortsave = 6
				refsave = 2
				willsave = 2
			if(usr.level == 9)
				fortsave = 6
				refsave = 3
				willsave = 3
			if(usr.level == 10)
				fortsave = 7
				refsave = 3
				willsave = 3
			if(usr.level == 12)
				fortsave = 8
				refsave = 4
				willsave = 4
			if(usr.level == 14)
				fortsave = 9
				refsave = 4
				willsave = 4
			if(usr.level == 15)
				fortsave = 9
				refsave = 5
				willsave = 5
			if(usr.level == 16)
				fortsave = 10
				refsave = 5
				willsave = 5
			if(usr.level == 18)
				fortsave = 11
				refsave = 6
				willsave = 6
			if(usr.level == 20)
				fortsave = 12
				refsave = 6
				willsave = 6

		if(usr.class=="Bard")
			usr.hpmax += rand(1,6) + usr.totalcon
			usr.skill += 4 + usr.totalint
		if(usr.class=="Cleric")
			usr.hpmax += rand(1,8) + usr.totalcon
			usr.skill += 2 + usr.totalint
		if(usr.class=="Druid")
			usr.hpmax += rand(1,8) + usr.totalcon
			usr.skill += 4 + usr.totalint
		if(usr.class=="Fighter")
			usr.hpmax += rand(1,10) + usr.totalcon
			usr.skill += 2 + usr.totalint
		if(usr.class=="Monk")
			usr.hpmax += rand(1,8) + usr.totalcon
			usr.skill += 4 + usr.totalint
		if(usr.class=="Paladin")
			usr.hpmax += rand(1,10) + usr.totalcon
			usr.skill += 2 + usr.totalint
		if(usr.class=="Ranger")
			usr.hpmax += rand(1,10) + usr.totalcon
			usr.skill += 4 + usr.totalint
		if(usr.class=="Rogue")
			usr.hpmax += rand(1,6) + usr.totalcon
			usr.skill += 8 + usr.totalint
		if(usr.class=="Sorcerer")
			usr.hpmax += rand(1,4) + usr.totalcon
			usr.skill += 2 + usr.totalint
		if(usr.class=="Wizard")
			usr.hpmax += rand(1,4) + usr.totalcon
			usr.skill += 2 + usr.totalint
		if(usr.race=="Human")
			usr.skill += 1
		if(usr.class == "Fighter" || usr.class == "Barbarian" || usr.class == "Paladin" || usr.class == "Ranger")
			baseatk1 += 1
			if(usr.level >5)
				baseatk2 +=1
			if(usr.level >10)
				baseatk3 +=1
			if(usr.level >15)
				baseatk4 +=1
		if(usr.class == "Cleric" || usr.class == "Druid" || usr.class == "Rogue" || usr.class == "Bard" || usr.class == "Monk")
			baseatk1 += 1
			if(usr.level==4)
				baseatk1 -= 1
			if(usr.level>7)
				baseatk2 +=1
			if(usr.level==8)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level>14)
				baseatk3 +=1
			if(usr.level==12)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level==16)
				baseatk1 -= 1
				baseatk2 -= 1
				baseatk3 -= 1
		if(usr.class == "Wizard" || usr.class == "Sorcerer")
			baseatk1 += 1
			if(usr.level>11)
				baseatk2 += 1
			if(usr.level==2)
				baseatk1 -= 1
			if(usr.level==4)
				baseatk1 -= 1
			if(usr.level==6)
				baseatk1 -= 1
			if(usr.level==8)
				baseatk1 -= 1
			if(usr.level==10)
				baseatk1 -= 1
			if(usr.level==12)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level==14)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level==16)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level==18)
				baseatk1 -= 1
				baseatk2 -= 1
			if(usr.level==20)
				baseatk1 -= 1
				baseatk2 -= 1
		usr.report_scores()
		usr.CRoom.who << "<font color=red>[usr.name]</font> has gained a level!"

	var
		strview = ""
		dexview = ""
		intview = ""
		chaview = ""