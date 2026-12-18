obj
	weapons
		Click()
			equip(src)
		verb
			examine()
				set name = "Examine Item"
				set category = "Action"
				usr << "<font color=red>Name: [src]</font>"
				usr << "<font color=red>Pounds: [src.lb]</font>"
				usr << "<font color=red>Type: [src.handed] Handed [src.weapontype] [src.attacktype] Weapon</font>"
				usr << "<font color=red>Damage: [src.damageRoll]d[src.damageDice]</font>"
				if(src.damageRoll > 0)
					usr << "<font color=red>Damage2: [src.damage2Roll]d[src.damage2Dice]</font>"
					usr << "<font color=red>Critical: [src.critical]</font>"
			equip()
				set name = "Equip Item"
				set category = "Action"
				if(usr.battletime != 100)
					usr << "<font color=red>Your not ready to make a move yet.</font>"
				else
					if(src.weapontype=="Simple")
						if(usr.righthand == null)
							usr.righthand = src
							usr.weapon = src.name
							usr.style = src.style
							usr.damageRoll = src.damageRoll
							usr.damageDice = src.damageDice
							usr.damage2Roll = src.damage2Roll
							usr.damage2Dice = src.damage2Dice
							usr.critical = src.critical
							usr.weapontype = src.weapontype
							usr.attacktype = src.attacktype
							usr.handed = src.handed
							src.suffix = "(equiped)"
							usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[usr.weapon]</font>."
							usr.battletime = 50
						else if(usr.righthand != null)
							if(usr.righthand == src)
								src.suffix = null
								usr.righthand = null
								usr.style = "Bludgeon"
								usr.weapontype = null
								usr.attacktype = null
								usr.handed = null
								usr.damageRoll = 0
								usr.damageDice = 0
								usr.damage2Roll = 0
								usr.damage2Dice = 0
								usr.critical = 2
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[usr.weapon]</font>."
								usr.weapon = "Bare Hands"
								usr.battletime = 50
							else
								usr << "<font color=red>Unequip [usr.righthand] first.</font>"
					if(src.weapontype=="Martial")
						if(usr.righthand == null)
							if(usr.class == "Druid" || usr.class == "Monk" || usr.class == "Rogue" || usr.class == "Wizard" || usr.class == "Sorcerer" || usr.class == "Cleric")
								usr << "<font color=red>Your class does not allow you to equip [src].</font>"
							else
								usr.righthand = src
								usr.weapon = src.name
								usr.style = src.style
								usr.damageRoll = src.damageRoll
								usr.damageDice = src.damageDice
								usr.damage2Roll = src.damage2Roll
								usr.damage2Dice = src.damage2Dice
								usr.critical = src.critical
								usr.weapontype = src.weapontype
								usr.attacktype = src.attacktype
								usr.handed = src.handed
								src.suffix = "(equiped)"
								usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[usr.weapon]</font>."
								usr.battletime = 50
						else if(usr.righthand != null)
							if(usr.righthand == src)
								src.suffix = null
								usr.righthand = null
								usr.style = "Bludgeon"
								usr.weapontype = null
								usr.attacktype = null
								usr.handed = null
								usr.damageRoll = 0
								usr.damageDice = 0
								usr.damage2Roll = 0
								usr.damage2Dice = 0
								usr.critical = 2
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[usr.weapon]</font>."
								usr.weapon = "Bare Hands"
								usr.battletime = 50
							else
								usr << "<font color=red>Unequip [usr.righthand] first.</font>"
					if(src.weapontype=="Exotic")
						if(usr.righthand == null)
							if(usr.class == "Druid" || usr.class == "Monk" || usr.class == "Rogue" || usr.class == "Wizard" || usr.class == "Sorcerer" || usr.class == "Cleric")
								usr << "<font color=red>Your class does not allow you to equip [src].</font>"
							else
								usr.righthand = src
								usr.weapon = src.name
								usr.style = src.style
								usr.damageRoll = src.damageRoll
								usr.damageDice = src.damageDice
								usr.damage2Roll = src.damage2Roll
								usr.damage2Dice = src.damage2Dice
								usr.critical = src.critical
								usr.weapontype = src.weapontype
								usr.attacktype = src.attacktype
								usr.handed = src.handed
								src.suffix = "(equiped)"
								usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[usr.weapon]</font>."
								usr.battletime = 50
						else if(usr.righthand != null)
							if(usr.righthand == src)
								src.suffix = null
								usr.righthand = null
								usr.style = "Bludgeon"
								usr.weapontype = null
								usr.attacktype = null
								usr.handed = null
								usr.damageRoll = 0
								usr.damageDice = 0
								usr.damage2Roll = 0
								usr.damage2Dice = 0
								usr.critical = 2
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[usr.weapon]</font>."
								usr.weapon = "Bare Hands"
								usr.battletime = 50
							else
								usr << "<font color=red>Unequip [usr.righthand] first.</font>"
			throw()
				set name = "Throw Item"
				set category = "Action"
				if(src.suffix != null)
					usr << "<font color=red>Unequip [src] first.</font>"
				else
					usr.CRoom.who << "<font color=red>[usr.name]</font> throws away a <font color=red>[src]</font>."
					del src
			give(mob/m in usr.CRoom.who)
				set name = "Give Item"
				set category = "Action"
				if(src.suffix != null)
					usr << "<font color=red>Unequip [src] first.</font>"
				else
					if(m == usr)
						usr.CRoom.who << "<font color=red>[usr.name]</font> fiddles with a <font color=red>[src]</font>."
					else
						usr.CRoom.who << "<font color=red>[usr.name]</font> gives a <font color=red>[src]</font> to <font color=red>[m.name]</font>."
						src.loc=m
			sellitem(mob/m in usr.CRoom.who,C as num)
				set name = "Sell Item"
				set category = "Action"
				if(src.suffix != null)
					usr << "<font color=red>Unequip [src] first.</font>"
				else
					if(m == usr)
						usr.CRoom.who << "<font color=red>[usr.name]</font> fiddles with a <font color=red>[src]</font>."
					else
						usr.CRoom.who << "<font color=red>[usr.name]</font> offers a <font color=red>[src]</font> to <font color=red>[m.name]</font> for <font color=red>[C]</font>."
						switch(input(m,"[usr] wishes to sell you a [src] for [C] Gold Coins.","Accept?","Yes") in list("Yes","No"))
							if("Yes")
								if(m.gold > C)
									src.loc=m
									m.gold -= C
									usr.CRoom.who << "<font color=red>[m]</font> accepts <font color=red>[usr.name]</font>'s offer."
								else
									usr.CRoom.who << "<font color=red>[m]</font> accepts <font color=red>[usr.name]</font>'s offer but does not have enough Gold."
							if("No")
								usr.CRoom.who << "<font color=red>[m]</font> rejects <font color=red>[usr.name]</font>'s offer."

		dagger
			name = "Dagger"
			style = "Pierce"
			lb = 2
			damageRoll = 1
			damageDice = 4
			critical = 3
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		spikedgaunlet
			name = "Spiked Gaunlet"
			style = "Pierce"
			lb = 2
			damageRoll = 1
			damageDice = 4
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		lightmace
			name = "Light Mace"
			style = "Bludgeon"
			lb = 6
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		sickle
			name = "Sickle"
			style = "Slash"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		halfspear
			name = "Halfspear"
			style = "Pierce"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 3
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		club
			name = "Club"
			style = "Bludgeon"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		heavymace
			name = "Heavy Mace"
			style = "Bludgeon"
			lb = 12
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		morningstar
			name = "Morning Star"
			style = "Bludgeon and Pierce"
			lb = 8
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		quarterstaff
			name = "Quarterstaff"
			style = "Bludgeon"
			lb = 4
			damageRoll = 1
			damageDice = 6
			damage2Roll = 1
			damage2Dice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 2
		shortspear
			name = "Shortspear"
			style = "Pierce"
			lb = 5
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Melee"
			weapontype = "Simple"
			handed = 1
		bustersword
			name = "Bustersword"
			style = "Slash"
			lb = 205
			damageRoll = 1
			damageDice = 20
			critical = 3
			attacktype = "Melee"
			weapontype = "Exotic"
			handed = 2
