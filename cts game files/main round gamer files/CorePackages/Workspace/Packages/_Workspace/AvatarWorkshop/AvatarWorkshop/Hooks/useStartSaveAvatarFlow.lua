-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useStartSaveAvatarFlow
-- Decompile time: 0.83 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local SignalsReact = require(Parent.SignalsReact)

require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)

local getSaveAvatarFlowStore = require(AvatarWorkshop.Stores.Getters.getSaveAvatarFlowStore)
local useSignalState = SignalsReact.useSignalState

return function() -- Line: 16; upvalues: useSignalState (val), getSaveAvatarFlowStore (val)
    return useSignalState(getSaveAvatarFlowStore).start
end