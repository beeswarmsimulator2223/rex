-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.ItemDetailsPeekView
-- Decompile time: 3.86 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Cryo = require(Parent.Cryo)
local PeekViewState = require(Parent.PeekView).PeekViewState
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local Rodux = require(Parent.Rodux)
local SetItemDetailsPeekViewState = require(AvatarExperienceRodux.Actions.SetItemDetailsPeekViewState)
local SetItemTryOnPeekViewState = require(AvatarExperienceRodux.Actions.SetItemTryOnPeekViewState)
local SetTryOnManagerPeekViewState = require(AvatarExperienceRodux.Actions.SetTryOnManagerPeekViewState)
local SetLookDetailsPeekViewSelectedTab = require(AvatarExperienceRodux.Actions.SetLookDetailsPeekViewSelectedTab)
local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommon.State.Actions.CharacterHistoryStateChangeButtonActivated
local v1 = {
    lookDetailsSelectedTab = 2,
    viewState = PeekViewState.Closed,
    tryOnViewState = PeekViewState.Closed,
    tryOnManagerViewState = PeekViewState.Closed,
}
local createReducer = Rodux.createReducer
local v2 = {}

v2[SetItemDetailsPeekViewState.name] = function(a1, a2)
    -- Line: 41
    -- upvalues: Cryo (val)
    -- types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {viewState = a2.viewState}
    )
end

v2[SetItemTryOnPeekViewState.name] = function(a1, a2) -- Line: 46; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {tryOnViewState = a2.viewState}
    )
end

v2[SetTryOnManagerPeekViewState.name] = function(a1, a2)
    -- Line: 51
    -- upvalues: Cryo (val)
    -- types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {tryOnManagerViewState = a2.viewState}
    )
end

v2[SetLookDetailsPeekViewSelectedTab.name] = function(a1, a2)
    -- Line: 56
    -- upvalues: Cryo (val)
    -- types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {lookDetailsSelectedTab = a2.selectedTab}
    )
end

v2[CharacterHistoryStateChangeButtonActivated.name] = function(a1, a2)
    -- Line: 61
    -- upvalues: Cryo (val), PeekViewState (val)
    -- types: a1: table
    if a2.tryOn and a2.tryOn.OutfitTryOn then
        local LookId = a2.tryOn.OutfitTryOn.LookId
        local v1 = false

        if LookId ~= nil then
            v1 = LookId ~= Cryo.None
        end

        local v2 = v1 and a1.tryOnManagerViewState == PeekViewState.Closed
        local v3 = not v1 and a1.tryOnManagerViewState ~= PeekViewState.Closed
        local join = Cryo.Dictionary.join
        local v4 = {}
        local SuperBrief = if not v2 then
            if not v3 then a1.tryOnManagerViewState else PeekViewState.Closed
        else
            PeekViewState.SuperBrief
        v4.tryOnManagerViewState = SuperBrief

        return join(a1, v4)
    end

    return a1
end

return createReducer(v1, v2)