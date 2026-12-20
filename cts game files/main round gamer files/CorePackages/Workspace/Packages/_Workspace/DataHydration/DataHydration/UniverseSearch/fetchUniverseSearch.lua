-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseSearch.fetchUniverseSearch
-- Decompile time: 3.92 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)
local FFlagBuildWithGroups = require(Parent.SharedFlags).FFlagBuildWithGroups

require(script.Parent.UniverseSearchStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return function(a1, a2)
    -- Line: 22
    -- upvalues: UrlBase (val), FFlagBuildWithGroups (val), fetch (val), withCsrfRetry (val), HttpClient (val)
    -- upvalues: asPromise (val), UrlBuilder (val)
    -- types: a2: table?
    local v1 = a2 or {}
    local baseUrl = v1.baseUrl or UrlBase.APIS

    if FFlagBuildWithGroups and a1.creators ~= nil then
        return asPromise(
            (fetch({
                method = "POST",
                analyticsKey = "universes-search.multi-creator-search",
                network = withCsrfRetry(v1.network or HttpClient.createRequestInternalNetwork()),
                url = baseUrl .. "/universes/v1/search",
                body = {
                    creators = a1.creators,
                    surface = a1.surface,
                    search = a1.search,
                    isArchived = a1.isArchived,
                    isPublic = a1.isPublic,
                    isShared = a1.isShared,
                    isTeamCreateEnabled = a1.isTeamCreateEnabled,
                    sortParam = a1.sortParam,
                    sortOrder = a1.sortOrder,
                    needsAssetOptions = a1.needsAssetOptions,
                    limit = a1.pageSize,
                    cursor = a1.cursor,
                },
                decode = function(a1) -- Line: 49
                    return a1
                end,
            }))
        )
    end

    local v2 = {}

    if a1.creatorType ~= nil then
        v2.CreatorType = a1.creatorType
    end

    if a1.creatorTargetId ~= nil then
        v2.CreatorTargetId = a1.creatorTargetId
    end

    if a1.surface ~= nil then
        v2.Surface = a1.surface
    end

    if a1.search ~= nil then
        v2.Search = a1.search
    end

    if a1.isArchived ~= nil then
        v2.IsArchived = tostring(a1.isArchived)
    end

    if a1.isPublic ~= nil then
        v2.IsPublic = tostring(a1.isPublic)
    end

    if a1.isShared ~= nil then
        v2.IsShared = tostring(a1.isShared)
    end

    if a1.isTeamCreateEnabled ~= nil then
        v2.IsTeamCreateEnabled = tostring(a1.isTeamCreateEnabled)
    end

    if a1.sortParam ~= nil then
        v2.SortParam = a1.sortParam
    end

    if a1.sortOrder ~= nil then
        v2.SortOrder = a1.sortOrder
    end

    if a1.needsAssetOptions ~= nil then
        v2.NeedsAssetOptions = tostring(a1.needsAssetOptions)
    end

    if a1.pageIndex ~= nil then
        v2.PageIndex = a1.pageIndex
    end

    if a1.pageSize ~= nil then
        v2.PageSize = a1.pageSize
    end

    return asPromise(
        (fetch({
            method = "GET",
            analyticsKey = "universes-search.search",
            network = v1.network,
            url = UrlBuilder.UrlBuilder.addQueryString(baseUrl .. "/universes/v1/search", v2),
            decode = function(a1) -- Line: 103
                return a1
            end,
        }))
    )
end