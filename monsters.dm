obj/NPC
	var
		message
	prototype
		name = "Proto Type"
		message = "Moooo"
		Click()
			usr << "[src] [usr] [message] [room]"
		New()
			.=..()
			spawn(1)
				Attack()


obj/proc
	Attack(var/mob/O in O.CRoom.who)
		world << "[O.CRoom.name] [src] [O]"
		sleep(20)
		Attack()


mob/admin/
	verb
		GM_create()
			set name = "Create"
			set desc = "() Create an object of any type"
			set category = "DM"
			var/html = "<html><body bgcolor=gray text=#CCCCCC link=white vlink=white alink=white>"
			var/L[] = typesof(/atom)
			for(var/X in L)
				switch("[X]")
					if("/mob/admin","/mob/BaseCamp/FirstTimePlayer","/mob/BaseCamp/ChoosingCharacter","/mob/BaseCamp","/mob/shops","/mob/spells","/obj","/turf","/area","/mob","/obj/food","/obj/armours","/obj/weapons","/atom", "/atom/movable", "/mob/GM_verbs", "/mob/master_GM_verbs",
						"/mob/admin_GM_verbs") continue //ignore options of these types
				html += "<a href=byond://?src=\ref[src];action=create;type=[X]>[X]</a><br>"

			usr << browse(html)

mob/Topic(href,href_list[])
	switch(href_list["action"])
		if("create")
			var/new_type = href_list["type"]
			var/atom/O = new new_type(src.loc)
			usr << "Created a new [O.name]."

			var/room/r=FindRoom(DEFAULT_ROOM)
			r.Join(O)
			//O.CRoom=r

	. = ..()
/*
mob
	verb
		test()
			var/room/r=FindRoom(DEFAULT_ROOM)
			r.Join(/obj/NPC/prototype)
			usr.CRoom=r
*/

