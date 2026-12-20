-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppUnifyPlayButtonNonMobileEdp
-- Decompile time: 3.62 ms

local FFlagUIBloxEnableActionBarButtonOverride = (require(script.Parent.UIBlox)).FFlagUIBloxEnableActionBarButtonOverride
local FFlagLuaAppUnifyPlayButtonAllSurfacesIxp = require(script.Parent.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp)

return FFlagUIBloxEnableActionBarButtonOverride
    and (game:DefineFastFlag("LuaAppUnifyPlayButtonNonMobileEdp3", false)
        or FFlagLuaAppUnifyPlayButtonAllSurfacesIxp)