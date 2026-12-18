mob/admin/
	verb
		GM_eradicate(atom/M as mob|obj|turf in world)
			set name = "Eradicate"
			set desc = "(target) Destroy an mob, obj, or turf"
			set category = "DM"
			var/mob/mob = M
			if(istype(mob) && mob.key)

				if(mob == src) //don't let people delete themselves!
					return


				//If they input yes,
				if((input("Are you sure?") in list("Yes","No")) == "Yes")
					var/reason = input("Enter a reason if desired.","Reason?") as \
						null|text
					if(reason)
						//This just randomly chooses some "flavour" text.  Your reason should generally
						//be generic, not suited to any of these, because otherwise it won't make any
						//sense.
						//An alternate implementation is beneath these.

						///*
						world << pick(
							"A giant hand swoops down to the ground, plucks [mob] into the sky, and \
							promptly tosses \him away, whilst shouting <b>\"[reason]\"</b>",
							"A vat of liquid nitrogen materialises from nowhere and dumps itself on [mob].  \
							The label reads, <b>\"[reason]\"</b>",
							"[mob] looks up to see a giant hand.  It grabs \him between its fingers and \
							smushes him like an ant, booming <b>\"[reason]\"</b>",
							"[mob] turns around to see a sniper in the bushes, who promptly puts a hole \
							through \his head and says, <b>\"[reason]\"</b>",
							"An arrow suddenly flies straight through [mob]'s heart.  A note attached to \
							the arrow says, <b>\"[reason]\"</b>",
							"[mob]'s eyes glaze over as a scroll appears in front of \him that reads \
							<b>\"[reason]\"</b>  [mob] promptly screams and then vanishes.",
							"[mob], suddenly compelled by supernatural forces, writes <b>\"[reason]\"</b> \
							in the dirt before committing suicide.",
							"A giant sneaker, probably Nike or Reebok, suddenly lands square on top of \
							[mob].  A Post-it Note attached to the side reads <b>\"[reason]\"</b>")
						//*/

						//If you want, remove two slashes before the /* and */ above, and then remove
						//the // on the following line, to have a generic bland boot message.
						//world << "[src] boots [M] from the world: <b>[reason]</b>"

					else
						///*
						world << pick(
							"[mob] suddenly suffers multiple simultaneous heart attacks and collapses \
							into a writhing mass of gurgling goo, which drains away into the ground.",
							"A giant pit opens in the ground, swallowing [mob] in eternal hellfire, before \
							it slams shut once again.",
							"An AH-64 Apache Longbow swoops over the horizon and guns down [mob] with \
							its chaingun.",
							"A glittering golden dragon appears from nowhere, screaming like a banshee, \
							eats [mob] in an instant, and vanishes before anyone is any the wiser.",
							"[mob] screams as a chestburster erupts from \his internal organs.  The alien \
							hisses slowly before both [mob] and the creature suddenly vanish.",
							"[mob] involuntarily puts \his fingers in \his ears, shouts \"Armageddon!\", \
							and explodes, Lemmings-style.",
							"[mob] glances up to see a meteor come crashing down on \him, splattering \him \
							to pieces.",
							"An Klingon D7 Cruiser launches a photon torpedo at [mob] before recloaking and \
							warping away.")
						//*/

						//If you want, remove two slashes before the /* and */ above, and then remove
						//the // on the following line, to have a generic bland boot message.
						//world << "[src] boots [M] from the world.</b>"


					if(mob.client) del(mob.client)
					if(mob) del(mob)

			else
				del(M)
		GM_edit(atom/O in world)
			set name = "Edit Stats"
			set desc = "(object) Modify/examine the variables of any object"
			set category = "DM"
			var/html = "<html><body bgcolor=gray text=#CCCCCC link=white vlink=white alink=white>"
			var/variables[0]

			html += "<h3 align=center>[O.name] ([O.type])</h3>"

			html += "<table width=100%>\n"
			html += "<tr>"
			html += "<td>VARIABLE NAME</td>"
			html += "<td>PROBABLE TYPE</td>"
			html += "<td>CURRENT VALUE</td>"
			html += "</tr>\n"
			for(var/X in O.vars) variables += X

			//Protect the key var for mobs, since that's a pretty important var!  We don't
			//want GMs editing players' keys and disconnecting them from their character,
			//after all.
			variables -= "key"

			//Protect the top-secret _temp_gm var!  This is used internally only.
			variables -= "_temp_gm"
			//Prevent this one, too.  GMs should use the GM_movement verb so they are aware.
			variables -= "_GM_lockmove"

			//Also protect these lists because you should never edit lists directly.
			//(And, because s_admin isn't capable of editing lists, and never will be.)
			variables -= "contents"
			variables -= "overlays"
			variables -= "underlays"
			variables -= "verbs"
			variables -= "vars"
			variables -= "group"

			for(var/X in variables)
				html += "<tr>"
				html += "<td><a href=byond://?src=\ref[O];action=edit;var=[X]>"
				html += X
				html += "</a>"
				if(!issaved(O.vars[X]) || istype(X,/list))
					html += " <font color=red>(*)</font></td>"
				else html += "</td>"

				html += "<td>[DetermineVarType(O.vars[X])]</td>"
				html += "<td>[DetermineVarValue(O.vars[X])]</td>"
				html += "</tr>"
			html += "</table>"

			html += "<br><br><font color=red>(*)</font> A warning is given when a variable \
				may potentially cause an error if modified.  If you ignore that warning and \
				continue to modify the variable, you alone are responsible for whatever \
				mayhem results!</body></html>"
			usr << browse(html)
