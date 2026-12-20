-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Hooks.useInventorySearchQuery
-- Decompile time: 1.60 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useAvatarEditorStores = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)
local u19 = Signals.createSignal("")

return function() -- Line: 14; upvalues: useAvatarEditorStores (val), useSignalState (val), u19 (val)
    local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
    return useSignalState(if not inventorySearchStore then u19 else inventorySearchStore.getQuery)
end