//Simple Melee Weapons
		lightcrossbow
			name = "Light Crossbow"
			style = "Piercing"
			lb = 6
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Ranged"
			weapontype = "Simple"
			handed = 1
		dart
			name = "Darts"
			style = "Piercing"
			lb = 10
			damageRoll = 1
			damageDice = 4
			critical = 2
			attacktype = "Ranged"
			weapontype = "Simple"
			handed = 1
		sling
			name = "Sling"
			style = "Bludgeon"
			lb = 5
			damageRoll = 1
			damageDice = 4
			critical = 2
			attacktype = "Ranged"
			weapontype = "Simple"
			handed = 1
		heavycrossbow
			name = "Heavy Crossbow"
			style = "Piercing"
			lb = 9
			damageRoll = 1
			damageDice = 10
			critical = 2
			attacktype = "Ranged"
			weapontype = "Simple"
			handed = 1
		javelin
			name = "Javelin"
			style = "Piercing"
			lb = 6
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Ranged"
			weapontype = "Simple"
			handed = 1
//Martial Melee Weapons
		throwingaxe
			name = "Throwing Axe"
			style = "Slash"
			lb = 4
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		lighthammer
			name = "Light Hammer"
			style = "Bludgeon"
			lb = 2
			damageRoll = 1
			damageDice = 4
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		handaxe
			name = "Hand Axe"
			style = "Slash"
			lb = 5
			damageRoll = 1
			damageDice = 6
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		lightlance
			name = "Light Lance"
			style = "Pierce"
			lb = 5
			damageRoll = 1
			damageDice = 6
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		lightpick
			name = "Light Pick"
			style = "Pierce"
			lb = 4
			damageRoll = 1
			damageDice = 4
			critical = 4
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		sap
			name = "Sap"
			style = "Bludgeon"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		shortsword
			name = "Short Sword"
			style = "Pierce"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1

