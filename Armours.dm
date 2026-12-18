obj
	armours
		Click()
			equip(src)
		verb
			examine()
				set name = "Examine Item"
				set category = "Action"
				usr << "<font color=red>Name: [src]</font>"
				usr << "<font color=red>Pounds: [src.lb]</font>"
				usr << "<font color=red>Type: [src.armourtype] weight</font>"
				usr << "<font color=red>Defense: [src.armourbonus]</font>"
				usr << "<font color=red>Max Dex: [src.maxdexlimit]</font>"
				usr << "<font color=red>Spell Failure: [src.arcanepenalty]</font>"
			equip()
				set name = "Equip Item"
				set category = "Action"
				if(usr.battletime != 100)
					usr << "<font color=red>Your not ready to make a move yet.</font>"
				else
					if(src.armourtype=="Light")
						if(usr.body == null)
							usr.body = src
							usr.armourbonus = src.armourbonus
							usr.maxdexlimit = src.maxdexlimit
							usr.arcanepenalty = src.arcanepenalty
							src.suffix = "(equiped)"
							usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[src]</font>."
							usr.battletime = 50
						else if(usr.body != null)
							if(usr.body == src)
								usr.armourbonus = 0
								usr.maxdexlimit = 0
								usr.arcanepenalty = 0
								src.suffix = null
								usr.body = null
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[src]</font>."
							else
								usr << "<font color=red>Unequip [usr.body] first.</font>"

					if(src.armourtype=="Medium")
						if(usr.body == null)
							if(usr.class == "Druid" || usr.class == "Monk" || usr.class == "Rogue" || usr.class == "Wizard" || usr.class == "Sorcerer" || usr.class == "Cleric")
								usr << "<font color=red>Your class does not allow you to equip [src].</font>"
							else
								usr.body = src
								usr.armourbonus = src.armourbonus
								usr.maxdexlimit = src.maxdexlimit
								usr.arcanepenalty = src.arcanepenalty
								src.suffix = "(equiped)"
								usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[src]</font>."
								usr.battletime = 50
						else if(usr.body != null)
							if(usr.body == src)
								usr.armourbonus = 0
								usr.maxdexlimit = 0
								usr.arcanepenalty = 0
								src.suffix = null
								usr.body = null
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[src]</font>."
							else
								usr << "<font color=red>Unequip [usr.body] first.</font>"

					if(src.armourtype=="Heavy")
						if(usr.body == null)
							if(usr.class == "Ranger" ||usr.class == "Bard" ||usr.class == "Druid" || usr.class == "Monk" || usr.class == "Rogue" || usr.class == "Wizard" || usr.class == "Sorcerer" || usr.class == "Cleric")
								usr << "<font color=red>Your class does not allow you to equip [src].</font>"
							else
								usr.body = src
								usr.armourbonus = src.armourbonus
								usr.maxdexlimit = src.maxdexlimit
								usr.arcanepenalty = src.arcanepenalty
								src.suffix = "(equiped)"
								usr.CRoom.who << "<font color=red>[usr.name]</font> equips with a <font color=red>[src]</font>."
								usr.battletime = 50
						else if(usr.body != null)
							if(usr.body == src)
								usr.armourbonus = 0
								usr.maxdexlimit = 0
								usr.arcanepenalty = 0
								src.suffix = null
								usr.body = null
								usr.CRoom.who << "<font color=red>[usr.name]</font> unequips a <font color=red>[src]</font>."
							else
								usr << "<font color=red>Unequip [usr.body] first.</font>"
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

		paddedarmour
			name = "Padded Armour"
			armourtype = "Light"
			armourbonus = 1
			maxdexlimit = 8
			arcanepenalty = 5
			lb = 10
		leatherarmour
			name = "Leather Armour"
			armourtype = "Light"
			armourbonus = 2
			maxdexlimit = 6
			arcanepenalty = 10
			lb = 15
		stubbedarmour
			name = "Stubbed Armour"
			armourtype = "Light"
			armourbonus = 3
			maxdexlimit = 5
			arcanepenalty = 15
			lb = 20
		chainshirt
			name = "Chain Shirt"
			armourtype = "Light"
			armourbonus = 4
			maxdexlimit = 4
			arcanepenalty = 20
			lb = 25

