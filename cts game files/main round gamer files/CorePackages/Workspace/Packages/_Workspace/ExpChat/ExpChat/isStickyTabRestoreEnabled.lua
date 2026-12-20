-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isStickyTabRestoreEnabled
-- Decompile time: 0.82 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsIxpEnabled = require(ExpChat.Flags.FFlagExpChatStickyTabsIxpEnabled)

return function() -- Line: 8; upvalues: FFlagExpChatStickyTabs (val), FFlagExpChatStickyTabsIxpEnabled (val)
    return FFlagExpChatStickyTabs and FFlagExpChatStickyTabsIxpEnabled
end