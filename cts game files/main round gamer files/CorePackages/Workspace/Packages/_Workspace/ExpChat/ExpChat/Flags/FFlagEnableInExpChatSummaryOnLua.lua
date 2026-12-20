-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagEnableInExpChatSummaryOnLua
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local FFlagEnableClientSummarySystemMessageOnLua = (require(Parent.SharedFlags)).FFlagEnableClientSummarySystemMessageOnLua
local EngineFeature = game:GetEngineFeature("EnableInExpChatSummary2")
local v1 = game:DefineFastFlag("EnableInExpChatSummaryOnLua4", false)

return EngineFeature and (v1 or FFlagEnableClientSummarySystemMessageOnLua)