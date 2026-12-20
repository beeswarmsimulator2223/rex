-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.OverflowMenu.useOverflowMenuOpen
-- Decompile time: 0.93 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Parent = AppBlox.Parent
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local getOverflowMenuSignalStore = require(AppBlox.OverflowMenu.getOverflowMenuSignalStore)

return function(a1) -- Line: 9; upvalues: getOverflowMenuSignalStore (val), useSignalState (val); types: a1: string
    return useSignalState(getOverflowMenuSignalStore().getActiveMenuKey) == a1
end