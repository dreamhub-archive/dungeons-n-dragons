
#include "submitLink.dm"

obj/MsgBoard
	var
		id
		savefile/saveFile
		saveDir
		obj/MsgThread/topThread

	New(loc,name,suffix,savefile/F)
		src.name = name
		src.suffix = suffix
		src.saveFile = F
		src.saveDir = F.cd
		src.topThread = new(src)

		var/obj/MsgThread/M
		var/id
		F.cd = "messages"
		for(id in F.dir)
			F.cd = id
			F >> M
			M.loc = src.topThread // temporary
			F.cd = ".."
		F.cd = ".."

		var/list/L = src.GenMsgList()
		for(M in L)
			M.topBoard = src
			var/obj/MsgThread/M2
			M.loc = src
			for(M2 in L)
				if(M2.id==M.locid)
					M.loc = M2
					break
			M.ChildModified(M.mtime) //set ctime

		//sort messages by ctime
		for(M in L)
			M.SortChildren()
		del L

	proc
		Login(mob/P)
			var/obj/MsgBoard/board = P.GetMsgBoard()
			if(src == board)
				src.ReloadBoard(1)
				return

			if(board)
				board.Logout(P)

			P.SetMsgBoard(src)
			src.LoadPlayer(P)
			if(P.client && !P.client.address)
				P.SetMsgBoardModerator(1) //local user always gets moderator powers
			src.Welcome(P)
			src.ReloadBoard(1)

		Logout(mob/P)
			P.SetMsgBoardTime(world.realtime)
			src.SavePlayer(P)
			P.SetMsgBoard(null)

		LoadPlayer(mob/P)
			var/savefile/F = src.GetMobSaveFile()
			var/dir = P.ckey
			if(!F || !F.dir.Find(dir))
				P.InitPlayerMsgInfo()
				return
			F.cd = dir
			P.ReadPlayerMsgInfo(F)
			F.cd = ".."

		SavePlayer(mob/P)
			var/cd = src.saveFile.cd
			var/savefile/F = src.GetMobSaveFile()
			if(!F)
				return
			var/dir = P.ckey
			F.dir -= dir //clear any previous entry
			F.cd = dir
			P.WritePlayerMsgInfo(F)
			F.cd = cd

		GetMsgSaveFile()
			if(src.saveFile)
				src.saveFile.cd = src.saveDir
				src.saveFile.cd = "messages"
			return src.saveFile

		GetMobSaveFile()
			if(src.saveFile)
				src.saveFile.cd = src.saveDir
				src.saveFile.cd = "readers"
			return src.saveFile

		Welcome(mob/P)
			usr << "Welcome to the \red\b[src.name]\b\red Board [usr.name]!"
			if(src.suffix)
				usr << "\blue[src.suffix]\blue"
			var/time = P.GetMsgBoardTime()
			if(time)
				usr << "[usr.name] was last here [] ago."(TimeDif(world.realtime,time))
			usr << ""
			src.ReloadBoard()

		ReloadBoard(newboard)
			if(newboard)
				usr.FilterPlayerMsgInfo(30)
			var/obj/MsgThread/M = src.topThread
			if(!M) return
			StartDump(src.name)
			var/linkval = slSetLinkVal("board",src)

			var/BaseCamp/Calendar/real_calendar = new()
			real_calendar.setTimeZone(8)
			var/now = real_calendar.CurrentTime()

			var/txt = "<BODY background=1.jpg bgcolor=black BGPROPERTIES=fixed text=lightblue link=antiquewhite vlink=gray><center><font size=4><i><b>[src] Board</b></i></font></center></h2><br>&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp(<marquee width=50% align=left><i>Welcome [usr.name] to [src] message board! In here you can write and submit messages just like other Message Boards its best if we keep it in control. Current System Time:[now] in [world.name] Ver [world.version].</i></font></marquee>)&nbsp&nbsp&nbsp&nbsp&nbsp\n\
				[slOutputLink(linkval,/proc/PostMsgLinkCallback,"Post New")]&nbsp;&nbsp&nbsp;\n\
				[slOutputLink(linkval+slSetLinkVal("newboard",1),/proc/ReloadBoardLinkCallback,"Reload")]&nbsp;&nbsp&nbsp;\n\
				[slOutputLink(linkval,/proc/SearchBoardLinkCallback,"Search")]\n\
				<p><hr><p>\n\
				<b>Messages</b>:<p>\n"
			AddDump(txt)
			M.List()
			EndDump()

		SearchBoard()
			var/formval = slSetFormVal("board",src)
			formval += "<BODY background=2.jpg bgcolor=black BGPROPERTIES=fixed text=lightblue link=antiquewhite vlink=gray><font size=6><i><b>Search [src] Board</i></b></font><p>"
			formval += "(<marquee width=28% align=left><i>Welcome to the [src] Search Board [usr.name]. In here you'll be able to search for target topics you wish to find just like a search engine.</i></marquee>)"
			formval += "<table border>"
			formval += "<tr><th>Less than:</th><td>[slSetFormTextVal("days",null,"size=3")] days old</td></tr>"
			formval += "<tr><th>Author name contains:</th><td>[slSetFormTextVal("author",null,"size=40")]</td></tr>"
			formval += "<tr><th>Subject contains:</th><td>[slSetFormTextVal("subject",null,"size=40")]</td></tr>"
			formval += "<tr><th>Body contains:</th><td>[slSetFormTextVal("body",null,"size=40")]</td></tr>"
			formval += "<tr><td colspan=2>[slSetFormCheckboxVal("newonly","on")] Show new messages only</td></tr>"
			formval += "<tr><td align=center colspan=2>[slSetFormSubmitVal(null,"Search")]</td></tr>"
			formval += "</table>"
			usr << browse(slOutputForm(formval,/proc/SearchBoardFormCallback))

		/proc/SearchBoardFormCallback()
			var/obj/MsgBoard/board = slGetVal("board")
			if(!board) return
			var/days = slGetVal("days")
			if(!days) days = 30 // default
			var/author = slGetVal("author")
			var/subject = slGetVal("subject")
			var/body = slGetVal("body")
			var/newonly = slGetVal("newonly")
			usr.FilterPlayerMsgInfo(days,author,subject,body,newonly)
			board.ReloadBoard()

		GenMsgList(list/L,obj/R)	// don't use static list because this may be called multiple times before being fully used
			if(!L)
				L = list()
				R = src
			var/obj/MsgThread/M
			for(M in R)
				L += M
				src.GenMsgList(L,M)
			return L

