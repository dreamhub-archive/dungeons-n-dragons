client
	Topic(string)
		if(slLinkFind(string))
			return
		..()

mob
	var/submitLink/slLocalSubmitLink  // intermediate vars to transmit data
	var/submitLink/slGlobalSubmitLink
	var/submitLink/slWaitingSubmitLink
	var/slLocalIdx = 0
	var/slGlobalIdx = 0
	var/slMaxIdx = 0

var
	// idx to associate with each new link/form; integer sign has significance so start at 1
	slCurIdx = 1

	// registered callbacks
	slCallbackList[0]

	// to distinguish between numbers/refs and text
	const/VALMAP_SYM = "@@"
	const/VALMAP_SYM_LEN = 2

proc
	slGetVal(name)
		var/localIdx = usr.slLocalIdx
		var/globalIdx = usr.slGlobalIdx
		var/localName = "[name].[localIdx]"
		var/globalName = "[name].[globalIdx]"
		while(1)
			if(!usr.slWaitingSubmitLink.getVal(globalName))
				usr.slLocalIdx = localIdx
				usr.slGlobalIdx = globalIdx
				return usr.slLocalSubmitLink.getVal(localName) || usr.slGlobalSubmitLink.getVal(globalName)
			sleep(1)

	slGetListVal(name)
		var/localIdx = usr.slLocalIdx
		var/globalIdx = usr.slGlobalIdx
		var/localName = "[name].[localIdx]"
		var/globalName = "[name].[globalIdx]"
		while(1)
			if(!usr.slWaitingSubmitLink.getVal(globalName))
				usr.slLocalIdx = localIdx
				usr.slGlobalIdx = globalIdx
				return usr.slLocalSubmitLink.getListVal(localName) || usr.slGlobalSubmitLink.getListVal(globalName)
			sleep(1)

	slSetLinkVal(name,val)
		if(!istext(name) || isnull(val))
			return null
		val = slFormatVal(slVal2Code(val))
		return "[name]=[val]&"

	// public
	slOutputLink(instring,callback,linkname)
		var/outstring
		slLinkRegister(callback)
		if(linkname)
			outstring = "<a href="
		outstring += "byond://#[callback]:[global.slCurIdx++]"

		if(instring)
			outstring += "?" + copytext(instring,1,lentext(instring)) // snip trailing "&"
		if(linkname)
			outstring += ">" + linkname + "</a>\n"
		return outstring

	slSetFormVal(name,val)
		return slSetFormInputVal("hidden",name,val);

	slSetFormInputVal(type,name,val,valargs)
		var/formval
		if(!istext(type))
			return null
		formval = "<input type=[type]"
		if(istext(name))
			formval += " name=[name]"
		if(!isnull(val))
			formval += " value=\"[slVal2Code(val)]\""
		if(istext(valargs))
			formval += " [valargs]"
		formval += ">\n"
		return formval

	// standard form types
	slSetFormCheckboxVal(name,val,valargs)
		return slSetFormInputVal("checkbox",name,val,valargs)

	slSetFormPasswordVal(name,val,valargs)
		return slSetFormInputVal("password",name,val,valargs)

	slSetFormRadioVal(name,val,valargs)
		return slSetFormInputVal("radio",name,val,valargs)

	slSetFormResetVal(name,val,valargs)
		return slSetFormInputVal("reset",name,val,valargs)

	slSetFormSubmitVal(name,val,valargs)
		return slSetFormInputVal("submit",name,val,valargs)

	slSetFormTextVal(name,val,valargs)
		return slSetFormInputVal("text",name,val,valargs)

	slSetFormButtonVal(name,val,valargs,callback)
		slLinkRegister(callback)
		valargs += "onClick=\"slRedirectFunc(\'byond://#[callback]\')\""
		return slSetFormInputVal("button",name,val,valargs)

	// extended form types
	slSetFormSelectVal(name,list/valList,valargs)
		var/formval
		if(!istext(name))
			return null
		formval = "<select name=[name]"
		if(istext(valargs))
			formval += " [valargs]"
		formval += ">\n"
		var/val
		for(val in valList)
			formval += "<option value=[slVal2Code(val)]>[val]\n"
		formval += "</select>\n"
		return formval

	slSetFormTextAreaVal(name,val,valargs)
		var/formval
		if(!istext(name))
			return null
		formval = "<textarea name=[name]"
		if(istext(valargs))
			formval += " [valargs]"
		formval += ">\n"
		if(!isnull(val))
			formval += "[slVal2Code(val)]"
		formval += "</textarea>\n"
		return formval

	// custom form types
	slSetFormPromptVal(name,val,valargs,callback)
		if(!istext(name))
			return null

		slLinkRegister(callback)
		// negative sign indicates that this is a global job
		valargs += "onClick=\"slRedirectFunc(\'byond://#[callback]:-[global.slCurIdx]?[name]=[val]\')\""
		return slSetFormInputVal("button",null," ... ",valargs)

	slSetFormFilePromptVal(name,val,valargs)
		return slSetFormPromptVal(name,val,valargs,/proc/slSetFormFilePromptProc)

	slSetFormIconPromptVal(name,val,valargs)
		return slSetFormPromptVal(name,val,valargs,/proc/slSetFormIconPromptProc)

	slSetFormSoundPromptVal(name,val,valargs)
		return slSetFormPromptVal(name,val,valargs,/proc/slSetFormSoundPromptProc)

	slSetFormTextPromptVal(name,val,valargs)
		return slSetFormPromptVal(name,val,valargs,/proc/slSetFormTextPromptProc)

	slSetFormMessagePromptVal(name,val,valargs)
		return slSetFormPromptVal(name,val,valargs,/proc/slSetFormMessagePromptProc)

	slSetFormListPromptVal(name,list/valList,valargs)
		return slSetFormPromptVal(name,valList,valargs,/proc/slSetFormListPromptProc)

	slOutputForm(formtext,callback)
		slLinkRegister(callback)
		return "<script>function slRedirectFunc(name) {document.location.href=name}</script>\n\
				<form method=get action=\"byond://#[callback]:[global.slCurIdx++]\">\n[formtext]</form>\n"

	slSetFormFilePromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/val = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		val = input("Upload file",val) as file|null
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	slSetFormIconPromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/val = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		val = input("Upload icon",val) as icon|null
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	slSetFormSoundPromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/val = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		val = input("Upload sound",val) as sound|null
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	slSetFormMessagePromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/val = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		val = input("Enter message",val) as message|null
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	slSetFormTextPromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/val = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		val = input("Enter text",val) as text|null
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	slSetFormListPromptProc()
		var/name = usr.slLocalSubmitLink.getLastName()
		var/list/valList = usr.slGlobalSubmitLink.getVal(name) || usr.slLocalSubmitLink.getVal(name)
		if(isnull(valList))
			return
		usr.slWaitingSubmitLink.addVal(name) // indicate that we are sleeping
		var/val = input("Choose") in valList
		usr.slWaitingSubmitLink.delVal(name)
		usr.slGlobalSubmitLink.setVal(name,val)

	// private
	slLinkRegister(callback)
		var/callstr = "[callback]"
		if(!global.slCallbackList.Find(callstr))
			slAddListElem(global.slCallbackList,callstr)

	slLinkFind(string)
		var/stringpos = findtext(string,"?")
		var/callstr
		var/callargs

		callstr = copytext(string,1,stringpos)
		if(stringpos)
			callargs = copytext(string,stringpos+1)

		stringpos = findtext(callstr,":")
		if(stringpos)
			usr.slGlobalIdx = text2num(copytext(callstr,stringpos+1))
			callstr = copytext(callstr,1,stringpos)
		else
			usr.slGlobalIdx = 0

		var/callpos = global.slCallbackList.Find(callstr)
		if(callpos)
			if(!usr.slLocalSubmitLink)
				usr.slLocalSubmitLink = new
			if(!usr.slGlobalSubmitLink)
				usr.slGlobalSubmitLink = new
			if(!usr.slWaitingSubmitLink)
				usr.slWaitingSubmitLink = new

			var/submitLink/curSubmitLink = new

			// local jobs (relayed from form) have positive ids;
			// global jobs (relayed from [...] buttons) have negative ids
			if(usr.slGlobalIdx>=0)
				usr.slGlobalIdx = -usr.slGlobalIdx // ensure negative id to correspond globals
				usr.slLocalIdx = ++usr.slMaxIdx  // job id = #jobs running
			else
				usr.slLocalIdx = usr.slGlobalIdx   // job id = global id (negative)

			// load submitLink with data for this operation
			var/curpos
			var/lastpos = 1
			while(1)
				curpos = findtext(callargs,"=",lastpos)
				if(!curpos)
					break
				var/localName = "[copytext(callargs,lastpos,curpos)].[usr.slLocalIdx]"
				slAddListElem(curSubmitLink.nameList,localName)
				lastpos = curpos+1
				curpos = findtext(callargs,"&",lastpos)
				var/code = slUnformatVal(copytext(callargs,lastpos,curpos))
				slAddListElem(curSubmitLink.valList,slCode2Val(code))
				lastpos = curpos+1
				if(!curpos)
					break

			usr.slLocalSubmitLink.nameList += curSubmitLink.nameList
			usr.slLocalSubmitLink.valList += curSubmitLink.valList
			call(callstr)()
			usr.slLocalSubmitLink.nameList -= curSubmitLink.nameList
			usr.slLocalSubmitLink.valList -= curSubmitLink.valList

			if(usr.slLocalIdx==usr.slMaxIdx)
				usr.slMaxIdx--

			del curSubmitLink

		return callpos

	// utility
	slAddListElem(list/L, elem) // ensures that lists are preserved when adding
		L.len++
		L[L.len] = elem

	slVal2Code(val)
		if(istext(val))
			return val
		if(isnum(val))
			return "[VALMAP_SYM][val]"
		return "[VALMAP_SYM]\ref[val]"

	slCode2Val(code)
		var/sym = copytext(code,1,min(lentext(code)+1,VALMAP_SYM_LEN+1))
		if(sym == VALMAP_SYM)
			var/val = copytext(code,VALMAP_SYM_LEN+1)
			var/ref = locate(val)
			if(ref)
				code = ref
			else
				code = val
		return code

	slFormatVal(val)
		// only a few symbols are required, so substitute quick & dirty
		val = slSubText(val,"\n","%0A")
		val = slSubText(val,"&","%26")
		val = slSubText(val,"+","%2B")
		val = slSubText(val,"=","%3D")
		val = slSubText(val," ","+")
		return val

	slUnformatVal(val)
		// we have to back-substitute a lot more symbols than above, because
		// forms substitute a lot internally
		if(!istext(val))
			return val
		var/len = lentext(val)
		var/newval = slSubText(val,"+"," ")
		// now replace all ascii hex symbols with decimal text code
		var/pos
		var/lastpos = 1
		val = newval
		newval = ""
		while(1)
			pos = findtext(val,"%",lastpos)
			newval += copytext(val,lastpos,pos)
			if(!pos)
				break
			if(pos+2<=len)
				var/code = slAsc2Sym(copytext(val,pos+1,pos+3))
				if(isnull(code))
					newval += "%"
				else
					newval += code
					pos += 2
			else
				newval += "%"
			lastpos = pos+1
		return newval

	slSubText(oldstring,oldval,newval)
		var/newstring
		var/len = lentext(oldval)
		var/pos
		var/lastpos = 1
		while(1)
			pos = findtext(oldstring,oldval,lastpos)
			newstring += copytext(oldstring,lastpos,pos)
			if(!pos)
				break
			newstring += newval
			lastpos = pos+len
		return newstring

	slAsc2Sym(T) // converts 2-digit ascii hex to decimal sym
		var
			v[2]
			t[2]
			i

		t[1] = copytext(T,1,2)
		t[2] = copytext(T,2,3)

		for(i=1;i<=2;i++)
			switch(t[i])
				if("0")
					v[i] = 0
				if("A","a")
					v[i] = 10
				if("B","b")
					v[i] = 11
				if("C","c")
					v[i] = 12
				if("D","d")
					v[i] = 13
				if("E","e")
					v[i] = 14
				if("F","f")
					v[i] = 15
				else
					v[i] = text2num(t[i])
					if(!v[i]) return null

		var/num = 16*v[1]+v[2]

		// now check common symbols and return them
		switch(num)
			if(10) return "\n"
			if(13) return ""
			if(33) return "!"
			if(34) return "\""
			if(35) return "#"
			if(36) return "$"
			if(37) return "%"
			if(38) return "&"
			if(39) return "'"
			if(40) return "("
			if(41) return ")"
			if(42) return "*"
			if(43) return "+"
			if(44) return ","
			if(45) return "-"
			if(46) return "."
			if(47) return "/"
			if(58) return ":"
			if(59) return ";"
			if(60) return "\<"
			if(61) return "="
			if(62) return "\>"
			if(63) return "?"
			if(64) return "@"
			if(91) return "\["
			if(92) return "\\"
			if(93) return "]"
			if(94) return "^"
			if(95) return "_"
			if(96) return "`"
			if(123) return "{"
			if(124) return "|"
			if(125) return "}"
			if(126) return "~"
			// no luck!
			else return "&[num];"



submitLink
	var
		nameList[0]
		valList[0]

	proc
		getFirstName()
			if(!nameList || !nameList.len)
				return null
			return nameList[1]

		getLastName()
			if(!nameList || !nameList.len)
				return null
			return nameList[nameList.len]

		getVal(name)
			var/pos = nameList.Find(name)
			if(pos)
				return valList[pos]
			return null

		getListVal(name)
			var/L[0]
			var/pos = 0
			while(1)
				pos = nameList.Find(name,pos+1)
				if(!pos)
					return L
				L += valList[pos]

		setVal(name,val)
			var/pos = nameList.Find(name)
			if(pos)
				valList[pos] = val
			else
				slAddListElem(nameList,name)
				slAddListElem(valList,val)

		// to mark existence/nonexistence of "name"
		addVal(name)
			setVal(name,1)

		delVal(name)
			var/pos = nameList.Find(name)
			if(pos)
				nameList -= nameList[pos]
				valList -= valList[pos]
