-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicInfosRodux.TopicInfosRodux.TopicInfoModel
-- Decompile time: 6.26 ms

local Parent = script:FindFirstAncestor("TopicInfosRodux").Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local FFlagEnableTopSongsSort = (require(Parent.SharedFlags)).FFlagEnableTopSongsSort
local u13 = {
    default = "LuaApp/category/filter_default",
    Featured = "LuaApp/category/filter_featured",
    FriendActivity = "LuaApp/category/filter_friendsplaying",
    MyFavorite = "LuaApp/category/filter_myfavorites",
    MyRecent = "LuaApp/category/filter_continueplaying",
    Popular = "LuaApp/category/filter_popular",
    PopularInCountry = "LuaApp/category/filter_popularnearyou",
    TopGrossing = "LuaApp/category/filter_topearning",
    TopRated = "LuaApp/category/filter_toprated",
    TopRetaining = "LuaApp/category/filter_recommended",
}
local u14 = {}
u14.__index = u14

function u14.new() -- Line: 37; upvalues: DiscoveryTypes (val), u14 (val)
    local v1 = {dataSource = DiscoveryTypes.DataSourceType.Unknown}
    setmetatable(v1, u14)

    return v1
end

function u14.mockFromExploreJsonData(a1, a2, a3) -- Line: 47; upvalues: u14 (val)
    return (u14.fromExploreJsonData({
        sortDisplayName = "",
        gameSetTargetId = 0,
        sortId = a1,
        gameSetTypeId = a3 or 0,
        topicLayoutData = {},
        treatmentType = a2,
    }))
end

function u14.mockFromOmniApi(a1) -- Line: 60; upvalues: u14 (val)
    return (u14.fromOmniApi({topic = "", treatmentType = "", topicId = a1}))
end

function u14.fromExploreJsonData(a1)
    -- Line: 69
    -- upvalues: u14 (val), DiscoveryTypes (val), FFlagEnableTopSongsSort (val), u13 (val)
    local v1 = u14.new()
    v1.dataSource = DiscoveryTypes.DataSourceType.ExploreApi
    v1.displayName = a1.sortDisplayName
    v1.name = a1.sortId
    v1.subtitle = a1.subtitle
    v1.token = ""
    v1.gameSetTargetId = a1.gameSetTargetId
    v1.gameSetTypeId = tostring(a1.gameSetTypeId)
    v1.topicLayoutData = a1.topicLayoutData
    v1.treatmentType = a1.treatmentType
    v1.appliedFilters = a1.appliedFilters
    v1.subtitle = a1.subtitle

    if FFlagEnableTopSongsSort then
        v1.contentType = a1.contentType
    end

    if v1.name ~= nil then
        v1.displayIcon = u13[v1.name]
    end

    if v1.displayIcon == nil then
        v1.displayIcon = "LuaApp/category/filter_default"
    end

    v1.uniqueKey = v1.name
    v1.analyticsTypeId = v1.gameSetTypeId

    return v1
end

function u14.fromOmniApi(a1) -- Line: 101; upvalues: u14 (val), DiscoveryTypes (val)
    local v1 = u14.new()
    v1.dataSource = DiscoveryTypes.DataSourceType.DiscoveryApi
    v1.displayName = a1.topic
    v1.topicId = tostring(a1.topicId)
    v1.subtitle = a1.subtitle
    v1.sortSubId = a1.sortSubId
    v1.analyticsData = a1.analyticsData
    v1.treatmentType = a1.treatmentType
    v1.uniqueKey = v1.topicId
    v1.analyticsTypeId = v1.topicId

    return v1
end

function u14.fromOmniAutocompleteApi(a1) -- Line: 117; upvalues: u14 (val), DiscoveryTypes (val)
    local v1 = u14.new()
    v1.dataSource = DiscoveryTypes.DataSourceType.OmniAutocompleteApi
    v1.displayName = a1.sortDisplayName
    v1.name = a1.sortId
    local topicLayoutData = a1.topicLayoutData or {}
    v1.topicLayoutData = topicLayoutData
    v1.uniqueKey = v1.name
    v1.analyticsTypeId = v1.name
    v1.gameSetTypeId = v1.name

    return v1
end

function u14.makeTopSearchTopicKey(a1, a2) -- Line: 131
    return (("%*_%*"):format(a1, a2))
end

function u14.fromTopSearchApi(a1, a2)
    -- Line: 135
    -- upvalues: u14 (val), DiscoveryTypes (val)
    -- types: a1: table, a2: string
    local v1 = u14.new()
    v1.dataSource = DiscoveryTypes.DataSourceType.SearchApi
    v1.topicId = tostring(a1.topicId)
    v1.treatmentType = a1.treatmentType
    local topicLayoutData = a1.topicLayoutData or {}
    v1.topicLayoutData = topicLayoutData
    v1.searchUuid = a2
    v1.uniqueKey = u14.makeTopSearchTopicKey(v1.searchUuid, v1.topicId)
    v1.analyticsTypeId = v1.uniqueKey

    return v1
end

function u14.makeSearchTopicKey(a1, a2) -- Line: 149; upvalues: u14 (val)
    return u14.makeTopSearchTopicKey(a1, a2)
end

function u14.fromSearchApi(a1, a2) -- Line: 153; upvalues: u14 (val); types: a1: table, a2: string
    return u14.fromTopSearchApi(a1, a2)
end

function u14.isOmni(a1) -- Line: 157; upvalues: DiscoveryTypes (val)
    if a1.dataSource == DiscoveryTypes.DataSourceType.DiscoveryApi then
        return true
    end

    return false
end

function u14.isSponsored(a1) -- Line: 165
    if a1.topicId == "400000000" or a1.gameSetTypeId == "27" then
        return true
    end

    return false
end

return u14