obj/MsgThread
	var
		obj/MsgBoard/topBoard
		subject
		body
		author
		mtime //time of last modification (or initial creation)
		ctime //time of creation (or addition of youngest reply)
		id
		locid //id of parent message (only used during load from file)
		attachment

	New(loc,subject,body,attachment)
		if(!loc)    // loading from file
			return

		if(istype(loc,/obj/MsgBoard))
			src.topBoard = loc
			src.id = 1
			return

		if(istype(loc,/obj/MsgThread))
			src.topBoard = loc:topBoard

		src.author = usr.key
		src.subject = subject
		src.body = body
		src.attachment = attachment
		src.mtime = world.realtime

		//assign a unique id
		var/obj/MsgThread/M
		var/obj/MsgBoard/R = src.topBoard
		var/id = 1
		var/list/L = R.GenMsgList()
		for(M in L)
			if(id <= M.id)
				id = M.id+1
		del L

		src.id = id
		src.ChildModified(src.mtime)
		src.SaveToFile()

	Del()
		var/obj/MsgThread/M
		for(M in src)
			del M
		return ..()

	Read(savefile/F)
		F >> src.subject
		F >> src.body
		F >> src.author
		F >> src.attachment
		F >> src.mtime
		F >> src.id
		F >> src.locid

	Write(savefile/F)
		F << src.subject
		F << src.body
		F << src.author
		F << src.attachment
		F << src.mtime
		F << src.id
		F << src.loc:id

	proc
		ListEntry(obj/MsgThread/cur)
			var/iscur = (src==cur)
			var/linkval = slSetLinkVal("msg",src)
			if(usr.ShowMsgBoardId(src.id))
				AddDump("<li>[!usr.HasRead(src) ? "+" : null][iscur ? "<font size=+1><b>" : null][slOutputLink(linkval,/proc/ReadMsgLinkCallback,src.subject)]([src.author])[iscur ? "</font></b>" : null]")

		List(obj/MsgThread/cur, isfirst)
			if(isfirst)
				AddDump("<ul>\n")

			var/istop = src==src.topBoard.topThread
			if(!istop)
				src.ListEntry(cur)

			AddDump("<ul>\n");
			var/i
			for(i=src.contents.len,i>=1,i--)	// have to do it this way to loop backwards
				var/obj/MsgThread/M = src.contents[i]
				if(!istype(M)) continue
				M.List(cur)
			AddDump("</ul>\n");

			if(isfirst)
				AddDump("</ul>\n")

		ChildModified(time)
			var/obj/MsgThread/M
			if(isnull(src.ctime) || src.ctime < time)
				src.ctime = time
				M = src.loc
				if(istype(M))
					if(M.ctime < time)
						src.loc = M //move to end of list
					M.ChildModified(time)
		SortChildren()
			var/obj/MsgThread/M1
			var/obj/MsgThread/M2
			var/i
			var/changed
			do
				changed = 0
				for(i=1,i<src.contents.len,i++)
					M1 = src.contents[i]
					M2 = src.contents[i+1]
					if(M1.ctime > M2.ctime)
						M1.loc = src //move to end of list
						changed = 1
			while(changed)
		Count()
			var/obj/MsgThread/M
			. = 1
			for(M in src) .++
		SaveToFile()
			var/savefile/F = src.topBoard.GetMsgSaveFile()
			if(!F)
				return
			F.cd = "[src.id]"
			F << src
			F.cd = ".."

		RemoveFromFile()
			var/obj/MsgThread/M
			for(M in src) M.RemoveFromFile()
			var/savefile/F = src.topBoard.GetMsgSaveFile()
			F.dir -= "[src.id]"

		Authority(mob/P)
			if(P.GetMsgBoardModerator()) return 1
			return (P.key == src.author)

		RemoveMsg()
			if(!src.Authority(usr)) return
			if((input("Delete \"[src.subject]\" ([src.Count()] message\s)?") in list("yes","no")) == "yes")
				src.RemoveFromFile()
				usr << "The thread, \"\blue[src.subject]\blue\" has been successfully removed"
				del src
		ReadMsg()
			StartDump(src.subject)
			var/authority = src.Authority(usr)
			var/span = authority ? 2 : 1
			var/linkval = slSetLinkVal("board",src.topBoard)
			var/txt = "<BODY background=5.jpg bgcolor=black BGPROPERTIES=fixed text=lightblue link=antiquewhite vlink=gray><table border>"
			txt += "<tr><th>Board:</th><td colspan=[span]>[slOutputLink(linkval,/proc/ReloadBoardLinkCallback,"[src.topBoard]")]</td></tr>\n"
			txt += "<tr><th>Subject:</th><td colspan=[span]>[src.subject]</td></tr>\n"
			txt += "<tr><th>Author:</th><td colspan=[span]>[src.author]</td></tr>\n"
			txt += "<tr><th>Posted:</th><td colspan=[span]>[TimeDif(world.realtime,src.mtime)] ago [src.ctime == src.mtime ? null : "(replied to [TimeDif(world.realtime,src.ctime)] ago)"]</td></tr>\n"
			if(src.attachment)
				var/attachval = slSetLinkVal("msg",src)
				txt += "<tr><th>Attachment:</th><td colspan=[span]>[slOutputLink(attachval,/proc/DownloadMsgLinkCallback,"[src.attachment]")]</td></tr>\n"

			var/msgval = slSetLinkVal("msg",src)
			if(authority)
				txt += "<tr><th>[slOutputLink(msgval,/proc/ReplyMsgLinkCallback,"Reply")]</th>\n\
						<th>[slOutputLink(msgval,/proc/EditMsgLinkCallback,"Edit")]</th>\
					    <th>[slOutputLink(msgval,/proc/RemoveMsgLinkCallback,"Remove")]</th></tr>\n"
			else
				txt += "<tr><th colspan=3>[slOutputLink(msgval,/proc/ReplyMsgLinkCallback,"Reply")]</th></tr>\n"

			txt += "</table><p>\n"
			txt += "[subtext(src.body,"\n","<br>\n")]<p><hr><p>\n"
			txt += "<b>Messages in this thread</b>:<p>\n"
			AddDump(txt)
			var/obj/MsgThread/M = src
			var/obj/MsgThread/top = src.topBoard.topThread
			while(M.loc != top) M = M.loc
			M.List(src,1)
			EndDump()
			usr.AddMsgBoardId(src.id)

		DownloadMsg()
			if(src.attachment)
				usr << ftp(src.attachment)
			else
				usr << "That message does not have an attachment"

		EditMsg()
			if(!src.Authority(usr))
				return
			var/formval = slSetFormVal("msg",src)
			formval += "<BODY background=3.jpg bgcolor=black BGPROPERTIES=fixed text=lightblue link=antiquewhite vlink=gray><h3 align=center>Edit Message</h3><p>"
			formval += "(<marquee width=28% align=left><i>Welcome to the [src] Edit Message Area [usr.name]. In here you'll be able to edit the messages you wish to correct and mistakes made.</i></marquee>)"
			formval += "<table border>"
			formval += "<tr><th>Subject:</th><td>[slSetFormTextVal("subject",src.subject,"size=40")]</td></tr>"
			formval += "<tr><th>Body:</th><td>[slSetFormTextAreaVal("body",src.body,"rows=10 cols=40")]</td></tr>"
			formval += "<tr><th>Attachment:</th><td>[slSetFormFilePromptVal("attachment",src.attachment)]</td></tr>"
			formval += "<tr><td align=center colspan=2>[slSetFormSubmitVal(null,"Edit Message")]</td></tr>"
			formval += "</table>"
			usr << browse(slOutputForm(formval,/proc/EditMsgFormCallback))

		/proc/EditMsgFormCallback()
			var/obj/MsgThread/msg = slGetVal("msg")
			if(!msg)
				return
			var/subject = slGetVal("subject")
			if(!subject)
				usr << "A message subject is required"
				return
			var/body = slGetVal("body")
			var/attachment = slGetVal("attachment")

			msg.subject = subject
			msg.body = body
			msg.attachment = attachment
			msg.mtime = world.realtime
			msg.ChildModified(msg.mtime)
			msg.SaveToFile()
			usr << "The message, \blue\"[subject]\"\blue, has been successfully reposted."
			msg.topBoard.ReloadBoard()

		PostMsg()
			var/subject
			if(istype(src.loc,src) && src.subject)
				subject = addtext("Re: ",src.subject)
			var/body
			if(src.body)
				var
					pos
					lpos = 1
					len = lentext(src.body)
				body = "[src.author] wrote:\n>\n"
				while(1)
					body = addtext(body,"> ")
					pos = findtext(src.body,"\n",lpos)
					if(!pos)
						pos = len
					body = addtext(body,copytext(src.body,lpos,pos+1))
					lpos = pos+1
					if(lpos>len) break

			var/formval = slSetFormVal("parent",src)
			formval += "<BODY background=4.jpg bgcolor=black BGPROPERTIES=fixed text=lightblue link=antiquewhite vlink=gray><h3 align=center>Post Message</h3>"
			formval += "(<marquee width=28% align=left><i>Welcome to the [src] Set Form Area [usr.name]. </i></marquee>)"
			formval += "<table border>"
			formval += "<tr><th>Subject:</th><td>[slSetFormTextVal("subject",subject,"size=40")]</td></tr>"
			formval += "<tr><th>Body:</th><td>[slSetFormTextAreaVal("body",body,"rows=10 cols=40")]</td></tr>"
			formval += "<tr><th>Attachment:</th><td>[slSetFormFilePromptVal("attachment")]</td></tr>"
			formval += "<tr><td align=center colspan=2>[slSetFormSubmitVal(null,"Post Message")]</td></tr>"
			formval += "</table>"
			usr << browse(slOutputForm(formval,/proc/PostMsgFormCallback))

		/proc/PostMsgFormCallback()
			var/obj/MsgThread/parent = slGetVal("parent")
			if(!parent)
				return
			var/subject = slGetVal("subject")
			if(!subject)
				usr << "A message subject is required"
				return
			var/body = slGetVal("body")
			var/attachment = slGetVal("attachment")
			new /obj/MsgThread(parent,subject,body,attachment)
			usr << "The message, \blue\"[subject]\"\blue has been successfully posted."
			parent.topBoard.ReloadBoard()

