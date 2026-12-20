-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.TimeLimit.useMomentsTimeLimitViewModel
-- Decompile time: 3.86 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local SignalsReact = require(Parent.SignalsReact)
local GetMomentsUsageStore = require(Moments.Stores.GetMomentsUsageStore)
local logMomentsTimeLimitShown = require(Moments.Analytics.logMomentsTimeLimitShown)

require(script.Parent.MomentsTimeLimitView)

local useLocalization = Localization.Hooks.useLocalization
local u33 = {
    title = "Feature.Moments.Label.TimeLimitReachedTitle",
    description = "Feature.Moments.Description.TimeLimitReachedBody",
}
local u34 = {
    title = "Feature.Moments.Label.MomentsOffTitle",
    description = "Feature.Moments.Description.MomentsOffBody",
}

local function isLimitChange(a1) -- Line: 38
    local SettingsChanged = if type(a1) ~= "table" then nil else a1.SettingsChanged
    local v1 = false

    if type(SettingsChanged) == "table" then
        v1 = table.find(SettingsChanged, "MomentsUsageLimit") ~= nil
    end

    return v1
end

return function()
    -- Line: 43
    -- upvalues: GetMomentsUsageStore (val), SignalsReact (val), useLocalization (val), u34 (val), u33 (val)
    -- upvalues: React (val), logMomentsTimeLimitShown (val), RealtimeDelivery (val)
    local v1
    local u2 = GetMomentsUsageStore(false)
    local u6 = SignalsReact.useSignalState(u2.getLimitSeconds)
    local v2 = useLocalization(if not (u6 == 0) then u33 else u34)
    local v3 = {v1}

    React.useEffect(
        function() -- Line: 49; upvalues: logMomentsTimeLimitShown (upval), u6 (val)
            logMomentsTimeLimitShown(u6)
        end,
        v3
    )

    local v4 = {u2}
    RealtimeDelivery.useRealtimeNamespace(
        "UserSettingsChanged",
        function(a1) -- Line: 53; upvalues: u2 (val)
            local SettingsChanged = if type(a1) ~= "table" then nil else a1.SettingsChanged
            local v1 = false

            if type(SettingsChanged) == "table" then
                v1 = table.find(SettingsChanged, "MomentsUsageLimit") ~= nil
            end

            if v1 then
                u2.checkForMoreTime()
            end
        end,
        v4
    )

    v4 = {u2}
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "UserSettingsChanged",
        function(a1, a2) -- Line: 61; upvalues: u2 (val)
            if a2 then
                u2.checkForMoreTime()
            end
        end,
        v4
    )

    return {title = v2.title, description = v2.description}
end