//Medium Martial
		battleaxe
			name = "Battle Axe"
			style = "Slash"
			lb = 7
			damageRoll = 1
			damageDice = 8
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		lightflail
			name = "Light Flail"
			style = "Slash"
			lb = 5
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		heavylance
			name = "Heavy Lance"
			style = "Pierce"
			lb = 10
			damageRoll = 1
			damageDice = 8
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		longsword
			name = "Longsword"
			style = "Slash"
			lb = 4
			damageRoll = 1
			damageDice = 8
			critical = 4
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		heavypick
			name = "Heavy Pick"
			style = "Pierce"
			lb = 6
			damageRoll = 1
			damageDice = 6
			critical = 4
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		rapier
			name = "Rapier"
			style = "Pierce"
			lb = 3
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		scimitar
			name = "Scimitar"
			style = "Slash"
			lb = 4
			damageRoll = 1
			damageDice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		trident
			name = "Trident"
			style = "Pierce"
			lb = 5
			damageRoll = 1
			damageDice = 8
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		warhammer
			name = "Warhammer"
			style = "Bludgeon"
			lb = 8
			damageRoll = 1
			damageDice = 8
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2

//Heavy Martial
		falchion
			name = "Falchion"
			style = "Slash"
			lb = 16
			damageRoll = 2
			damageDice = 4
			damage2Roll = 2
			damage2Dice = 4
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		heavyflail
			name = "Heavy Flail"
			style = "Bludgeon"
			lb = 20
			damageRoll = 1
			damageDice = 10
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 1
		glaive
			name = "Glaive"
			style = "Slash"
			lb = 15
			damageRoll = 1
			damageDice = 10
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		greataxe
			name = "Great Axe"
			style = "Slash"
			lb = 20
			damageRoll = 1
			damageDice = 12
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		greatclub
			name = "Great Club"
			style = "Bludgeon"
			lb = 15
			damageRoll = 1
			damageDice = 10
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		greatsword
			name = "Great Sword"
			style = "Slash"
			lb = 15
			damageRoll = 1
			damageDice = 6
			damage2Roll = 1
			damage2Dice = 6
			critical = 2
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		guisarme
			name = "Guisarme"
			style = "Slash"
			lb = 15
			damageRoll = 1
			damageDice = 4
			damage2Roll = 1
			damage2Dice = 4
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		halberd
			name = "Halberd"
			style = "Pierce and Slash"
			lb = 15
			damageRoll = 1
			damageDice = 10
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		longspear
			name = "Longspear"
			style = "Pierce"
			lb = 9
			damageRoll = 1
			damageDice = 8
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		ransuer
			name = "Ransuer"
			style = "Pierce"
			lb = 15
			damageRoll = 1
			damageDice = 4
			damage2Roll = 1
			damage2Dice = 4
			critical = 3
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
		scythe
			name = "Scythe"
			style = "Pierce and Slash"
			lb = 12
			damageRoll = 1
			damageDice = 4
			damage2Roll = 1
			damage2Dice = 4
			critical = 4
			attacktype = "Melee"
			weapontype = "Martial"
			handed = 2