proc
	// public
	CreateMsgBoard(name,suffix,savefile/F)
		return new /obj/MsgBoard(null,name,suffix,F)

	LoginMsgBoard(obj/MsgBoard/board, mob/P)
		if(!P)
			P = usr
		if(board)
			board.Login(P)

	LogoutMsgBoard(mob/P)
		if(!P)
			P = usr
		var/obj/MsgBoard/board = P.GetMsgBoard()
		if(board)
			board.Logout(P)

	SetMsgBoardModerator(val, mob/P)
		if(!P)
			P = usr
		P.SetMsgBoardModerator(val)

	// callback
	ReloadBoardLinkCallback()
		var/obj/MsgBoard/board = slGetVal("board")
		if(board)
			board.ReloadBoard(slGetVal("newboard"))

	SearchBoardLinkCallback()
		var/obj/MsgBoard/board = slGetVal("board")
		if(board)
			board.SearchBoard()

	PostMsgLinkCallback()
		var/obj/MsgBoard/board = slGetVal("board")
		if(board)
			board.topThread.PostMsg()

	ReadMsgLinkCallback()
		var/obj/MsgThread/M = slGetVal("msg")
		if(M) M.ReadMsg()

	ReplyMsgLinkCallback()
		var/obj/MsgThread/M = slGetVal("msg")
		if(M) M.PostMsg()

	EditMsgLinkCallback()
		var/obj/MsgThread/M = slGetVal("msg")
		if(M) M.EditMsg()

	RemoveMsgLinkCallback()
		var/obj/MsgThread/M = slGetVal("msg")
		if(M) M.RemoveMsg()

	DownloadMsgLinkCallback()
		var/obj/MsgThread/M = slGetVal("msg")
		if(M) M.DownloadMsg()

