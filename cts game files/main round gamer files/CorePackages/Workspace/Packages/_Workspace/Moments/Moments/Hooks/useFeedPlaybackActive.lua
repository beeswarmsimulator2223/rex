-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useFeedPlaybackActive
-- Decompile time: 1.72 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local Navigation = require(Parent.Navigation)
local SignalsReact = require(Parent.SignalsReact)
local useNavigationFocus = Navigation.useNavigationFocus
local useSignalState = SignalsReact.useSignalState
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local feedPlaybackSuspension = MomentsCommon.Media.feedPlaybackSuspension

return function()
    -- Line: 45
    -- upvalues: useNavigationFocus (val), useMomentsTabIsVisible (val), useSignalState (val)
    -- upvalues: feedPlaybackSuspension (val), GetMomentsPreferencesStore (val)
    local v1 = useNavigationFocus()
    local v2 = useMomentsTabIsVisible()
    local v3 = useSignalState(feedPlaybackSuspension.getSuspended)
    local v4 = useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)

    return v1 and v2 and not v3 and not v4
end