mob/spells/verb
	LightCure(mob/m in usr.CRoom.who)
		set name = "Light Cure"
		set category = "Spells"
		if(usr.battletime != 100)
			usr << "<font color=red>Your not ready to make a move yet.</font>"
		else
			usr.battletime = 0
			usr.CRoom.who << "<font color=red>[usr.name]</font> begans chanting a spell."
			usr.CRoom.who << "<font color=red>[usr.name]</font> casts Light Cure at <font color=red>[m.name]</font>"
			m.hp += rand(1,20) * usr.level
			if(m.hp>m.hpmax)
				m.hp = m.hpmax
			m << "<font color=red>You feel better all of a sudden.</font>"
			usr.battletime = 0
