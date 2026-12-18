client
	script = "<STYLE>BODY {background: navy; color: aqua; font: georgia}.system {color: aqua} </STYLE>"
	command_prompt = ""
	command_text = ".alt "
var
	players=0
	maxallowplayers=50
	host=""
	motd="Dungeon And Dragons 3rd Edition is now Free for Downloading! :D Download it now"

world
	name = "Dungeon And Dragons 3E (Alpha)"
	status = "!"
	version = 0
	hub = "ProjectZero.DungeonAndDragons"
	loop_checks=0

var
	ADMIN_DENOTATOR= "(DM)"
	DEFAULT_ROOM = "Dragon's Tavern"
	DEFAULT_GUILD = "Guilds"
	DEFAULT_ARENA = "Battle Arena"
	DEFAULT_SHOP = "Shops"
	DEFAULT_KICK_ROOM = "Dungeon Cells"
	GLOBAL_ADMINS[]=list("Project Zero")
turf
	logo2
		name=""
		density = 0
		icon='logo.bmp'
		Click()
			usr << "<font color=red><u><b>Credits</u></b></font>"
			usr << "<font color=red><i>Wizards of the Coast(Dungeon & Dragons)</i></font>"
			usr << "<font color=red><i>Spuzzum(Smiley & Admin Code)</i></font>"
			usr << "<font color=red><i>Dan & Tom(Message Boards and Hub Score)</i></font>"
			usr << "<font color=red><i>Darkness(Spam Protector)</i></font>"
			usr << "<font color=red><i>Project Zero(Programmer & Creator)</i></font>"
			usr << "<font color=red><i>And you [usr.name].</i></font>"
var/room
room/var
	name
	pass
	mob/who[0]
	admins[0]
	reg=0
	maker=""
	topic="none"
	allowbattle=0

room/New(n,p,r=0,wmade="",t,u,b)
	name=n
	pass=p
	reg=r
	maker=wmade
	topic=t
	reg=u
	allowbattle=b
	admins.Add(GLOBAL_ADMINS)
	admins.Add(maker)
	..()
room/proc
	Join(mob/m)
		who += m
		Cast("<font color=GREEN>[m] walks into [name].</font>")
		m << "Entered to <font color=RED>[name]!</font>"
		m << "Topic:<font color=RED>[topic]</font>"
		if(name == "Shops")
			m.verbs += /mob/shops/verb/blacksmith
			m.verbs += /mob/shops/verb/blacksmith2
			m.verbs += /mob/shops/verb/blacksmith3
			m.verbs += /mob/shops/verb/wizardshop
			m.verbs += /mob/shops/verb/armoursmith
			m.verbs += /mob/shops/verb/rangesmith
			m.verbs += /mob/shops/verb/bank
		if(name == "Guilds")
			m.verbs += /mob/shops/verb/skillmonger
			m.verbs += /mob/shops/verb/skillmonger2
			m.verbs += /mob/shops/verb/skillmonger3
			m.verbs += /mob/shops/verb/skillmonger4
			m.verbs += /mob/shops/verb/skillmonger5
		if(name == "Dragon's Tavern")
			m.verbs += /mob/shops/verb/bartender
		if(admins.Find(m.client.key) != 0)
			m.verbs += /mob/admin/verb/Kick
			m.verbs += /mob/admin/verb/Warn
			m.verbs += /mob/admin/verb/op
			m.verbs += /mob/admin/verb/deop
			m.verbs += /mob/admin/verb/ModeR
			m.verbs += /mob/admin/verb/settopic
			m.verbs += /mob/admin/verb/event
			m.verbs += /mob/admin/verb/npc
			m.verbs += /mob/admin/verb/npc2
			m.verbs += /mob/admin/verb/stop_talkin
			m.verbs += /mob/admin/verb/let_talk
			m.verbs += /mob/admin/verb/SetAllowBattle
		if(m.key=="Project Zero")
			m.verbs += /mob/admin/verb/announce
			m.verbs += /mob/admin/verb/setmaxallowplayers
			m.verbs += /mob/admin/verb/reboot
			m.verbs += /mob/admin/verb/closeworld
			m.verbs += /mob/admin/verb/view_log
			m.verbs += /mob/admin/verb/save_log
			m.verbs += /mob/admin/verb/GM_eradicate
			m.verbs += /mob/admin/verb/GM_edit
			m.verbs += /mob/spells/verb/LightCure


	Leave(mob/m)
		who -= m
		m.verbs -= /mob/shops/verb/skillmonger
		m.verbs -= /mob/shops/verb/skillmonger2
		m.verbs -= /mob/shops/verb/skillmonger3
		m.verbs -= /mob/shops/verb/skillmonger4
		m.verbs -= /mob/shops/verb/skillmonger5
		m.verbs -= /mob/shops/verb/bank
		m.verbs -= /mob/shops/verb/bartender
		m.verbs -= /mob/shops/verb/blacksmith
		m.verbs -= /mob/shops/verb/blacksmith2
		m.verbs -= /mob/shops/verb/blacksmith3
		m.verbs -= /mob/shops/verb/armoursmith
		m.verbs -= /mob/shops/verb/wizardshop
		m.verbs -= /mob/shops/verb/rangesmith
		m.verbs -= /mob/admin/verb/Kick
		m.verbs -= /mob/admin/verb/Warn
		m.verbs -= /mob/admin/verb/op
		m.verbs -= /mob/admin/verb/deop
		m.verbs -= /mob/admin/verb/ModeR
		m.verbs -= /mob/admin/verb/settopic
		m.verbs -= /mob/admin/verb/announce
		m.verbs -= /mob/admin/verb/event
		m.verbs -= /mob/admin/verb/npc
		m.verbs -= /mob/admin/verb/npc2
		m.verbs -= /mob/admin/verb/stop_talkin
		m.verbs -= /mob/admin/verb/let_talk
		m.verbs -= /mob/admin/verb/SetAllowBattle
		m.verbs -= /mob/admin/verb/GM_eradicate
		m.verbs -= /mob/admin/verb/GM_edit
		Cast("<font color=GREEN>[m] walks out of [name].</font>")

	Cast(t as text)
		who << "<i>[t]</i>"


