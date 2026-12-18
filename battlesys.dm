mob/verb
	battle(mob/m in usr.CRoom.who)
		set name = "Weapon Attack"
		set category = "Attack"
		if(usr.CRoom.name == "Dragon's Tavern")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Shops")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Guilds")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.allowbattle == 1)
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(m == usr)
			usr << "<font color=red>Why fight yourself?</font>"
		else if(usr.battletime != 100)
			usr << "<font color=red>Your not ready to make a move yet.</font>"
		else
			usr.battletime = 0
			if(usr.class == "Monk")
				if(usr.righthand == null)
					usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk1 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice)
			else
				usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice)

			if(m.class == "Monk")
				if(usr.body == null)
					m.defend = 10 + m.monkac + m.totalwis
				else
					if(m.totaldex > maxdexlimit)
						m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
			else
				m.defend = 10 + m.ac + m.totaldex + armourbonus
			usr.totaldamage = m.defend - usr.damage
			if(usr.totaldamage <= 0)
				usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st [usr.style]  at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
			if(usr.totaldamage > 0)
				var roll = rand(1,20)
				if(roll==20)
					m.hp -= usr.totaldamage * usr.critical
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st CRITICAL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage*2] damage."
				else
					m.hp -= usr.totaldamage
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage] damage."
			player2deathcheck(usr,m)
			usr.battletime = 0

	battle2(mob/m in usr.CRoom.who)
		set name = "Dash Attack"
		set category = "Attack"
		if(usr.CRoom.name == "Dragon's Tavern")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Guilds")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Shops")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.allowbattle == 1)
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(m == usr)
			usr << "<font color=red>Why fight yourself?</font>"
		else if(usr.battletime != 100)
			usr << "<font color=red>Your not ready to make a move yet.</font>"
		else
			usr.battletime = -50
			if(usr.class == "Monk")
				if(usr.righthand == null)
					usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk1 + rand(usr.damageRoll,usr.damageDice) + rand(1,5)
				else
					usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice) + rand(1,5)
			else
				usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice) + rand(1,5)

			if(m.class == "Monk")
				if(usr.body == null)
					m.defend = 10 + m.monkac + m.totalwis + rand(1,5)
				else
					if(m.totaldex > maxdexlimit)
						m.defend = 10 + m.ac + m.maxdexlimit + armourbonus + rand(1,5)
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus + rand(1,5)
			else
				m.defend = 10 + m.ac + m.totaldex + armourbonus + rand(1,5)
			usr.totaldamage = m.defend - usr.damage
			if(usr.totaldamage <= 0)
				usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st DASH [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
			if(usr.totaldamage > 0)
				var roll = rand(1,20)
				if(roll==20)
					m.hp -= usr.totaldamage * usr.critical
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st DASH CRITICAL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage*2] damage."
				else
					m.hp -= usr.totaldamage
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st DASH [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage] damage."
			player2deathcheck(usr,m)
			usr.battletime = -50

	battle3(mob/m in usr.CRoom.who)
		set name = "Full Attack"
		set category = "Attack"
		if(usr.CRoom.name == "Dragon's Tavern")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Guilds")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.name == "Shops")
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(usr.CRoom.allowbattle == 1)
			usr << "<font color=red>No fights are allowed in the [usr.CRoom].</font>"
		else if(m == usr)
			usr << "<font color=red>Why fight yourself?</font>"
		else if(usr.battletime != 100)
			usr << "<font color=red>Your not ready to make a move yet.</font>"
		else
			usr.battletime = -100
			if(usr.class == "Monk")
				if(usr.righthand == null)
					usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk1 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice)
			else
				usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damageRoll,usr.damageDice)

			if(m.class == "Monk")
				if(usr.body == null)
					m.defend = 10 + m.monkac + m.totalwis
				else
					if(m.totaldex > maxdexlimit)
						m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
			else
				m.defend = 10 + m.ac + m.totaldex + armourbonus
			usr.totaldamage = m.defend - usr.damage
			if(usr.totaldamage <= 0)
				usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
			if(usr.totaldamage > 0)
				var roll = rand(1,20)
				if(roll==20)
					m.hp -= usr.totaldamage * usr.critical
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st CRITICAL FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage*2] damage."
				else
					m.hp -= usr.totaldamage
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage] damage."

			if(usr.damage2Roll > 0)
				if(usr.class == "Monk")
					if(usr.righthand == null)
						usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk1 + rand(usr.damage2Roll,usr.damage2Dice)
					else
						usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damage2Roll,usr.damage2Dice)
				else
					usr.damage = rand(1,20) + usr.baseatk1 + rand(usr.damage2Roll,usr.damage2Dice)

				if(m.class == "Monk")
					if(usr.body == null)
						m.defend = 10 + m.monkac + m.totalwis
					else
						if(m.totaldex > maxdexlimit)
							m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
						else
							m.defend = 10 + m.ac + m.totaldex + armourbonus
				else
					m.defend = 10 + m.ac + m.totaldex + armourbonus
				usr.totaldamage = m.defend - usr.damage
				if(usr.totaldamage <= 0)
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st FULL DOUBLE [usr.style]  at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
				if(usr.totaldamage > 0)
					var roll = rand(1,20)
					if(roll==20)
						m.hp -= usr.totaldamage * usr.critical
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st CRITICAL FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage*2] damage."
					else
						m.hp -= usr.totaldamage
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 1st FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font>  for [usr.totaldamage] damage."


			if(usr.baseatk2 > 0)
				if(usr.class == "Monk")
					if(usr.righthand == null)
						usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk2 + rand(usr.damageRoll,usr.damageDice)
					else
						usr.damage = rand(1,20) + usr.baseatk2 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk2 + rand(usr.damageRoll,usr.damageDice)

				if(m.class == "Monk")
					if(usr.body == null)
						m.defend = 10 + m.monkac + m.totalwis
					else
						if(m.totaldex > maxdexlimit)
							m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
						else
							m.defend = 10 + m.ac + m.totaldex + armourbonus
				else
					m.defend = 10 + m.ac + m.totaldex + armourbonus
				usr.totaldamage = m.defend - usr.damage
				if(usr.totaldamage <= 0)
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
				if(usr.totaldamage > 0)
					var roll = rand(1,20)
					if(roll==20)
						m.hp -= usr.totaldamage * usr.critical
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd CRITICAL FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
					else
						m.hp -= usr.totaldamage
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."

				if(usr.damage2Roll > 0)
					if(usr.class == "Monk")
						if(usr.righthand == null)
							usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk2 + rand(usr.damage2Roll,usr.damage2Dice)
						else
							usr.damage = rand(1,20) + usr.baseatk2 + rand(usr.damage2Roll,usr.damage2Dice)
					else
						usr.damage = rand(1,20) + usr.baseatk2 + rand(usr.damage2Roll,usr.damage2Dice)

					if(m.class == "Monk")
						if(usr.body == null)
							m.defend = 10 + m.monkac + m.totalwis
						else
							if(m.totaldex > maxdexlimit)
								m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
							else
								m.defend = 10 + m.ac + m.totaldex + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
					usr.totaldamage = m.defend - usr.damage
					if(usr.totaldamage <= 0)
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
					if(usr.totaldamage > 0)
						var roll = rand(1,20)
						if(roll==20)
							m.hp -= usr.totaldamage * usr.critical
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd CRITICAL FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
						else
							m.hp -= usr.totaldamage
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 2nd DOUBLE FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."



			if(usr.baseatk3 > 0)
				if(usr.class == "Monk")
					if(usr.righthand == null)
						usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk3 + rand(usr.damageRoll,usr.damageDice)
					else
						usr.damage = rand(1,20) + usr.baseatk3 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk3 + rand(usr.damageRoll,usr.damageDice)

				if(m.class == "Monk")
					if(usr.body == null)
						m.defend = 10 + m.monkac + m.totalwis
					else
						if(m.totaldex > maxdexlimit)
							m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
						else
							m.defend = 10 + m.ac + m.totaldex + armourbonus
				else
					m.defend = 10 + m.ac + m.totaldex + armourbonus
				usr.totaldamage = usr.defend - usr.damage
				if(usr.totaldamage <= 0)
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
				if(usr.totaldamage > 0)
					var roll = rand(1,20)
					if(roll==20)
						m.hp -= usr.totaldamage * usr.critical
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd FULL CRITICAL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
					else
						m.hp -= usr.totaldamage
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."

				if(usr.damage2Roll > 0)
					if(usr.class == "Monk")
						if(usr.righthand == null)
							usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk3 + rand(usr.damage2Roll,usr.damage2Dice)
						else
							usr.damage = rand(1,20) + usr.baseatk3 + rand(usr.damage2Roll,usr.damage2Dice)
					else
						usr.damage = rand(1,20) + usr.baseatk3 + rand(usr.damage2Roll,usr.damage2Dice)

					if(m.class == "Monk")
						if(usr.body == null)
							m.defend = 10 + m.monkac + m.totalwis
						else
							if(m.totaldex > maxdexlimit)
								m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
							else
								m.defend = 10 + m.ac + m.totaldex + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
					usr.totaldamage = m.defend - usr.damage
					if(usr.totaldamage <= 0)
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
					if(usr.totaldamage > 0)
						var roll = rand(1,20)
						if(roll==20)
							m.hp -= usr.totaldamage * usr.critical
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd CRITICAL FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
						else
							m.hp -= usr.totaldamage
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 3rd FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."


			if(usr.baseatk4 > 0)
				if(usr.class == "Monk")
					if(usr.righthand == null)
						usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk4 + rand(usr.damageRoll,usr.damageDice)
					else
						usr.damage = rand(1,20) + usr.baseatk4 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk4 + rand(usr.damageRoll,usr.damageDice)

				if(m.class == "Monk")
					if(usr.body == null)
						m.defend = 10 + m.monkac + m.totalwis
					else
						if(m.totaldex > maxdexlimit)
							m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
						else
							m.defend = 10 + m.ac + m.totaldex + armourbonus
				else
					m.defend = 10 + m.ac + m.totaldex + armourbonus
				usr.totaldamage = m.defend - usr.damage
				if(usr.totaldamage <= 0)
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
				if(usr.totaldamage > 0)
					var roll = rand(1,20)
					if(roll==20)
						m.hp -= usr.totaldamage * usr.critical
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th CRITICAL FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
					else
						m.hp -= usr.totaldamage
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."

				if(usr.damage2Roll > 0)
					if(usr.class == "Monk")
						if(usr.righthand == null)
							usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk4 + rand(usr.damage2Roll,usr.damage2Dice)
						else
							usr.damage = rand(1,20) + usr.baseatk4 + rand(usr.damage2Roll,usr.damage2Dice)
					else
						usr.damage = rand(1,20) + usr.baseatk4 + rand(usr.damage2Roll,usr.damage2Dice)

					if(m.class == "Monk")
						if(usr.body == null)
							m.defend = 10 + m.monkac + m.totalwis
						else
							if(m.totaldex > maxdexlimit)
								m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
							else
								m.defend = 10 + m.ac + m.totaldex + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
					usr.totaldamage = m.defend - usr.damage
					if(usr.totaldamage <= 0)
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
					if(usr.totaldamage > 0)
						var roll = rand(1,20)
						if(roll==20)
							m.hp -= usr.totaldamage * usr.critical
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th CRITICAL FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
						else
							m.hp -= usr.totaldamage
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 4th FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."


			if(usr.baseatk5 > 0)
				if(usr.class == "Monk")
					if(usr.righthand == null)
						usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk5 + rand(usr.damageRoll,usr.damageDice)
					else
						usr.damage = rand(1,20) + usr.baseatk5 + rand(usr.damageRoll,usr.damageDice)
				else
					usr.damage = rand(1,20) + usr.baseatk5 + rand(usr.damageRoll,usr.damageDice)

				if(m.class == "Monk")
					if(usr.body == null)
						m.defend = 10 + m.monkac + m.totalwis
					else
						if(m.totaldex > maxdexlimit)
							m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
						else
							m.defend = 10 + m.ac + m.totaldex + armourbonus
				else
					m.defend = 10 + m.ac + m.totaldex + armourbonus
				usr.totaldamage = m.defend - usr.damage
				if(usr.totaldamage <= 0)
					usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
				if(usr.totaldamage > 0)
					var roll = rand(1,20)
					if(roll==20)
						m.hp -= usr.totaldamage * usr.critical
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th CRITICAL FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
					else
						m.hp -= usr.totaldamage
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th FULL [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."

				if(usr.damage2Roll > 0)
					if(usr.class == "Monk")
						if(usr.righthand == null)
							usr.damage = rand(1,usr.monkdiceatk) + usr.monkbaseatk5 + rand(usr.damage2Roll,usr.damage2Dice)
						else
							usr.damage = rand(1,20) + usr.baseatk5 + rand(usr.damage2Roll,usr.damage2Dice)
					else
						usr.damage = rand(1,20) + usr.baseatk5 + rand(usr.damage2Roll,usr.damage2Dice)

					if(m.class == "Monk")
						if(usr.body == null)
							m.defend = 10 + m.monkac + m.totalwis
						else
							if(m.totaldex > maxdexlimit)
								m.defend = 10 + m.ac + m.maxdexlimit + armourbonus
							else
								m.defend = 10 + m.ac + m.totaldex + armourbonus
					else
						m.defend = 10 + m.ac + m.totaldex + armourbonus
					usr.totaldamage = m.defend - usr.damage
					if(usr.totaldamage <= 0)
						usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> failed."
					if(usr.totaldamage > 0)
						var roll = rand(1,20)
						if(roll==20)
							m.hp -= usr.totaldamage * usr.critical
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th CRITICAL FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage*2] damage."
						else
							m.hp -= usr.totaldamage
							usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>'s 5th FULL DOUBLE [usr.style] at <font color=RED>[m]</font> with <font color=RED>[usr.weapon]</font> for [usr.totaldamage] damage."
			player2deathcheck(usr,m)
			usr.battletime = -100


mob/proc
	player2deathcheck(mob/player1 as mob,mob/player2 as mob)
		if(player2.hp <= 0)
			player1.hp = player1.hpmax
			player2.hp = 1
			player1.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[player1]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[player1]</font> defeats <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[player2]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[player2]</font> in a duel."
			player2.<< "Your Defeated by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[player1]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[player1]</font> in a duel."
			player1.xp += rand(1,20) + 50 * player2.level
			player1.gold += (player2.gold/2)
			player2.gold -= player2.gold/2
			player2.xp -= player2.xp/2
			player1.gold = round(player1.gold)
			player2.gold = round(player2.gold)
			player2.CRoom.Leave(player2)
			player1.kills += 1
			player2.killed += 1
			var/room/r=FindRoom(DEFAULT_ROOM)
			r.Join(player2)
			player2.CRoom=r

			player1.checkxp()

		else
			return ..()
