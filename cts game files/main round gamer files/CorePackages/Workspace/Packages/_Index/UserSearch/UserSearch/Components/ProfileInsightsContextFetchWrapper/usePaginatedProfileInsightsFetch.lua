-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.ProfileInsightsContextFetchWrapper.usePaginatedProfileInsightsFetch
-- Decompile time: 3.50 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useMatchSearchPagination = require(UserSearch.Utils.useMatchSearchPagination)
local ProfileInsights = require(Parent.ProfileInsights)
local SignalsReact = require(Parent.SignalsReact)

require(UserSearch.Common.LocalTypes)
require(Parent.GraphQLServer)

local FFlagPlayerSearchEnableOnlineFrequents = require(Parent.SharedFlags).FFlagPlayerSearchEnableOnlineFrequents
local FFlagUserSearchClassmatesInsight = (require(Parent.SharedFlags)).FFlagUserSearchClassmatesInsight

local function u37(a1) -- Line: 31; upvalues: Dash (val); types: a1: table
    return Dash.reduce(
        a1,
        function(a1, a2) -- Line: 32
            a1[a2.targetUserId] = a2
            return a1
        end,
        {}
    )
end

local function v1(a1) -- Line: 40; types: a1: string
    return "PROFILE_INSIGHTS_SEARCH_PAGE_ID" .. ":" .. a1
end

return function(a1)
    -- Line: 44
    -- upvalues: useMatchSearchPagination (val), React (val), Dash (val), ProfileInsights (val)
    -- upvalues: FFlagPlayerSearchEnableOnlineFrequents (val), FFlagUserSearchClassmatesInsight (val)
    -- upvalues: SignalsReact (val), u37 (val)
    -- types: a1: table
    local u6 = useMatchSearchPagination({users = a1.users or {}})
    local v1 = {u6}
    local v2 = React.useMemo(
        function() -- Line: 48; upvalues: Dash (upval), u6 (val)
            return Dash.map(
                u6,
                function(a1) -- Line: 49
                    return a1.id
                end
            )
        end,
        v1
    )
    local getProfileInsightsByPage = ProfileInsights.ProfileInsightsStore(false).getProfileInsightsByPage
    v1 = {pageId = "PROFILE_INSIGHTS_SEARCH_PAGE_ID" .. ":" .. a1.searchKeyword, userIds = v2}
    v1.rankingStrategy = if not FFlagPlayerSearchEnableOnlineFrequents then nil else a1.rankingStrategy
    v1.count = if not FFlagUserSearchClassmatesInsight then
        nil
    else
        if not FFlagPlayerSearchEnableOnlineFrequents then
            nil
        else
            if not a1.rankingStrategy then nil else 3
    local u50 = SignalsReact.useSignalState(getProfileInsightsByPage(v1)(false).data.getProfileInsights)

    return (React.useMemo(
        function() -- Line: 66; upvalues: u37 (upval), u50 (val)
            return u37(u50)
        end,
        {u50}
    ))
end