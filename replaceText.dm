//Credit to: Spuzzum
//Contributed by: Spuzzum

//REPLACETEXT PROC
// This is a text-replacement function.  There is one
// included in the Deadron library, but this one avoids
// using lists and relies upon strings directly, making
// it more rapid.
// Unfortunately, this one has an unfortunate drawback
// in that if it is used improperly, it can be sent into
// an infinite loop.  Thus, you need to determine which
// to use.  If you're unsure of yourself, use Deadron's.
proc/replacetext(string,search,replace)
	if(search)
		while(findtext(string, search))
			var/position = findtext(string, search)
			var/first_portion = copytext(string,1,position)
			var/last_portion = copytext(string,position+lentext(search))
			string = "[first_portion][replace][last_portion]"
	return string

//This is a case-sensitive version of the first.
proc/replaceText(string,search,replace)
	if(search)
		while(findText(string, search))
			var/position = findText(string, search)
			var/first_portion = copytext(string,1,position)
			var/last_portion = copytext(string, position+lentext(search))
			string = "[first_portion][replace][last_portion]"
	return string


/*
//Example of use:

mob/verb/file2html(T as message)
	T = replace_text(T,"\n","</td></tr><tr><td>")
	T = replace_text(T,"	","</td><td>")
	text2file(T,"output.txt")

mob/verb/test_replace_text(T as text)
	usr << "Original string:"
	usr << T
	usr << "New string with underscores instead of spaces:"
	usr << replace_text(T," ","_")
*/