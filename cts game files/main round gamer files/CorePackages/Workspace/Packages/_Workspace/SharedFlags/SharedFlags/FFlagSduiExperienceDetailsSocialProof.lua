-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagSduiExperienceDetailsSocialProof
-- Decompile time: 2.52 ms

local FFlagLuaAppDataHydrationConnectionsPlayedStore = require(script.Parent.FFlagLuaAppDataHydrationConnectionsPlayedStore)
local FFlagEnableSocialProofVerticalUserListSheet = require(script.Parent.FFlagEnableSocialProofVerticalUserListSheet)
local FFlagSduiChipAccessoryProps = require(script.Parent.FFlagSduiChipAccessoryProps)

return FFlagLuaAppDataHydrationConnectionsPlayedStore
    and FFlagEnableSocialProofVerticalUserListSheet
        and FFlagSduiChipAccessoryProps and game:DefineFastFlag("SduiExperienceDetailsSocialProof_3", false)