mob/proc
	battleguage()
		checkweight()
		if(usr.carryweight > usr.carryweightmax)
			usr.hp -= 1
			if(usr.hp < 2)
				usr.hp = 1
			usr << "<font color=red>You injure yourself for carrying more then you can handle!</font>"
		if(usr.battletime < 100)
			usr.battletime += rand(1,20)+usr.totaldex
		if(usr.battletime > 100)
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr.name]</font> is ready."
			usr.battletime = 100
		if(usr.battletime == 100)
			usr.battletime = 100
		spawn(20)
		battleguage()
	regenerate()
		if(usr.CRoom.name == "Dragon's Tavern")
			if(usr.hp < usr.hpmax)
				usr.hp += 1
			if(usr.hp > usr.hpmax)
				usr.hp = usr.hpmax
			if(usr.hp == usr.hpmax)
				usr.hp = usr.hpmax
			spawn(500)
			regenerate()
		else
			spawn(500)
			regenerate()
	checkweight()
		usr.carryweight = 0
		for(var/obj/O in usr)
			usr.carryweight += O.lb

var/room/rooms[0]

mob/var
	room/CRoom

mob/admin/verb
	event(T as message)
		set name = "Display Event"
		set category = "DM"
		usr.CRoom.who << "\[#\][T]"
	npc(N as text,T as text)
		set name = "NPC Converse"
		set category = "DM"
		usr.CRoom.who << "<font color=red>[N]</font>,\"[SGS_Filter_txt(T)]\""
	npc2(N as text,T as text)
		set name = "NPC Emote"
		set category = "DM"
		usr.CRoom.who << "*<font color=red>[N]</font>[SGS_Filter_txt(T)]*"

	Kick(mob/m in usr.CRoom.who, t as text)
		set name = "Kick User"
		set category = "DM"
		if(GLOBAL_ADMINS.Find(m.client.key) == 0)
			m << "<i>You have been kicked by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>:[t]</i>"
			m.CRoom.Leave(m)
			var/room/r = FindRoom(DEFAULT_KICK_ROOM)
			m.CRoom=r
			r.Join(m)
		else
			error(usr,"kick:[m]")

	Warn(mob/m in usr.CRoom.who, t as text)
		set name = "Warn User"
		set category = "DM"
		m << "<i>You have been warned by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>:[SGS_Filter_txt(t)]</i>"

	op(mob/m in usr.CRoom.who)
		set name = "Host User"
		set category = "DM"
		usr.CRoom.admins += m.client.key
		m.verbs += /mob/admin/verb/Kick
		m.verbs += /mob/admin/verb/Warn
		m.verbs += /mob/admin/verb/op
		m.verbs += /mob/admin/verb/deop
		m.verbs += /mob/admin/verb/ModeR
		m.verbs += /mob/admin/verb/settopic
		m.verbs += /mob/admin/verb/event
		m.verbs += /mob/admin/verb/npc
		m.verbs += /mob/admin/verb/npc2
		m.verbs += /mob/admin/verb/stop_talkin
		m.verbs += /mob/admin/verb/let_talk
		m.verbs += /mob/admin/verb/SetAllowBattle
		usr.CRoom.Cast("<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font> Assigns DM to <font color=RED>[m]</font>")

	deop(mob/m in usr.CRoom.who)
		set name = "Dehost User"
		set category = "DM"
		if(GLOBAL_ADMINS.Find(m.client.key) == 0)
			usr.CRoom.admins -= m.client.key
			m.verbs -= /mob/admin/verb/Kick
			m.verbs -= /mob/admin/verb/Warn
			m.verbs -= /mob/admin/verb/op
			m.verbs -= /mob/admin/verb/deop
			m.verbs -= /mob/admin/verb/ModeR
			m.verbs -= /mob/admin/verb/settopic
			m.verbs -= /mob/admin/verb/event
			m.verbs -= /mob/admin/verb/npc
			m.verbs -= /mob/admin/verb/npc2
			m.verbs -= /mob/admin/verb/stop_talkin
			m.verbs -= /mob/admin/verb/let_talk
			m.verbs -= /mob/admin/verb/SetAllowBattle
			usr.CRoom.Cast("<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font> Strips DM to <font color=RED>[m]</font>")
		else
			error(usr,"deop:[m]")
	ModeR()
		set name = "Buy Room"
		set category = "DM"
		if(usr.CRoom.reg == 0)
			switch(input("Are you sure you want to buy [CRoom.name] for 1000 Gold Coins?","Land Ownership","Yes") in list("Yes","No"))
				if("Yes")
					if(usr.gold < 100)
						usr << "<font color=red>You do not have enough money.</font>"
					else if(usr.gold > 1000)
						usr.gold -= 1000
						usr.CRoom.reg = 1
						text2file("[usr.CRoom.name]","RROOMS.ini")
						text2file("[usr.CRoom.pass]","RROOMS.ini")
						text2file("[usr.CRoom.maker]","RROOMS.ini")
						text2file("[usr.CRoom.topic]","RROOMS.ini")
						text2file("[usr.CRoom.reg]","RROOMS.ini")
						text2file("[usr.CRoom.allowbattle]","RROOMS.ini")
						usr.CRoom.Cast("<i><font color=RED>[usr.CRoom.name] is now registered under [CRoom.maker].</font></i>")
		else
			error(usr,"<i><font color=RED>This land [CRoom.name] is already owned by [CRoom.maker].</i></font>")
	SetAllowBattle()
		set name = "Allow Battle in Room"
		set category = "DM"
		if(usr.CRoom.allowbattle != 1)
			usr.CRoom.allowbattle = 1
			usr.CRoom.who << "<font color=red>Battle is now Disallowed in [CRoom.name] by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr].</font>"
		else
			usr.CRoom.allowbattle = 0
			usr.CRoom.who << "<font color=red>Battle is now Allowed in [CRoom.name] by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr].</font>"
	setmaxallowplayers(M as num)
		set name = "Set Max Users"
		set category = "DM"
		maxallowplayers = M
		world.status = "DnD 3E (Host:[host])(Players:[players]/[maxallowplayers])"
	settopic(t as text)
		set name = "Set Topic"
		set category = "DM"
		if(usr.CRoom != null)
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr.name]</font> changes the topic of <font color=RED>[name]</font> to <font color=RED>[t]</font>"
			usr.CRoom.topic = t
		else
			usr << "<font color=RED><i>Error: Join a room first</i></font>"

	announce(message as message)
		set name = "Announce"
		set category = "DM"
		world << "<font color=red><b>Announcement from <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr.name]:</b>[SGS_Filter_txt(message)]</font>"

	reboot()
		set name = "Reboot World"
		set category = "DM"
		if(alert("Are you sure?","Reboot","Yes","No") == "Yes")
			var/mob/M = src
			M:announce("World is rebooting in 10 seconds!")
			sleep(10)
			M:announce("World is rebooting in 9 seconds!")
			sleep(10)
			M:announce("World is rebooting in 8 seconds!")
			sleep(10)
			M:announce("World is rebooting in 7 seconds!")
			sleep(10)
			M:announce("World is rebooting in 6 seconds!")
			sleep(10)
			M:announce("World is rebooting in 5 seconds!")
			sleep(10)
			M:announce("World is rebooting in 4 seconds!")
			sleep(10)
			M:announce("World is rebooting in 3 seconds!")
			sleep(10)
			M:announce("World is rebooting in 2 seconds!")
			sleep(10)
			M:announce("World is rebooting in 1 seconds!")
			sleep(10)
			world.Reboot()

	closeworld()
		set name = "Close World"
		set category = "DM"
		if(alert("Are you sure?","Close the World","Yes","No") == "Yes")
			var/mob/M = src
			M:announce("World is Closing in 10 seconds!")
			sleep(10)
			M:announce("World is Closing in 9 seconds!")
			sleep(10)
			M:announce("World is Closing in 8 seconds!")
			sleep(10)
			M:announce("World is Closing in 7 seconds!")
			sleep(10)
			M:announce("World is Closing in 6 seconds!")
			sleep(10)
			M:announce("World is Closing in 5 seconds!")
			sleep(10)
			M:announce("World is Closing in 4 seconds!")
			sleep(10)
			M:announce("World is Closing in 3 seconds!")
			sleep(10)
			M:announce("World is Closing in 2 seconds!")
			sleep(10)
			M:announce("World is Closing in 1 seconds!")
			sleep(10)
			del world

	stop_talkin(mob/m in usr.CRoom.who)
		set name = "Mute Target"
		set category = "DM"
		m:SGS_Stop_all_txt = 1
		usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[usr.name]</font> mutes <font color=red>[m.name]</font>."

	let_talk(mob/m in usr.CRoom.who)
		set name = "Unmute Target"
		set category = "DM"
		m:SGS_Stop_all_txt = 0
		usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[usr.name]</font> unmutes <font color=red>[m.name]</font>."

	view_log()
		set name = "Open Chatlog"
		set category = "DM"
		SGS_view_log(usr)

	save_log()
		set name = "Save Chatlog"
		set category = "DM"
		SGS_save_log("SafeGuard_log.html")

