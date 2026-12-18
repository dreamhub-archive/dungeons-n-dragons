mob
	var
		alchemy
		animalempathy
		appraise
		balance
		bluff
		climb
		concentration
		craft
		decipherscript
		diplomacy
		disabledevice
		disguise
		escapeartist
		forgery
		gatherinformation
		handleanimal
		heal
		hide
		innuendo
		intimidate
		intuitdirection
		jump
		knowledgearcana
		knowledgereligion
		knowledgenature
		knowledgeallskills
		listen
		movesilently
		openlock
		perform
		pickpocket
		profession
		readlips
		ride
		scry
		search
		sensemotive
		speaklanguage
		spellcraft
		spot
		swim
		tumble
		usemagicdevice
		userope
		wildernesslore
	proc/resetskills()
		alchemy = 0
		animalempathy = 0
		appraise = 0
		balance = 0
		bluff = 0
		climb = 0
		concentration = 0
		craft = 0
		decipherscript = 0
		diplomacy = 0
		disabledevice = 0
		disguise = 0
		escapeartist = 0
		forgery = 0
		gatherinformation = 0
		handleanimal = 0
		heal = 0
		hide = 0
		innuendo = 0
		intimidate = 0
		intuitdirection = 0
		jump = 0
		knowledgearcana = 0
		knowledgereligion = 0
		knowledgenature = 0
		knowledgeallskills = 0
		listen = 0
		movesilently = 0
		openlock = 0
		perform = 0
		pickpocket = 0
		profession = 0
		readlips = 0
		ride = 0
		scry = 0
		search = 0
		sensemotive = 0
		speaklanguage = 0
		spellcraft = 0
		spot = 0
		swim = 0
		tumble = 0
		usemagicdevice = 0
		userope = 0
		wildernesslore = 0




