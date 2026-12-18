#include <deadron/calendar>
mob/var/tmp/SGS_slent_repeat
mob/var/tmp/SGS_kick_for_repeat
mob/var/tmp/SGS_remember_txt
mob/var/tmp/SGS_locked = 0
mob/var/tmp/time_lock = 0

var/list/SGS_Spam_log_file = new/list
//ver 3.5.2
proc/SGS_AntiSpam(txt)
  set background = 1
  SGS_log_spam(txt)
  var/spam = list("<beep>")
  for(var/m in spam)
    if(SGS:SGS_allow_beep == 0)
      if(findtext(txt,m)) return ""
      else if(SGS:SGS_allowhtml == 0)
        sleep(-1)
        return SGS_AntiSpam2(copytext(html_encode(txt),1,SGS:SGS_Brake_txt))
      else if(SGS:SGS_allowhtml == 1)
        sleep(-1)
        return SGS_AntiSpam2(copytext(txt,1,SGS:SGS_Brake_txt))
    else if(SGS:SGS_allowhtml == 0)
      sleep(-1)
      return SGS_AntiSpam2(copytext(html_encode(txt),1,SGS:SGS_Brake_txt))
    else if(SGS:SGS_allowhtml == 1)
      sleep(-1)
      return SGS_AntiSpam2(copytext(txt,1,SGS:SGS_Brake_txt))
proc/SGS_AntiSpam2(txt)
  set background = 1
  if(usr.SGS_locked == 0)
    if(usr.SGS_remember_txt == txt)
      usr.SGS_kick_for_repeat ++
    else
      usr.SGS_remember_txt = txt
      usr.SGS_kick_for_repeat = null
      usr.SGS_kick_for_repeat ++
    if(usr.SGS_kick_for_repeat == SGS:SGS_spam_num)
      usr.SGS_slent_repeat++
      if(SGS:SGS_siletcount == usr.SGS_slent_repeat) usr.SGS_Silentevent()
      else
        usr.SGS_locked = 1
        usr.SGS_kick_for_repeat = null
        usr.SGS_remember_txt = null
        spawn(SGS:SGS_Bantime) usr.SGS_locked = 0
    if(usr&&usr.time_lock==0) SGS_reset()
    return txt

proc/SGS_reset()
  set background = 1
  usr.time_lock = 1
  spawn(SGS:SGS_Waittime)
    usr.SGS_kick_for_repeat = null
    usr.time_lock = 0

proc/SGS_log_spam(txt)
  if(SGS:SGS_Safe_Log_txt == 1)
    var/txt2 = "<br>[usr] said at time: [time2text(world.realtime,"MMM DD hh:mm")] : [txt]"
    SGS_Spam_log_file.Add(txt2)

var/SGS = new /obj/configuration/SGS
obj/configuration/SGS
	var/SGS_Brake_txt = 250 // txt will not pass the txt limet put here (the 100)
	var/SGS_spam_num = 2 //the number of the same word before txt baning
	var/SGS_allow_beep = 0 //if 0 do not allow beep
	var/SGS_Safe_Log_txt = 1 //if 1 log all text said
	var/SGS_allowhtml = 1 //if 0 disable html
	var/SGS_Waittime = 10 //time to wait before guard resets
	var/SGS_Bantime = 100  //amout of time usr will be band from typing
	var/SGS_siletcount = 3 // number of times to be silenced before defiend action.
mob/var/SGS_Stop_all_txt = 0 // if 1 stop all text from mob

obj/configuration/SGS/proc/configuration(vars,number)
	vars = lowertext(vars)
	if(vars=="braketxt") SGS_Brake_txt = number
	if(vars=="spamnum") SGS_spam_num = number
	if(vars=="allowbeep") SGS_allow_beep = number
	if(vars=="safelogtxt") SGS_Safe_Log_txt = number
	if(vars=="allowhtml") SGS_allowhtml = number
	if(vars=="Waittime") SGS_Waittime = number
	if(vars=="bantime") SGS_Bantime = number
	if(vars=="siletcount") SGS_siletcount = number

//Filter system 1.2
var/list/Words = new/list
var/SGS_filteron = 1
proc/FilterString(msg as text)
	return msg

proc/SGS_Filter_txt(txt)
	set background = 1
	var/stars
	var/s_amount
	var/mem
	var/find_t
	var/txtLen
	var/textmem = txt
	var/smiley/smiley
	txt = FilterString(txt)
	if(txt!=textmem) SGS_filteron = 0
	if(SGS_filteron == 1)
		if(Words.len)
			memo:
				for(mem = 1,mem < Words.len + 1,mem++)
					find_t = findtext(txt,Words[mem])
					if(find_t)
						txtLen = length(Words[mem])
						stars = null
						s_amount = null
						for(s_amount = 0,s_amount < txtLen,s_amount++)
							stars += "*"
						txt = copytext(txt,1,find_t) + stars + copytext(txt,find_t+txtLen,0)
						if(findtext(txt,Words[mem])) goto memo
	for(smiley in s_smileys)
		var/B
		for(B in smiley.smileys)
			var/image/O = new
			O.icon = 's_smileys.dmi'
			O.icon_state = smiley.iconstate
			txt = replaceText(txt, B, "<IMG CLASS=\"icon\" SRC=\"\ref[O.icon]\" \
				ICONSTATE=\"[smiley.iconstate]\">")
			del O
	return(txt)

proc
  Safe_Guard(var/mob/M,txt)
    if(usr.SGS_Stop_all_txt == 0&&usr.SGS_locked == 0)M << SGS_AntiSpam(txt)// example of useing both procs

  SGS_view_log(var/mob/M,font_color = rgb(rand(0,255),rand(0,255),rand(0,255)))
    set background = 1
    var/text
    M << "<font color = [font_color]><br><br>-----SafeGuard log started on [time2text(world.realtime,"MMM DD hh:mm")]-----</font>"
    for(text in SGS_Spam_log_file)
      M << "<font color = [font_color]>[text]</font>"

  SGS_save_log(savefile,font_color = rgb(rand(0,255),rand(0,255),rand(0,255)))
    set background = 1
    var/F = file(savefile)
    var/text
    F << "<font color = [font_color]><br><br>-----SafeGuard log started on [time2text(world.realtime,"MMM DD hh:mm")]-----</font>"
    for(text in SGS_Spam_log_file)
      F << "<font color = [font_color]>[text]</font>"
mob
  proc
    SGS_Silentevent()
      del src
      ..()