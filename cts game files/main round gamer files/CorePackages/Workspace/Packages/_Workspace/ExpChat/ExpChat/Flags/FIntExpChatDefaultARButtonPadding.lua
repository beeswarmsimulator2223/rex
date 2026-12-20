-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FIntExpChatDefaultARButtonPadding
-- Decompile time: 1.05 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatScrollbarInset = require(ExpChat.Flags.FFlagExpChatScrollbarInset)
local v1 = game:DefineFastInt("ExpChatDefaultARButtonPadding", 9)
local v2 = game:DefineFastInt("ExpChatDefaultARButtonPaddingInset", 1)

if FFlagExpChatScrollbarInset then
    return v2
end

return v1