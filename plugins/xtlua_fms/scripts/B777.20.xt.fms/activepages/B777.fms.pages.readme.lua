--[[
*****************************************************************************************
* Page Name: startup splash
* Author Name: remenkemi
* Page Description: shown once when the CDU powers up. The README unlock code is gone.
*****************************************************************************************
--]]

fmsPages["README"] = createPage("README")
fmsPages["README"].getPage = function(self,pgNo,fmsID)
    return {
        "    AIRCRAFT UNLOCKED   ",
        "                        ",
        "FLIGHT INSTRUMENTS      ",
        "ARE UNLOCKED.           ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                        ",
        "                   MENU>;g06"
    }
end

fmsPages["README"].getSmallPage = function(self,pgNo,fmsID)
	return {
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
		"                        ",
	}
end

fmsFunctionsDefs["README"]={}
fmsFunctionsDefs["README"]["R6"]={"setpage2","MENU"}

fmsPages["README"].getNumPages = function(self, fmsID)
    return 1
end
