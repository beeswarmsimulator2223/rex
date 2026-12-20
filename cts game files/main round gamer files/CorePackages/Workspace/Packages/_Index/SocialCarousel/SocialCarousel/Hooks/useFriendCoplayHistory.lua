-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useFriendCoplayHistory
-- Decompile time: 3.91 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local ProfileInsightsStore = (require(Parent.DataHydration.ProfileInsights)).ProfileInsightsStore
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)

return function(a1, a2)
    -- Line: 22
    -- upvalues: React (val), ProfileInsightsStore (val), useSignalState (val), GameGetGameInfoStore (val)
    -- types: a1: string, a2: boolean
    local v1 = {a1, a2}
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 23; upvalues: ProfileInsightsStore (upval), a1 (val), a2 (val)
                return (ProfileInsightsStore.get()).GetProfileInsight(
                    a1,
                    {rankingStrategy = "profile_info_boost", count = 3, skipFetch = not a2}
                )
            end,
            v1
        )).data
    )
    local u17 = false

    if v2 ~= nil then
        u17 = true

        if v2.isOfflineFrequents ~= true then
            u17 = v2.mostFrequentUniverseId ~= nil
        end
    end

    local mostFrequentUniverseId = if not v2 then nil else v2.mostFrequentUniverseId
    local v3 = {a2, mostFrequentUniverseId}

    React.useEffect(
        function() -- Line: 38; upvalues: a2 (val), mostFrequentUniverseId (val), GameGetGameInfoStore (upval)
            if a2 and mostFrequentUniverseId ~= nil and mostFrequentUniverseId ~= "" then
                GameGetGameInfoStore(false).getAndFetchGameInfo(mostFrequentUniverseId)
            end
        end,
        v3
    )

    return React.useMemo(
        function() -- Line: 44; upvalues: u17 (val), mostFrequentUniverseId (val)
            return {hasCoplayHistory = u17, mostFrequentUniverseId = mostFrequentUniverseId}
        end,
        {u17, mostFrequentUniverseId}
    )
end