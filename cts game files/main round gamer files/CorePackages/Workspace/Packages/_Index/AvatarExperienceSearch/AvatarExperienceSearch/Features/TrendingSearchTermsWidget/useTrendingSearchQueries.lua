-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.TrendingSearchTermsWidget.useTrendingSearchQueries
-- Decompile time: 0.83 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local AXCommon = require(Parent.AXCommon)
local SignalsReact = require(Parent.SignalsReact)
local GetTrendingSearchQueriesStore = require(AvatarExperienceSearch.Stores.GetTrendingSearchQueriesStore)
local useNetworking = AXCommon.Hooks.useNetworking
local useSignalState = SignalsReact.useSignalState

return function()
    -- Line: 19
    -- upvalues: useNetworking (val), GetTrendingSearchQueriesStore (val), React (val), useSignalState (val)
    local u1 = useNetworking()
    local u4 = GetTrendingSearchQueriesStore(false)
    local v1 = {u1, u4}

    React.useEffect(
        function() -- Line: 23; upvalues: u4 (val), u1 (val)
            return u4.fetchQueriesIfNeeded(u1)
        end,
        v1
    )

    return useSignalState(u4.getQueries)
end