mob/verb
	joinclan(mob/m in world)
		set name = "Join Clan"
		set category = "Action"
		if(m == usr)
			usr << "<font color=red>Join your own clan?</font>"
		else
			if(m.clan == null)
				usr << "<font color=red>[m]</font> is not in any clan."
			else if(m.clan != null)
				usr << "<font color=red>Sending Request to Clan [m.clan] Leader [m.clanleader].</font>"
				switch(input(m,"[usr] [usr.level] [usr.class] wishes to join [m.clan].","Accept?","Yes") in list("Yes","No"))
					if("Yes")
						usr << "<font color=red>You have been accepted into [m.clan]!"
						usr.clan = m.clan
						usr.clanleader = m.clanleader
					if("No")
						usr << "<font color=red>Your request have been rejected to join [m.clan]!"
	inviteclan(mob/m in world)
		set name = "Invite New ClanMembers"
		set category = "Action"
		if(m == usr)
			usr << "<font color=red>Invite yourself?</font>"
		else
			if(m.clan != null)
				usr << "<font color=red>[m]</font> is already in a clan [m.clan]."
			else if(m.clan == null)
				usr << "<font color=red>Sending Request to [m] to join Clan [usr.clan] Leader [usr.clanleader].</font>"
				switch(input(m,"[usr] of [usr.clan] wishes to invite you to join [m.clan].","Accept?","Yes") in list("Yes","No"))
					if("Yes")
						usr << "<font color=red>[m] has been accepted into [m.clan]!"
						m << "<font color=red>You have been accepted into [m.clan]!"
						m.clan = usr.clan
						m.clanleader = usr.clanleader
					if("No")
						usr << "<font color=red>Your request have been rejected to invite [m] to join [m.clan]!"

	createclan()
		set name = "Create Clan"
		set category = "Action"
		if(usr.clan != null)
			usr << "<font color=red>[usr]</font> is already in [usr.clan]."
		else
			var/clan = input("Enter New Clan Name","Clan Name","???")
			switch(input("Are you sure you want to create [clan]?","Accept?","No") in list("Yes","No"))
				if("Yes")
					usr.CRoom.who << "<font color=red>[clan] has been created by <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr].</font>"
					usr.clan = clan
					usr.clanleader = usr
	leaveclan()
		set name = "Leave Clan"
		set category = "Action"
		if(usr.clan == null)
			usr << "<font color=red>[usr]</font> does not have a clan to leave."
		else
			switch(input("Are you sure you want to leave [usr.clan]?","Accept?","No") in list("Yes","No"))
				if("Yes")
					usr << "<font color=red>[usr] has left [usr.clan].</font>"
					for(var/mob/B in world)
						if(B.clan == usr.clan)
							B << "<font color=red>[usr] has left [B.clan].</font>"
					usr.clan = null
					usr.clanleader = null
	kickclan(mob/m in world)
		set name = "Boot Clan Member"
		set category = "Action"
		if(usr.clan == null)
			usr << "<font color=red>[usr]</font> does not have a clan to leave."
		else if(m.clan != usr.clan)
			usr << "<font color=red>[usr]</font> is not in your clan to kick."
		else if(m == usr)
			usr << "<font color=red>[usr]</font> ????"
		else if(usr.clanleader != usr)
			usr << "<font color=red>[usr]</font> is not the clan leader."
		else
			switch(input("Are you sure you want to kick [m]?","Accept?","No") in list("Yes","No"))
				if("Yes")
					m << "<font color=red>[usr] has just kicked you out of [usr.clan].</font>"
					m.clan = null
					m.clanleader = null
					for(var/mob/B in world)
						if(B.clan == usr.clan)
							B << "<font color=red>[usr] has just kicked you out of [usr.clan].</font>"
	clantalk(T as text)
		set name = "Clan Talk"
		set category = "Action"
		if(usr.clan == null)
			usr << "<font color=red>[usr]</font> does not have a clan to Talk."
		else
			for(var/mob/B in world)
				if(B.clan == usr.clan)
					B << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[usr] says to [B.clan],\"[SGS_Filter_txt(T)].\"</font>"

	change_icon(I as icon)
		set name = "Set Portrait"
		set category = "Action"
		if(!I) I = input("Submit your new icon.") as icon|null
		if(I)
			usr.icon = I

	givegold(mob/m in usr.CRoom.who,n as num)
		set name = "Give Gold Coin"
		set category = "Action"
		if(n < 0)
			givegold()
		else if(usr == m)
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr] counts \his coins."
		else if(n < usr.gold)
			m.gold += n
			usr.gold -= n
			m << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=red>[m.name]</font> hands you [n] gold coins."

	postpic(mob/m in usr.CRoom.who,I as icon)
		set name = "Post Picture"
		set category = "Action"
		if(usr.CRoom != null)
			usr.CRoom.who << "<font color=RED>[usr.name]</font> posts a pic:<br><STYLE>IMG.icon {width: 500px; height: 320px}</STYLE>\icon[I]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>"
		else
			usr << "<font color=RED><i>Error: Join a room first</font></i>"

	playsong(M as sound)
		set name = "Play Song to Room"
		set category = "Action"
		if(!M) M = input("Choose A Midi") as sound|null
		if(usr.CRoom != null)
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr.key]</font> plays <font color=RED>[M]</font> in <font color=RED>[name]</font>."
			usr.CRoom.who << M
		else
			usr << "join a room first"
	playsongto(mob/m as mob in world,M as sound)
		set name = "Play Song to User"
		set category = "Action"
		if(!M) M = input("Choose A Midi") as sound|null
		if(usr.CRoom != null)
			usr << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr] plays [M] to [m.name]"
			m << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr] plays [M] to [m.name]"
			m << M
		else
			usr << "join a room first"

	Join(room/r in rooms)
		set name = "Go Another Room"
		set category = "Action"
		if(r==null)
			usr <<"<font color=RED><i>Error: No rooms available. Please make one.</font></i>"
		if(r.pass =="")
			if(usr.CRoom != null)
				usr.CRoom.Leave(usr)
			r.Join(usr)
			usr.CRoom = r
		else
			var/t=input("Enter Password:")
			if(t==r.pass)
				if(usr.CRoom != null)
					usr.CRoom.Leave(usr)
				r.Join(usr)
				usr.CRoom = r
			else
				usr << "<font color=RED><i>Error: Incorrect Password</font></i>"
	Donate(N as num)
		set name = "Give Dime"
		set category = "Action"
		var/comments = "No reason"
		var/target = "Project Zero"
		comments = input("Enter Your Comments For The Donation!","Comments:",comments)
		target = input("Enter the key of the Receiver","Name:",target)
		if(usr.client.PayDimes(N,target,comments))
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font> has donated <font color=RED>[N]</font> dimes to <font color=RED>[target]:<i>[comments]</i></font>!"
mob/verb
	Say(t as text)
		set category = "Action"
		world << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font>,\"[t]\""
	emote(t as text)
		set name = "Emote"
		set category = "Action"
		if(usr.CRoom != null)
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>*<font color=RED>[usr]</font> [SGS_Filter_txt(t)]*"
		else
			usr << "<font color=RED><i>Error: Join a room first</font></i>"


	SetStatus(t as text)
		set name = "Set Status"
		set category = "Action"
		if(usr.CRoom != null)
			usr.status = t
			usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr.name]</font> changes his status to <font color=RED>[usr.status]</font>."
		else
			usr << "<font color=RED><i>Error: Join a room first</font></i>"
	rolldice()
		set name = "Roll Dice"
		set category = "Action"
		if(usr.CRoom != null)
			var/faces = input("Enter number of Dice Faces.(Limit 100)","Dice Faces",1)
			var/rolls = input("Enter number of Dice Rolls.(Limit 100)","Dice Rolls",1)
			if(rolls>100)
				rolldice()
			if(rolls<0)
				rolldice()
			if(faces>100)
				rolldice()
			if(faces<0)
				rolldice()
			else
				var/rollsleft
				var/result
				var/total
				rollsleft = rolls
				usr << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font> rolls a <font color=RED>[faces]D[rolls]</font>"
				for(rollsleft=0, rollsleft<rolls , rollsleft++)
					result = rand(1,faces)
					total += result
					usr << "Roll no. <font color=RED>[rollsleft+1]</font> Result <font color=RED>[result]</font>(Total:<font color=RED>[total]</font>)"
				usr.CRoom.who << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr]</font> gets a total of <font color=RED>[total]</font> by throwing a <font color=RED>[faces]</font> faced dice for <font color=RED>[rolls]</font> times."
		else
			usr << "<font color=RED><i>Error: Join a room first</font></i>"
	writedesc(T as message)
		set name = "Write Note"
		set category = "Action"
		usr.desc = T
	readnote()
		set name = "Read Note"
		set category = "Action"
		usr << "<font color=red>[usr.name]'s Notes:</font><br>[usr.desc]"
	readdesc(mob/m as mob in world)
		set name = "Read Desc"
		set category = "Action"
		usr << "You see <STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[m]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[m.name] a [m.chaview] [m.age] yr old [m.gender],[m.strview] [m.size] sized, [m.height]inch and [m.weight]pounds,[m.intview] [m.race] [m.class] with hair of [m.hair], eyes of [m.eye], skin of [m.skin] with [m.marks] marks and [m.dexview]. Protected by [m.deity]. Born in [m.birthplace] at [m.birthdate] with family members [m.familyties]."
		usr.CRoom.who << "<font color=RED><STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr.name]</font> looks over at [m.name]."
	CreateRoom()
		set name = "Create Room"
		set category = "Action"
		var
			Name
			Pass
			Topic
			Battle

		Name=input("Room Name:")as text
		Pass=input("Room Password:")as text
		Topic=input("Room Topic:")as text
		switch(input("Allow battle in [Name]?, Battle Option","Choice","Yes") in list("Yes","No"))
			if("Yes")
				Battle=0
			else
				Battle=1
		var/room/r = new /room(Name,Pass,0,usr.client.key,Topic,0,Battle)
		rooms +=r
		if(usr.CRoom != null)
			usr.CRoom.Leave(usr)
		r.Join(usr)
		usr.CRoom=r

	Tell(mob/m as mob in world,t as text)
		set name = "Whisper User"
		set category = "Action"
		m << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE>[usr] whispers,\"[t]\""
		usr << "You whisper to [m],\"[t]\""
	sendcode(mob/m as mob in world,t as message)
		set name = "Send User Code"
		set category = "Action"
		m << "<STYLE>IMG.icon {width: 48px; height: 48px}</STYLE>\icon[usr]<STYLE>IMG.icon {width: 16px; height: 16px}</STYLE><font color=RED>[usr] sends a code to you</font><br>[t]<br><font color=RED>End of [usr]'s code"
		usr << "<font color=RED>You have sent:</font><br>[t]<br><font color=RED>To [m]."

