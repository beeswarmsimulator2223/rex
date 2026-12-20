-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatEnableGlobalChatSummarySystemMessage
-- Decompile time: 0.71 ms

local v1 = game:DefineFastFlag("ExpChatEnableGlobalChatSummarySystemMessage", false)
local EngineFeature = game:GetEngineFeature("EnableGlobalChat3pSummary")
local FFlagEnableInExpChatSummaryOnLua = require(script.Parent.FFlagEnableInExpChatSummaryOnLua)

return EngineFeature and v1 and FFlagEnableInExpChatSummaryOnLua