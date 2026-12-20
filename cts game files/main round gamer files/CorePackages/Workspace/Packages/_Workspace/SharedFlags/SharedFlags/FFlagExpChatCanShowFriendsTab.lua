-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagExpChatCanShowFriendsTab
-- Decompile time: 0.76 ms

local GetFFlagEnableAppChatInExperience = require(script.Parent.GetFFlagEnableAppChatInExperience)
return game:DefineFastFlag("ExpChatCanShowFriendsTabRC1", false) and GetFFlagEnableAppChatInExperience()