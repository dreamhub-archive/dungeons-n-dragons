world/New()
	..()
	spawn()
		var/L[0] //originally added typesof(/smiley) but the order was messed
		for(var/S in typesof(/smiley)-/smiley)
			L += S
		var/A
		for(A in L)
			//world << "Adding [A] to s_smileys database."
			s_smileys += new A

var/s_smileys[0]

smiley
	var
		smileys[]
		iconstate

	surprised_thoughtful_wink
		smileys = list("<;|","<;-|","<;^|", "<;o|")
		iconstate = "surprised/thoughtful wink"

	sadistic
		smileys = list(">=)",">:)",">:-)",">=-)",">=^)",">:^)",">=\]",">:\]",">:-\]",
			">=-\]",">=^\]",">:^\]",">:>",">:->",">=->",">=^>",">:^>",">=o>",">:o>",
			">=o)",">:o)",">=o\]",">:o\]")
		iconstate = "sadistic"
	surprised
		smileys = list("<=)","<:)","<:-)","<=-)","<=^)","<:^)","<=\]","<:\]","<:-\]",
			"<=-\]","<=^\]","<:^\]","<:>","<:->","<=->","<=^>","<:^>","<=o>","<:o>",
			"<=o)","<:o)","<=o\]","<:o\]")
		iconstate = "surprised"
	angry
		smileys = list(">=(",">:(",">:-(",">=-(",">=^(",">:^(",">=\[",">:\[",">:-\[",
			">=-\[",">=^\[",">:^\[",">:<",">:-<",">=-<",">=^<",">:^<",">=o<",">:o<",
			">=o(",">:o(")
		iconstate = "angry"
	sad_b
		smileys = list("<=(","<:(","<:-(","<=-(","<=^(","<:^(","<=\[","<:\[","<:-\[",
			"<=-\[","<=^\[","<:^\[","<:<","<:-<","<=-<","<=^<","<:^<","<:o\[","<:o(",
			"<=o\[","<=o(")
		iconstate = "sad_b"
	mad_tongue
		smileys = list(">=P",">:P",">:oP",">:-P",">=-P",">=^P",">:^P",">:oP",">=oP")
		iconstate = "mad/tongue"
	mad_tongue2
		smileys = list(">=p",">:p",">:-p",">=-p",">=^p",">:^p",">=þ",">:þ",">:-þ",
			">=-þ",">=^þ",">:^þ",">=op",">:op",">=oþ",">:oþ")
		iconstate = "mad/tongue2"
	sigh_tongue2
		smileys = list("<=p","<:p","<:-p","<=-p","<=^p","<:^p","<=þ","<:þ","<:-þ",
			"<=-þ","<=^þ","<:^þ","<=op","<:op","<=oþ","<:oþ")
		iconstate = "sigh/tongue2"
	sigh_tongue
		smileys = list("<=P","<:P","<:-P","<=-P","<=^P","<:^P","<=oP","<:oP")
		iconstate = "sigh/tongue"
	evil_grin
		smileys = list(">=D",">:D",">:-D",">=-D",">=^D",">:^D")
		iconstate = "evil grin"
	worried_grin
		smileys = list("<=D","<:D","<:-D","<=-D","<=^D","<:^D")
		iconstate = "worried grin"
	naughty_wink
		smileys = list(">;)",">;-)",">;^)",">;\]",">;-\]",">;^\]",">;>",">;->",">;^>",">;o>",
			">;o)")
		iconstate = "naughty wink"
	surprised_wink
		smileys = list("<;)","<;-)","<;^)","<;\]","<;-\]","<;^\]","<;>","<;->","<;^>","<;o>",
			"<;o)")
		iconstate = "surprised wink"
	angry_wink
		smileys = list(">;(",">;-(",">;^(",">;\[",">;-\[",">;^\[",">;<",">;-<",">;^<",">;o<",
			">;o(")
		iconstate = "angry wink"
	sad_wink_b
		smileys = list("<;(","<;-(","<;^(","<;\[","<;-\[","<;^\[","<;<","<;-<","<;^<",
			"<;o<")
		iconstate = "sad wink_b"
	sad_wink_tongue2
		smileys = list("<;p","<;-p","<;^p","<;þ","<;-þ","<;^þ","<;oþ","<;op")
		iconstate = "sad wink/tongue2"
	sad_wink_tongue
		smileys = list("<;P","<;-P","<;^P","<;oP")
		iconstate = "sad wink/tongue"
	angry_thoughtful_wink
		smileys = list(">;|",">;-|",">;^|",">;o|")
		iconstate = "angry/thoughtful wink"
	skeptical
		smileys = list(">=|",">:|",">:-|",">=-|",">=^|",">:^|",,">=o|",">:o|")
		iconstate = "skeptical"
	confused
		smileys = list("<=|","<:|","<:-|","<=-|","<=^|","<:^|","<=o|","<:o|")
		iconstate = "confused"
	angry_wink_tongue2
		smileys = list(">;p",">;-p",">;^p",">;þ",">;-þ",">;^þ",">;oþ",">;op")
		iconstate = "angry wink/tongue2"
	angry_wink_tongue
		smileys = list(">;P",">;-P",">;^P",">;oP")
		iconstate = "angry wink/tongue"
	angry_uncertain
		smileys = list(">:/",">:\\",">=/",">=\\",">:o\\",">:o/",">=^/",">=^\\",">:^/",">:^\\",
			">=-/",">=-\\",">:-/",">:-\\")
		iconstate = "angry/uncertain"
	frustrated
		smileys = list(">=o",">:o",">:-o",">=-o",">=^o",">:^o",">=O",">:O",">:-O",
			">=-O",">=^O",">:^O",">=oO",">:oO")
		iconstate = "frustrated"
	naughty_wink_grin
		smileys = list(">;D",">;-D",">;^D",">;oD")
		iconstate = "naughty wink/grin"
	sheepish_wink_grin
		smileys = list("<;D","<;-D","<;^D","<;oD")
		iconstate = "sheepish wink/grin"
	surprised_b
		smileys = list("<=o","<:o","<:-o","<=-o","<=^o","<:^o","<=O","<:O","<:-O",
			"<=-O","<=^O","<:^O","O.O","O_O","<=oO","<:oO")
		iconstate = "surprised_b"
	angry_weird
		smileys = list(">:S",">=S",">=}",">={",">:}",">:{",">:@")
		iconstate = "angry/weird"
	sad_weird
		smileys = list("<:S","<=S","<=}","<={","<:}","<:{","<:@")
		iconstate = "sad/weird"
	sad_uncertain
		smileys = list("<:/","<:\\","<=/","<=\\","<:o\\","<:o/","<=^/","<=^\\","<:^/","<:^\\",
			"<=-/","<=-\\","<:-/","<:-\\")
		iconstate = "sad/uncertain"
	wink_grin
		smileys = list(";D",";-D",";^D")
		iconstate = "wink/grin"
	tongue2
		smileys = list("=p",":p",":-p","=-p","=^p",":^p","=þ",":þ",":-þ","=-þ","=^þ",":^þ",
			"=oþ",":oþ","=op",":op")
		iconstate = "tongue2"
	tongue
		smileys = list("=P",":P",":-P","=-P","=^P",":^P","=oP",":oP")
		iconstate = "tongue"
	grin
		smileys = list("=D",":D",":-D","=-D","=^D",":^D")
		iconstate = "grin"
	wink
		smileys = list(";)",";-)",";^)",";\]",";-\]",";^\]",";>",";->",";^>",
			"^_-","-_^","^.-","-.^","O_-","-_O","O.-","-.O","o_-","-_o","o.-","-.o")
		iconstate = "wink"
	sad_wink_a
		smileys = list(";(",";-(",";^(",";\[",";-\[",";^\[",";<",";-<",";^<")
		iconstate = "sad wink_a"
	wink_tongue2
		smileys = list(";p",";-p",";^p",";þ",";-þ",";^þ",";oþ",";op")
		iconstate = "wink/tongue2"
	wink_tongue
		smileys = list(";P",";-P",";^P",";oP")
		iconstate = "wink/tongue"
	smile
		smileys = list("=)",":)",":-)","=-)","=^)",":^)","=\]",":\]",":-\]","=-\]",
			"=^\]",":^\]","=\]",":>",":->","=->","=^>",":^>","=o>",":o>","=o)","=o\]",
			":o)",":o\]")
		iconstate = "smile"
	neutral
		smileys = list("=|",":|",":-|","=-|","=^|",":^|","o_o","o.o","=o|",":o|")
		iconstate = "neutral"
	sad_a
		smileys = list("=(",":(",":-(","=-(","=^(",":^(","=\[",":\[",":-\[","=-\[",
			"=^\[",":^\[",":<",":-<","=-<","=^<",":^<",":o<",":o(",":o\[","=o<","=o(","=o\[")
		iconstate = "sad_a"
	thoughtful_wink
		smileys = list(";|",";-|",";^|",";o|")
		iconstate = "thoughtful wink"
	weird
		smileys = list(":S","=S","=oS",":oS","=}","={",":}",":{",":@","@.@")
		iconstate = "weird"
	surprised_a
		smileys = list("=o",":o",":-o","=-o","=^o",":^o","=O",":O",":-O","=-O","=^O",
			":^O","o.O","O.o","O_o","o_O","=oo",":oo","=oO",":oO")
		iconstate = "surprised_a"
	anime_smile
		smileys = list("^_^")
		iconstate = "anime smile"
	anime_O
		smileys = list("^.^")
		iconstate = "anime O"
	anime_sleepy
		smileys = list("-_-","-.-")
		iconstate = "anime sleepy"
	uncertain
		smileys = list(":/",":\\","=/","=\\",":o\\",":o/","=^/","=^\\",":^/",":^\\",
			"=-/","=-\\",":-/",":-\\")
		iconstate = "uncertain"