proc/ReportDate(time)
	var/format = "hh:mm:ss MM/DD/YYYY"
	return time2text(time, format)

proc/ReportTime(time)
	time = round(world.time/10, 1) //round to the nearest second
	var/hours = round(time / 3600)
	time %= 3600
	var/minutes = round(time / 60)
	time %= 60
	if(minutes < 10) minutes = "0[minutes]"
	if(time < 10) time = "0[time]"
	return "[hours]:[minutes]:[time]"

proc/DetermineVarType(variable)
	if(istext(variable)) return "Text"
	if(isloc(variable)) return "Atom"
	if(isnum(variable)) return "Num"
	if(isicon(variable)) return "Icon"
	if(istype(variable,/datum)) return "Type (or datum)"
	if(isnull(variable)) return "(Null)"
	return "(Unknown)"

proc/DetermineVarValue(variable)
	if(istext(variable)) return "\"[variable]\""
	if(isloc(variable)) return "<i>[variable:name]</i> ([variable:type])"
	if(isnum(variable))
		var/return_val = num2text(variable,13)
		switch(variable)
			if(0) return_val  += "<font size=1> (FALSE)</font>"
			if(1) return_val  += "<font size=1> (TRUE, NORTH, or AREA_LAYER)</font>"
			if(2) return_val  += "<font size=1> (SOUTH or TURF_LAYER)</font>"
			if(3) return_val  += "<font size=1> (OBJ_LAYER)</font>"
			if(4) return_val  += "<font size=1> (EAST or MOB_LAYER)</font>"
			if(5) return_val  += "<font size=1> (NORTHEAST or FLOAT_LAYER)</font>"
			if(6) return_val  += "<font size=1> (SOUTHEAST)</font>"
			if(8) return_val  += "<font size=1> (WEST)</font>"
			if(9) return_val  += "<font size=1> (NORTHWEST)</font>"
			if(10) return_val += "<font size=1> (SOUTHWEST)</font>"
		return return_val
	if(isnull(variable)) return "null"

	return "- [variable] -"


atom/Topic(href,href_list[])
	switch(href_list["action"])
		if("edit")
			var/variable = href_list["var"]


			var/class = input(usr,"Change [variable] to what?","Variable Type") as null|anything \
				in list("text","num","type","reference","icon","file","restore to default")

			if(!class) return

			switch(class)
				if("restore to default")
					src.vars[variable] = initial(src.vars[variable])
				if("text")
					src.vars[variable] = input("Enter new text:","Text",src.vars[variable]) as text
				if("num")
					src.vars[variable] = input("Enter new number:","Num",src.vars[variable]) as num
				if("type")
					src.vars[variable] = input("Enter type:","Type",src.vars[variable]) \
						in typesof(/atom)
				if("reference")
					src.vars[variable] = input("Select reference:","Reference", \
						src.vars[variable]) as mob|obj|turf|area in world
				if("file")
					src.vars[variable] = input("Pick file:","File",src.vars[variable]) \
						as file
				if("icon")
					src.vars[variable] = input("Pick icon:","Icon",src.vars[variable]) \
						as icon

			usr:GM_edit(src)

	. = ..()

