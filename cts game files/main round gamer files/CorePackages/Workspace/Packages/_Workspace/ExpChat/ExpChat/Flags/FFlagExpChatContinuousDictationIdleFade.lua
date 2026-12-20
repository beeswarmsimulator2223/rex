-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FFlagExpChatContinuousDictationIdleFade
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local FFlagExpChatContinuousListeningChatIconDot = (require(Parent.SharedFlags)).FFlagExpChatContinuousListeningChatIconDot

return game:DefineFastFlag("ExpChatContinuousDictationIdleFade", false)
    and FFlagExpChatContinuousListeningChatIconDot