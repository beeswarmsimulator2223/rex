-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.FIntExpChatVisibleARButtonPadding
-- Decompile time: 0.78 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local FFlagExpChatScrollbarInset = require(ExpChat.Flags.FFlagExpChatScrollbarInset)
local v1 = game:DefineFastInt("ExpChatVisibleARButtonPadding", 42)
local v2 = game:DefineFastInt("ExpChatVisibleARButtonPaddingInset", 34)

if FFlagExpChatScrollbarInset then
    return v2
end

return v1