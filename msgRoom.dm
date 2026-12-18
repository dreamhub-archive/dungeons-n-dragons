#include "msgBoard.dm"

var
	msgBoardList[0]
	savefile/msgBoardFile

proc
	LoadMsgBoards(fname)
		if(!fname)
			return
		msgBoardFile = new(fname)
		var/cd = msgBoardFile.cd
		msgBoardFile.cd = "/msgboards"
		var/id
		for(id in msgBoardFile.dir)
			msgBoardFile.cd = id
			msgBoardFile.cd = "info"
			var/name
			msgBoardFile >> name
			var/suffix
			msgBoardFile >> suffix
			msgBoardFile.cd = ".."
			var/obj/MsgBoard/R = CreateMsgBoard(name,suffix,msgBoardFile)
			R.id = id
			msgBoardList += R
			msgBoardFile.cd = ".."
		msgBoardFile.cd = cd

		// now sort list
		var/obj/MsgBoard/M1
		var/obj/MsgBoard/M2
		var/i
		var/changed
		do
			changed = 0
			for(i=1,i<msgBoardList.len,i++)
				M1 = msgBoardList[i]
				M2 = msgBoardList[i+1]
				if(M1.id > M2.id)
					msgBoardList -= M1
					msgBoardList+= M1
					changed = 1
		while(changed)

	AddMsgBoard(name,suffix)
		if(!msgBoardFile)
			return

		var/obj/MsgBoard/R
		var/id = 1
		for(R in msgBoardList)
			if(R.name==name) return null
			if(id<=R.id) id = R.id+1
		var/cd = msgBoardFile.cd
		msgBoardFile.cd = "/msgboards"
		msgBoardFile.cd = num2text(id)
		msgBoardFile.cd = "info"
		msgBoardFile << name
		msgBoardFile << suffix
		msgBoardFile.cd = ".."
		R = CreateMsgBoard(name,suffix,msgBoardFile)
		R.id = id
		msgBoardFile.cd = cd
		msgBoardList += R
		return R

	RemoveMsgBoard(obj/MsgBoard/R)
		if(!msgBoardFile)
			return
		if((input("Delete board \"[R]\"?  This will eliminate all messages") in list("yes","no"))=="yes")
			var/mob/M
			for(M in R)
				M << "Board \"[R]\" is being deleted."
				M.Move(null)
			var/cd = msgBoardFile.cd
			msgBoardFile.cd = "/msgboards"
			msgBoardFile.dir -= "[R.id]"
			msgBoardFile.cd = cd
			msgBoardList -= R
			del(R)

client/Click(R,panel)
	..()
	if(panel=="Boards")
		LoginMsgBoard(R)

mob
	Logout()
		LogoutMsgBoard()
		return ..()