mob/shops/verb
	skillmonger5()
		set name = "The Wizards Circle"
		set category = "Guilds"
		switch(input("Welcome to the Guild,Which skill do you wish to train?[usr.skill]pts","Choice","Alchemy") in list("Alchemy","Concentration","Gather Information","Knowledge Arcana","Knowledge All Skills","Read Lips","Sense Motive","Spell Craft","Tumble","Usemagicdevice","Leave Guild"))
			if("Alchemy")
				if(usr.skill > 0)
					if(usr.alchemy >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.alchemy += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Concentration")
				if(usr.skill > 0)
					if(usr.concentration >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.concentration += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Gather Information")
				if(usr.skill > 0)
					if(usr.gatherinformation >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.gatherinformation += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Knowledge Arcana")
				if(usr.skill > 0)
					if(usr.knowledgearcana >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.knowledgearcana += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Knowledge All Skills")
				if(usr.skill > 0)
					if(usr.knowledgeallskills >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.knowledgeallskills += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Read Lips")
				if(usr.class == "Rogue")
					if(usr.skill > 0)
						if(usr.readlips >= 10)
							usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
						else
							usr.readlips += 1
							usr.skill -= 1
					else
						usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Your not Allowed to learn That Sire.\""
			if("Sense Motive")
				if(usr.skill > 0)
					if(usr.sensemotive >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.sensemotive += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Spell Craft")
				if(usr.skill > 0)
					if(usr.spellcraft >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.spellcraft += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Tumble")
				if(usr.skill > 0)
					if(usr.tumble >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.tumble += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Usemagicdevice")
				if(usr.class == "Bard" || usr.class == "Rogue")
					if(usr.skill > 0)
						if(usr.usemagicdevice >= 10)
							usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
						else
							usr.usemagicdevice += 1
							usr.skill -= 1
					else
						usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Your not Allowed to learn That Sire.\""
	skillmonger4()
		set name = "The BrotherHood"
		set category = "Guilds"
		switch(input("Welcome to the Guild,Which skill do you wish to train?[usr.skill]pts","Choice","Appraise") in list("Appraise","Disable Device","Disguise","Escape Artist","Bluff","Listen","Pickpocket","Profession","Openlock","Move Silently","Scry","Forgery","Hide","Intimidate","Leave Guild"))
			if("Appraise")
				if(usr.skill > 0)
					if(usr.appraise >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.appraise += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Disable Device")
				if(usr.skill > 0)
					if(usr.disabledevice >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.disabledevice += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Disguise")
				if(usr.skill > 0)
					if(usr.disguise >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.disguise += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Escape Artist")
				if(usr.skill > 0)
					if(usr.escapeartist >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.escapeartist += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Bluff")
				if(usr.skill > 0)
					if(usr.bluff >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.bluff += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Listen")
				if(usr.skill > 0)
					if(usr.listen >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.listen += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Pickpocket")
				if(usr.skill > 0)
					if(usr.pickpocket >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.pickpocket += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Profession")
				if(usr.skill > 0)
					if(usr.profession >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.profession += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Openlock")
				if(usr.skill > 0)
					if(usr.openlock >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.openlock += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Move Silently")
				if(usr.skill > 0)
					if(usr.movesilently >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.movesilently += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Scry")
				if(usr.class == "Bard" || usr.class == "Cleric" || usr.class == "Druid" || usr.class == "Sorcerer" || usr.class == "Wizard")
					if(usr.skill > 0)
						if(usr.scry >= 10)
							usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
						else
							usr.scry += 1
							usr.skill -= 1
					else
						usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Your not Allowed to learn That Sire.\""
			if("Forgery")
				if(usr.skill > 0)
					if(usr.forgery >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.forgery += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Hide")
				if(usr.skill > 0)
					if(usr.hide >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.hide += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Intimidate")
				if(usr.skill > 0)
					if(usr.intimidate >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.intimidate += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
	skillmonger3()
		set name = "Holy Crusaders"
		set category = "Guilds"
		switch(input("Welcome to the Guild,Which skill do you wish to train?[usr.skill]pts","Choice","Decipher Script") in list("Decipher Script","Diplomacy","Knowledge Religion","Speak Language","Perform","Heal","Leave Guild"))
			if("Decipher Script")
				if(usr.class == "Bard" || usr.class == "Rogue")
					if(usr.skill > 0)
						if(usr.decipherscript >= 10)
							usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
						else
							usr.decipherscript += 1
							usr.skill -= 1
					else
						usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Your not Allowed to learn That Sire.\""
			if("Diplomacy")
				if(usr.skill > 0)
					if(usr.diplomacy >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.diplomacy += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Knowledge Religion")
				if(usr.skill > 0)
					if(usr.knowledgereligion >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.knowledgereligion += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Speak Language")
				if(usr.skill > 0)
					if(usr.speaklanguage >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.speaklanguage += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Perform")
				if(usr.skill > 0)
					if(usr.perform >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.perform += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Heal")
				if(usr.skill > 0)
					if(usr.heal >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.heal += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""

	skillmonger2()
		set name = "Protectors of Nature"
		set category = "Guilds"
		switch(input("Welcome to the Guild,Which skill do you wish to train?[usr.skill]pts","Choice","Animal Empathy") in list("Animal Empathy","Handle Animal","Intuit Direction","Knowledge Nature","Search","Spot","Use Rope","Wilderness Lore","Leave Guild"))
			if("Animal Empathy")
				if(usr.class == "Ranger" || usr.class != "Druid")
					if(usr.skill > 0)
						if(usr.animalempathy >= 10)
							usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
						else
							usr.animalempathy += 1
							usr.skill -= 1
					else
						usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Your not Allowed to learn That Sire.\""
			if("Handle Animal")
				if(usr.skill > 0)
					if(usr.handleanimal >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.handleanimal += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Intuit Direction")
				if(usr.skill > 0)
					if(usr.intuitdirection >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.intuitdirection += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Knowledge Nature")
				if(usr.skill > 0)
					if(usr.knowledgenature >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.knowledgenature += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Search")
				if(usr.skill > 0)
					if(usr.search >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.search += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Spot")
				if(usr.skill > 0)
					if(usr.spot >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.spot += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Use Rope")
				if(usr.skill > 0)
					if(usr.userope >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.userope += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Wilderness Lore")
				if(usr.skill > 0)
					if(usr.wildernesslore >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.wildernesslore += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
	skillmonger()
		set name = "Adventurer's Guild"
		set category = "Guilds"
		switch(input("Welcome to the Guild,Which skill do you wish to train?[usr.skill]pts","Choice","Balance") in list("Balance","Climb","Craft","Jump","Innuendo","Ride","Swim","Leave Guild"))
			if("Balance")
				if(usr.skill > 0)
					if(usr.balance >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.balance += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Climb")
				if(usr.skill > 0)
					if(usr.climb >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.climb += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Craft")
				if(usr.skill > 0)
					if(usr.craft >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.craft += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Jump")
				if(usr.skill > 0)
					if(usr.jump >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.jump += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Innuendo")
				if(usr.skill > 0)
					if(usr.innuendo >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.innuendo += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Ride")
				if(usr.skill > 0)
					if(usr.ride >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.ride += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""
			if("Swim")
				if(usr.skill > 0)
					if(usr.swim >= 10)
						usr<<"<font color=red>Guild's Trainer</font>,\"You already mastered that skill.\""
					else
						usr.swim += 1
						usr.skill -= 1
				else
					usr << "<font color=red>Guild's Trainer</font>,\"Not Enough Skill points Sire.\""


