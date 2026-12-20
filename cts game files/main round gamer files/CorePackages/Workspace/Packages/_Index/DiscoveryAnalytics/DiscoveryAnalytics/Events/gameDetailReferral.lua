-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameDetailReferral
-- Decompile time: 4.80 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local Cryo = require(Parent.Cryo)
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppGameDetailEventMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGameDetailEventMobileAdsId
local FFlagLuaAppMigrateGameEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateGameEventsTelemetryService
local FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local v1 = game:DefineFastInt("LuaAppGameDetailReferralEventThrottlingHundredthsPercent", 10000)
local v2 = game:DefineFastInt("LuaAppGameDetailReferralShadowThrottlingHundredthsPercent", 10000)
local u71 = nil

if FFlagLuaAppMigrateGameEventsTelemetryService then
    u71 = {
        eventName = "gameDetailReferral",
        description = "Fires when the user navigates to game details",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 2, 4},
    }
end

local u82 = nil

if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
    u82 = {
        eventName = "gameDetailReferralShadow",
        description = "Shadow traffic for gameDetailReferral event recovery percentage",
        backends = {"EventIngest"},
        throttlingPercentage = v2,
        lastUpdated = {26, 3, 4},
    }
end

local u210 = t.strictInterface({
    pg = t.string,
    universeId = t.union(t.string, t.number),
    navigationUniverseId = t.optional(t.string),
    pos = t.optional(t.number),
    pid = t.optional(t.union(t.number, t.string)),
    sortPos = t.optional(t.number),
    ad = t.optional(t.string),
    isAd = t.optional(t.boolean),
    nativeAdData = t.optional(t.string),
    gameSetTargetId = t.optional(t.number),
    gameSetTypeId = t.optional(t.string),
    tis = t.optional(t.number),
    refId = t.optional(t.string),
    src = t.optional(t.string),
    friendId = t.optional(t.string),
    position = t.optional(t.number),
    absolutePosition = t.optional(t.number),
    fromWhere = t.optional(t.string),
    locale = t.optional(t.string),
    conversationId = t.optional(t.number),
    shareLinkType = t.optional(t.string),
    shareLinkId = t.optional(t.string),
    rowOnPage = t.optional(t.number),
    appliedFilters = t.optional(t.string),
    topicDataPosition = t.optional(t.number),
    refSongId = if not FFlagEnableTopSongsSort then nil else t.optional(t.string),
    isSdui = t.optional(t.boolean),
    contentType = t.optional(t.string),
    actionType = t.optional(t.string),
    interactionUuid = t.optional(t.string),
    positionInRow = t.optional(t.number),
    rowNumber = t.optional(t.number),
    heroUnitId = t.optional(t.string),
    loadSource = t.optional(t.string),
    tileType = t.optional(t.string),
    sortSubId = t.optional(t.string),
    analyticsData = t.optional(t.table),
    seeAllFlag = t.optional(t.number),
})

local function addMobileAdvertisingIdToEventParams(a1) -- Line: 88; upvalues: AppStorageService (val)
    local Item = AppStorageService:GetItem("MobileAdvertisingId")

    if Item and Item ~= "" then
        a1.mobileAdvertisingId = Item
    end
end

return function(a1, a2, a3)
    -- Line: 95
    -- upvalues: u210 (val), DiscoveryEventErrorLogger (val), HttpService (val)
    -- upvalues: FFlagLuaAppGameDetailEventMobileAdsId (val), AppStorageService (val), Cryo (val)
    -- upvalues: FFlagLuaAppMigrateGameEventsTelemetryService (val), TelemetryService (val), u71 (ref)
    -- upvalues: getPlatformTarget (val), FFlagLuaAppGameEventsTelemetryServiceShadowTraffic (val), u82 (ref)
    -- types: a2: string
    local v1, v2 = u210(a3)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameDetailReferralInvalidInterface", v2)
    end

    if not a3.interactionUuid then
        a3.interactionUuid = HttpService:GenerateGUID(false)
    end

    if not a3.contentType then
        a3.contentType = "Game"
    end

    if not a3.actionType then
        a3.actionType = "OpenGameDetails"
    end

    if FFlagLuaAppGameDetailEventMobileAdsId then
        local Item = AppStorageService:GetItem("MobileAdvertisingId")

        if Item and Item ~= "" then
            a3.mobileAdvertisingId = Item
        end
    end

    local v3 = if not a3.analyticsData then
        a3
    else
        Cryo.Dictionary.join(
            a3.analyticsData,
            a3,
            {analyticsData = Cryo.None}
        )

    if not FFlagLuaAppMigrateGameEventsTelemetryService then
        a1:sendEventDeferred(a2, "gameDetailReferral", v3)
    else
        v3.isSdui = if v3.isSdui ~= true then
            if v3.isSdui ~= false then nil else "false"
        else
            "true"
        v3.isAd = if v3.isAd ~= true then if v3.isAd ~= false then nil else "false" else "true"

        TelemetryService:LogEvent(
            u71,
            {
                eventContext = a2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v3,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end

    if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
        local v4 = table.clone(v3)
        v4.isSdui = if v4.isSdui ~= true then
            if v4.isSdui ~= false then v4.isSdui else "false"
        else
            "true"
        v4.isAd = if v4.isAd ~= true then
            if v4.isAd ~= false then v4.isAd else "false"
        else
            "true"

        TelemetryService:LogEvent(
            u82,
            {
                eventContext = a2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v4,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end
end