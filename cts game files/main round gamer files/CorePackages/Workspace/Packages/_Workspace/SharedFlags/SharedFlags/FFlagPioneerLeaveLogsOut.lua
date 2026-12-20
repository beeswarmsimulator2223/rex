-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagPioneerLeaveLogsOut
-- Decompile time: 0.63 ms

local FFlagEnablePioneerPostAuthGameJoin = require(script.Parent.FFlagEnablePioneerPostAuthGameJoin)
return game:DefineFastFlag("PioneerLeaveLogsOut", false)
    and FFlagEnablePioneerPostAuthGameJoin
        and game:GetEngineFeature("ExperienceLeaveReasonEnabled")
            and game:GetEngineFeature("PioneerReturnToLuaAppOnReasonedLeave")