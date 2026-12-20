-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isUserSelectedTabTracked
-- Decompile time: 0.77 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)

return function() -- Line: 9; upvalues: FFlagExpChatStickyTabs (val), FFlagExpChatGlobalTabDefault (val)
    return FFlagExpChatStickyTabs or FFlagExpChatGlobalTabDefault
end