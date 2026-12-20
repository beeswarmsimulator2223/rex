-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useChatPlaytestFooter
-- Decompile time: 2.62 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetPlaytestLoadingStore = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)

local function getIsPlaytestLoadingForPlaceId(a1, a2)
    -- Line: 19
    -- upvalues: GetPlaytestLoadingStore (val)
    -- types: a2: number?
    local v1 = GetPlaytestLoadingStore(a1)

    if a2 == nil then
        return false
    end

    return v1.getIsPlaytestLoadingForPlaceId(a2)(a1)
end

return function(a1, a2)
    -- Line: 27
    -- upvalues: React (val), getIsPlaytestLoadingForPlaceId (val), SignalsReact (val)
    -- types: a1: table, a2: string
    local launchPlaytest = a1.launchPlaytest
    local useCallback = React.useCallback
    local v1 = {a1.playtestPlaceId}
    local u12 = SignalsReact.useSignalState(
        (useCallback(
            function(a1_2) -- Line: 29; upvalues: getIsPlaytestLoadingForPlaceId (upval), a1 (val)
                return getIsPlaytestLoadingForPlaceId(a1_2, a1.playtestPlaceId)
            end,
            v1
        ))
    )
    local v2 = {u12, launchPlaytest, a2}
    v1 = React.useCallback(
        function() -- Line: 34; upvalues: launchPlaytest (val), u12 (val), a2 (val)
            if launchPlaytest and not u12 then
                launchPlaytest(a2)
            end
        end,
        v2
    )

    return {
        onPlaytest = if a1.playtestPlaceId == nil then nil else if not launchPlaytest then nil else v1,
        isPlaytestLoading = u12,
    }
end