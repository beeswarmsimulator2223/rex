-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useIsPlaceVersionLive
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return function(a1, a2)
    -- Line: 14
    -- upvalues: PlaceVersionHistory (val), React (val), Signals (val), SignalsReact (val)
    -- types: a1: number?, a2: number?
    local u4 = PlaceVersionHistory.getPlaceVersionHistoryStore()
    local u6 = if a2 == nil then nil else a1
    local v1 = {u6, u4}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 17; upvalues: u6 (val), Signals (upval), u4 (val)
                if u6 == nil then
                    return (Signals.createSignal(nil))
                end

                return u4.getLiveVersion(u6).data
            end,
            v1
        ))
    )
    local v3 = {u6, u4}

    React.useEffect(
        function() -- Line: 26; upvalues: u6 (val), u4 (val)
            if u6 ~= nil then
                u4.fetchLiveVersion(u6)
            end
        end,
        v3
    )

    local placeVersion = if v2 == nil then nil else v2.placeVersion
    local v4 = false

    if a2 ~= nil then
        v4 = false

        if placeVersion ~= nil then
            v4 = tonumber(placeVersion.version) == a2
        end
    end

    return v4
end