mob
	var
		status = "none"
	Click()
		usr << "You see [src.name] a [src.chaview] [src.age] yr old [src.gender],[src.strview] [src.size] sized, [src.height]inch and [src.weight]pounds,[src.intview] [src.race] [src.class] with hair of [src.hair], eyes of [src.eye], skin of [src.skin] with [src.marks] marks and [src.dexview]. Protected by [src.deity]. Born in [src.birthplace] at [src.birthdate] with family members [src.familyties]."
		usr.CRoom.who << "<font color=RED>[usr.name]</font> looks over at [src.name]."
	Stat()
		statpanel("Stats")
		stat("Name","[usr.name](Key:[usr.key])")
		stat("Gender","[usr.gender]")
		stat("World","[world.name]@Ver[world.version]")
		stat("Host","[host]@Port[world.port]")
		if(usr.key == "Project Zero")
			stat("Host IP","[world.address]")
		stat("Lag","[world.cpu]")
		stat("Status","[world.status]")
		stat("Time","[ReportTime(world.time)] ([ReportDate(world.realtime)])")
		stat("Message Of The Day","[motd]")
		statpanel("DnD")
		stat("Character Name","[usr.name]")
		stat("Race","[usr.race]")
		stat("Gender","[usr.gender]")
		stat("Age","[usr.age]")
		stat("Height","[usr.height] inch")
		stat("Weight","[usr.weight] pound")
		stat("Size","[usr.size]")
		stat("Class","[usr.class]")
		stat("Alignment","[usr.alignment]")
		stat("Deity","[usr.deity]")
		stat("Level","[usr.level]")
		stat("Hit Pts","[usr.hp]/[usr.hpmax]")
		stat("Armour Class","[usr.ac]")
		stat("XP","[usr.xp]/[usr.xpmax]")
		stat("Skill Pts","[usr.skill]")
		stat("Casts","([usr.lvl1spellpt]/[usr.maxlvl1spellpt])([usr.lvl2spellpt]/[usr.maxlvl2spellpt])([usr.lvl3spellpt]/[usr.maxlvl3spellpt])([usr.lvl4spellpt]/[usr.maxlvl4spellpt])([usr.lvl5spellpt]/[usr.maxlvl5spellpt])")
		stat("","([usr.lvl6spellpt]/[usr.maxlvl6spellpt])([usr.lvl7spellpt]/[usr.maxlvl7spellpt])([usr.lvl8spellpt]/[usr.maxlvl8spellpt])([usr.lvl9spellpt]/[usr.maxlvl9spellpt])([usr.lvl10spellpt]/[usr.maxlvl10spellpt])")
		stat("Spell pts","[usr.lvl1learnpt]/[usr.lvl2learnpt]/[usr.lvl3learnpt]/[usr.lvl4learnpt]/[usr.lvl5learnpt]/[usr.lvl6learnpt]/[usr.lvl7learnpt]/[usr.lvl8learnpt]/[usr.lvl9learnpt]/[usr.lvl10learnpt]")
		stat("Strength","[usr.str]([usr.totalstr])")
		stat("Dexterity","[usr.dex]([usr.totaldex])")
		stat("Constitution","[usr.con]([usr.totalcon])")
		stat("Intelligence","[usr.int]([usr.totalint])")
		stat("Wisdom","[usr.wis]([usr.totalwis])")
		stat("Charisma","[usr.cha]([usr.totalcha])")
		stat("Base Atk +","[usr.baseatk1]/[usr.baseatk2]/[usr.baseatk3]/[usr.baseatk4]/[usr.baseatk5]")
		stat("Fortitute +","[usr.fortsave]")
		stat("Reflex +","[usr.refsave]")
		stat("Will +","[usr.willsave]")
		stat("Gold Coins","[usr.gold]")
		stat("Hair Colour","[usr.hair]")
		stat("Eye Colour","[usr.eye]")
		stat("Skin Tone","[usr.skin]")
		stat("Build","[usr.build]")
		stat("Distinguishing Marks","[usr.marks]")
		stat("Residence","[usr.resi]")
		stat("Patron/Religion","[usr.religion]")
		stat("Friends","[usr.friends]")
		stat("Enemies","[usr.enemies]")
		stat("Phobias","[usr.phobias]")
		stat("Birth Place","[usr.birthplace]")
		stat("Birth Date","[usr.birthdate]")
		stat("Family Ties","[usr.familyties]")
		statpanel("Backpack")
		stat("Battle Time:","[usr.battletime]")
		stat("Kills:","[usr.kills]")
		stat("Defeats:","[usr.killed]")
		stat("Carry Weight:","[usr.carryweight]lbs/[usr.carryweightmax]lbs")
		stat("Equipments","")
		stat("Head:","[usr.head]")
		stat("Left Hand:","[usr.lefthand]")
		stat("Right Hand:","[usr.righthand]")
		stat("Body:","[usr.body]")
		stat("Necklace:","[usr.necklace]")
		stat("Feet:","[usr.feet]")
		stat("Accessory1:","[usr.accessory1]")
		stat("Accessory2:","[usr.accessory2]")
		stat("")
		for(var/obj/O in usr) stat("",O)
		statpanel("Skills")
		stat("Skill Name","Proficiency")
		stat("Alchemy",usr.alchemy)
		stat("Animal Empathy",usr.animalempathy)
		stat("Appraise",usr.appraise)
		stat("Balance",usr.balance)
		stat("Bluff",usr.bluff)
		stat("Climb",usr.climb)
		stat("Concentration",usr.concentration)
		stat("Craft",usr.craft)
		stat("Decipherscript",usr.decipherscript)
		stat("Diplomacy",usr.diplomacy)
		stat("Disable Device",usr.disabledevice)
		stat("Disguise",usr.disguise)
		stat("Escape Artist",usr.escapeartist)
		stat("Forgery",usr.forgery)
		stat("Gather Information",usr.gatherinformation)
		stat("Handle Animal",usr.handleanimal)
		stat("Heal",usr.heal)
		stat("Hide",usr.hide)
		stat("Innuendo",usr.innuendo)
		stat("Intimidate",usr.intimidate)
		stat("Intuit Direction",usr.intuitdirection)
		stat("Jump",usr.jump)
		stat("Knowledge Arcana",usr.knowledgearcana)
		stat("Knowledge Religion",usr.knowledgereligion)
		stat("Knowledge Nature",usr.knowledgenature)
		stat("Knowledge All Skills",usr.knowledgeallskills)
		stat("Listen",usr.listen)
		stat("Move Silently",usr.movesilently)
		stat("Open Lock",usr.openlock)
		stat("Perform",usr.perform)
		stat("Pick Pocket",usr.pickpocket)
		stat("Profession",usr.profession)
		stat("Read Lips",usr.readlips)
		stat("Ride",usr.ride)
		stat("Scry",usr.scry)
		stat("Search",usr.search)
		stat("Sense Motive",usr.sensemotive)
		stat("Speak Language",usr.speaklanguage)
		stat("Spell Craft",usr.spellcraft)
		stat("Spot",usr.spot)
		stat("Swim",usr.swim)
		stat("Tumble",usr.tumble)
		stat("Use Magic Device",usr.usemagicdevice)
		stat("Use Rope",usr.userope)
		stat("Wilderness Lore",usr.wildernesslore)
		statpanel("Boards",msgBoardList)

