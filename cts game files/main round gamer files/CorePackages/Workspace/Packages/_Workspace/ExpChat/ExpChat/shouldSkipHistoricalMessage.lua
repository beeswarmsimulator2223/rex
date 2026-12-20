-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.shouldSkipHistoricalMessage
-- Decompile time: 0.68 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatIgnoreHistoricalMessages = require(ExpChat.Flags.FFlagExpChatIgnoreHistoricalMessages)

return function(a1) -- Line: 4; upvalues: FFlagExpChatIgnoreHistoricalMessages (val); types: a1: userdata
    return FFlagExpChatIgnoreHistoricalMessages and a1.IsHistorical == true
end