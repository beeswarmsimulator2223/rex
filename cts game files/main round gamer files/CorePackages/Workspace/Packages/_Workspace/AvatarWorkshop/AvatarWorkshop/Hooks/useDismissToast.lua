-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useDismissToast
-- Decompile time: 0.85 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local SignalsReact = require(Parent.SignalsReact)
local getToastStore = require(AvatarWorkshop.Stores.Getters.getToastStore)
local useSignalState = SignalsReact.useSignalState

return function() -- Line: 12; upvalues: useSignalState (val), getToastStore (val)
    return useSignalState(getToastStore).dismiss
end