mob/verb
	Who()
		set name = "Who"
		set category = "Action"
		usr << "[players] users in [world.name] Ver[world.version]"
		for(var/mob/T in world)
			if(T.key!=null)
				usr << "Name:[T.key] as [T.name]([T.gender])"
				usr << "Status:[T.status]"
	LookAround()
		set name = "Look Around"
		set category = "Action"
		usr << "[usr.CRoom]"
		if(usr.CRoom != null)
			for(var/mob/M as mob in usr.CRoom.who)
				if(usr.CRoom.admins.Find(M.client.key) == 0)
					usr << "(PC),[M]"
					usr << "Level [M.level] [M.race] [M.class] (Clan:[M.clan])"
				else
					usr << "[ADMIN_DENOTATOR] [M]"
					usr << "Level [M.level] [M.race] [M.class] (Clan:[M.clan])"
			for(var/obj/NPC/K as obj in usr.CRoom.who)
				usr << "(NPC) [K]"
	ClanList()
		set name = "Clan List"
		set category = "Action"
		if(usr.clan != null)
			usr << "Clan [usr.clan]"
			usr << "Clan Leader [usr.clanleader]"
			usr << "Clan Members:"
		for(var/mob/C in world)
			if(C.key != null)
				if(C.clan == usr.clan && C.clanleader == usr.clanleader)
					if(C.clan != null)
						usr << "Name:[C.name] Level:[C.level] [C.class](HP[C.hp]/[C.hpmax])@[C.CRoom]"


