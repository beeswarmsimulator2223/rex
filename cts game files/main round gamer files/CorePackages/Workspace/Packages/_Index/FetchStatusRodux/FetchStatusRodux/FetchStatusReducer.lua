-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FetchStatusRodux.FetchStatusRodux.FetchStatusReducer
-- Decompile time: 1.96 ms

local FetchStatusRodux = script:FindFirstAncestor("FetchStatusRodux")
local SetFetchStatus = require(FetchStatusRodux.SetFetchStatus)
local FetchStatusNamespace = require(FetchStatusRodux.FetchStatusNamespace)
local Parent = FetchStatusRodux.Parent
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus

require(Parent.DiscoveryTypes)

local FFlagLuaAppSortDeeplinkFix = (require(Parent.SharedFlags)).FFlagLuaAppSortDeeplinkFix

local function initializeFetchStatus()
    -- Line: 11
    -- upvalues: FetchStatusNamespace (val), RetrievalStatus (val), FFlagLuaAppSortDeeplinkFix (val)
    local v1 = {}
    local GameSortToken = FetchStatusNamespace.GameSortToken
    v1[GameSortToken] = {
        Games = RetrievalStatus.NotStarted,
        HomeGames = RetrievalStatus.NotStarted,
        GamesSeeAll = RetrievalStatus.NotStarted,
        GamesList = if not FFlagLuaAppSortDeeplinkFix then nil else RetrievalStatus.NotStarted,
    }
    v1[FetchStatusNamespace.GameSorts] = {}
    v1[FetchStatusNamespace.OmniRecommendations] = {}
    v1[FetchStatusNamespace.SearchLandingPage] = {}

    return v1
end

return {
    key = "FetchStatusKey",
    reducer = function(a1, a2) -- Line: 25; upvalues: initializeFetchStatus (val), SetFetchStatus (val)
        local v1 = a1 or initializeFetchStatus()

        if a2.type ~= SetFetchStatus.name then
            return v1
        end

        assert(v1, "state should always exist, assert for linter")

        local fetchNamespace = a2.fetchNamespace
        local fetchKey = a2.fetchKey

        assert(fetchNamespace, "SetFetchStatus does not have a valid fetch namespace")
        assert(fetchKey, (("SetFetchStatus does not have a valid fetch key for namespace %*"):format(fetchNamespace)))

        local v2 = v1[fetchNamespace]

        if not v2 then
            warn((("No namespace %* defined in FetchStatusReducer for action"):format(fetchNamespace)))
            return v1
        end

        assert(v2, "namespaceState should always exist, assert for linter")

        local v3 = table.clone(v2)
        v3[fetchKey] = a2.fetchStatus
        local v4 = table.clone(v1)
        v4[fetchNamespace] = v3

        return v4
    end,
}