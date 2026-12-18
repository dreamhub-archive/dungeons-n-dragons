#include <dantom/hublib>

mob/proc/report_scores()
	var/scores[0]
	scores["[usr.key]"] = usr.level
	scores["Project Zero"] = 20
	byondhub.ReportScores(scores)
