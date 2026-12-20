-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatDictationStopOnRateLimit
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local FFlagExpChatDictationStateStore = (require(Parent.SharedFlags)).FFlagExpChatDictationStateStore

return game:DefineFastFlag("ExpChatDictationStopOnRateLimit", false) and FFlagExpChatDictationStateStore