mob.Login()
	usr.loc = locate(1, 1, 1)
	var/room/r=FindRoom(DEFAULT_ROOM)
	r.Join(usr)
	usr.CRoom=r

	usr << "<i>Message of The Day: [motd]</i>"
	players += 1
	if(players==1)
		host = "[usr.key]"
	if(players > maxallowplayers)
		Logout(usr)
	world.status = "DnD 3E (Host:[host])(Players:[players]/[maxallowplayers])"
	usr.battleguage()
	usr.regenerate()
	if(usr.firsttime!=1)
		resetstats()
		resetskills()
		makednd()
	if(usr.firsttime==1)
		usr << "Character file successfully restored."
mob.Logout()
	usr.CRoom.Leave(usr)
	players -= 1
	world.status = "DnD 3E (Host:[host])(Players:[players]/[maxallowplayers])"
	del usr

world.New()
	LoadMsgBoards("msg.sav")
	AddMsgBoard("Dungeon & Dragons","Discussing about the Game.")
	AddMsgBoard("Discussion","Discuss anything and Meet Friends.")
	AddMsgBoard("Role Playing","Section for Roleplayers to start threads and role play.")
	AddMsgBoard("Clans","Need to start a guild? or Message Guild Members?")
	AddMsgBoard("Errors N Bugs","Found a bug or error you wish to report?")
	AddMsgBoard("Creativity","Ideas on new quests or Items? Or improvements?")
	SGS:configuration("braketxt",250) // txt will not pass the txt limet put here (the 300)
	SGS:configuration("spamnum",3) //the number of the same word before txt baning
	SGS:configuration("allowbeep",1) //if 0 do not allow beep
	SGS:configuration("safelogtxt",1) //if 1 log all text said
	SGS:configuration("allowhtml",1) //if 0 disable html
	SGS:configuration("waittime",15) //time to wait before guard resets
	SGS:configuration("bantime",100) //amout of time usr will be band from typing
	SGS:configuration("siletcount",3) // number of times to be silenced before defiend action.
	Words = list("bastard","cunt","slut","clit","dick","penis","arse","fuck","suck","shit","jerk","bitch","dick","hoe") // list of words to filter.
	rooms += new /room(DEFAULT_ROOM,"")
	rooms += new /room(DEFAULT_GUILD,"")
	rooms += new /room(DEFAULT_ARENA,"")
	rooms += new /room(DEFAULT_SHOP,"")
	rooms += new /room(DEFAULT_KICK_ROOM,"")
	var
		f
		newN=2
		lastN=1
		rname
		rpass
		radmin
		rtopic
		rreg

	f= file2text("RROOMS.ini")
	while (!(newN >= lentext(f)))
		newN=findtext(f,"\n",lastN)
		rname=copytext(f,lastN,newN)
		lastN=newN+1
		newN=findtext(f,"\n",lastN)
		rpass=copytext(f,lastN,newN)
		lastN=newN+1
		newN=findtext(f,"\n",lastN)
		radmin=copytext(f,lastN,newN)
		lastN=newN+1
		newN=findtext(f,"\n",lastN)
		rtopic=copytext(f,lastN,newN)
		lastN=newN+1
		newN=findtext(f,"\n",lastN)
		rreg=copytext(f,lastN,newN)

		rooms += new /room(rname,rpass,1,radmin,rtopic,rreg)
		lastN=newN+1

proc/FindRoom(t)
	var/room/r
	for(r in rooms)
		if(r.name == t)
			return r
			break
proc/error(m,t)
	m<<"<font color=RED>!ERROR!:[t]:</font>"


