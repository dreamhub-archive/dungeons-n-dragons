obj
	food
		var
			healrate
		Click()
			consume(src)
		verb
			consume()
				set name = "Consume Item"
				set category = "Action"
				if(usr.battletime != 100)
					usr << "<font color=red>Your not ready to make a move yet.</font>"
				else
					usr.hp += rand(1,src.healrate)
					usr.CRoom.who << "<font color=red>[usr]</font> consumes <font color=red>[src.name]</font>."
					if(usr.hp > usr.hpmax)
						usr.hp = usr.hpmax
					del src
					usr.battletime = 50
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

		mugale
			name = "Mug of Ale"
			lb = 1
			healrate = 4
		banquet
			name = "Banquet"
			lb = 5
			healrate = 20
		bread
			name = "Loaf of Bread"
			lb = 0.5
			healrate = 2
		cheese
			name = "Hunk of Cheese"
			lb = 0.8
			healrate = 2
		goodmeal
			name = "Good Meal"
			lb = 1
			healrate = 12
		commonmeal
			name = "Common Meal"
			lb = 0.8
			healrate = 6
		poormeal
			name = "Poor Meal"
			lb = 0.5
			healrate = 2
		meat
			name = "Chunk of Meat"
			lb = 0.6
			healrate = 2
		ration
			name = "Trail Ration"
			lb = 0.5
			healrate = 6
		commonwine
			name = "Common Wine in Pitcher"
			lb = 2
			healrate = 2
		finewine
			name = "Fine Wine in Bottle"
			lb = 1
			healrate = 12