PlayerMsgInfo
	var
		obj/MsgBoard/curBoard
		logoutTime
		isModerator
		msgsReadList[0]
		msgsHideList[0]

mob
	var
		PlayerMsgInfo/msgInfo

	proc
		// public
		SetMsgBoard(obj/MsgBoard/board)
			CreatePlayerMsgInfo()
			msgInfo.curBoard = board

		GetMsgBoard()
			CreatePlayerMsgInfo()
			return msgInfo.curBoard

		SetMsgBoardModerator(val)
			CreatePlayerMsgInfo()
			msgInfo.isModerator = val

		GetMsgBoardModerator()
			CreatePlayerMsgInfo()
			return msgInfo.isModerator

		SetMsgBoardTime(time)
			CreatePlayerMsgInfo()
			msgInfo.logoutTime = time

		GetMsgBoardTime()
			CreatePlayerMsgInfo()
			return msgInfo.logoutTime

		AddMsgBoardId(id)
			CreatePlayerMsgInfo()
			msgInfo.msgsReadList += id

		DelMsgBoardId(id)
			CreatePlayerMsgInfo()
			msgInfo.msgsReadList -= id

		ShowMsgBoardId(id)
			CreatePlayerMsgInfo()
			return !msgInfo.msgsHideList.Find(id)

		// private
		CreatePlayerMsgInfo()
			if(!msgInfo)
				msgInfo = new

		InitPlayerMsgInfo()
			CreatePlayerMsgInfo()
			msgInfo.logoutTime = 0
			msgInfo.msgsReadList.len = 0

		FilterPlayerMsgInfo(days,author,subject,body,newonly)
			if(!msgInfo || !msgInfo.curBoard) return
			msgInfo.msgsHideList.len = 0
			var/ctime = world.realtime + days*24*3600*10
			var/list/L = msgInfo.curBoard.GenMsgList()
			var/obj/MsgThread/M
			for(M in L)
				if(M.ctime>ctime || \
				  (author && !findtext("[M.author]",author)) || \
				  (subject && !findtext(M.subject,subject)) || \
				  (body && !findtext(M.body,body)) || \
				  (newonly && msgInfo.msgsReadList.Find(M.id)))
					msgInfo.msgsHideList += M.id
			del L

		ReadPlayerMsgInfo(savefile/F)
			CreatePlayerMsgInfo()
			F >> msgInfo.logoutTime
			F >> msgInfo.msgsReadList

		WritePlayerMsgInfo(savefile/F)
			CreatePlayerMsgInfo()
			F << msgInfo.logoutTime
			F << msgInfo.msgsReadList

		HasRead(obj/MsgThread/M)
			return (M.id in msgInfo.msgsReadList)

// convenience functions
var
	DumpTitle
	DumpText
proc
	StartDump(title)
		DumpTitle = title
		DumpText = ""

	AddDump(NewText)
		if(DumpText==null)
			usr << NewText
		else
			DumpText = addtext(DumpText,NewText,"\n")

	EndDump()
		usr << browse(DumpText,DumpTitle)
		DumpText = null

	TimeDif(time1,time2)
		var/dif = (time1 - time2)/10
		if(dif >= 3600*24) return "[round(dif/3600/24 - 0.25,0.5)] day\s" //found to nearest half day
		else if(dif >= 3600) return "[round(dif/3600 - 0.25,0.5)] hour\s" //round down to nearest half hour
		else if(dif >= 60) return "[round(dif/60 - 0.25,0.5)] minute\s" //round down to nearest half minute
		return "[round(dif)] second\s"

	subtext(str,oldVal,newVal)
		var/ret
		var/start = 1
		var/end = 0
		var/len = lentext(oldVal)
		while(1)
			end = findtext(str,oldVal,start,0)
			if(!end) break;
			ret += copytext(str,start,end)
			ret += newVal
			start = end+len
		ret += copytext(str,start,0)
		return ret