-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.getCommentsSheetStore
-- Decompile time: 1.78 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local GetCommentCollectionStore = require(Moments.Components.Comments.GetCommentCollectionStore)
local createCommentsSheetStore = require(script.Parent.createCommentsSheetStore)
local u25 = MomentsGetMomentsCommentsStore(false)
local u28 = GetCommentCollectionStore(false)
local u31 = u25.getOwnerGeneration(false)
local u32 = {}
u32.store = createCommentsSheetStore()
u32.stopObservingOwner = Signals.createEffect(function(a1)
    -- Line: 22
    -- upvalues: u25 (val), u31 (ref), u32 (val), u28 (val)
    local v1 = u25.getOwnerGeneration(a1)

    if v1 == u31 then
        return
    end

    u31 = v1
    u32.store.reset()
    u28.clear()
end)

return (Signals.createComputed(function(a1) -- Line: 32; upvalues: u32 (val)
    return u32.store
end))