-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.canReplaceUserSelectedTab
-- Decompile time: 0.36 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)

return function(a1) -- Line: 7; upvalues: isStickyTabRestoreEnabled (val); types: a1: boolean?
    return not (isStickyTabRestoreEnabled() and a1)
end