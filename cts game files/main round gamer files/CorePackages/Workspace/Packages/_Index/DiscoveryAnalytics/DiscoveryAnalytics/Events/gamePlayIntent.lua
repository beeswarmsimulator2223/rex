-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gamePlayIntent
-- Decompile time: 13.48 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")
local TelemetryService = game:GetService("TelemetryService")
local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local Cryo = require(Parent.Cryo)
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppGamePlayIntentEventMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGamePlayIntentEventMobileAdsId
local FFlagTraversalHistoryDiscoveryTelemetry = require(Parent.SharedFlags).FFlagTraversalHistoryDiscoveryTelemetry
local FFlagLuaAppMigrateGameEventsTelemetryService = require(Parent.SharedFlags).FFlagLuaAppMigrateGameEventsTelemetryService
local FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = require(Parent.SharedFlags).FFlagLuaAppGameEventsTelemetryServiceShadowTraffic
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagEnableExperienceInviteCardJoinAnalytics = require(Parent.SharedFlags).FFlagEnableExperienceInviteCardJoinAnalytics
local v1 = game:DefineFastInt("LuaAppGamePlayIntentEventThrottlingHundredthsPercent", 10000)
local v2 = game:DefineFastInt("LuaAppGamePlayIntentShadowThrottlingHundredthsPercent", 10000)
local Constants = require(DiscoveryAnalytics.Constants)
local u82 = nil

if FFlagLuaAppMigrateGameEventsTelemetryService then
    u82 = {
        eventName = "gamePlayIntent",
        description = "Fires when the user clicks on a Play Button",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 2, 4},
    }
end

local u93 = nil

if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
    u93 = {
        eventName = "gamePlayIntentShadow",
        description = "Shadow traffic for gamePlayIntent event recovery percentage",
        backends = {"EventIngest"},
        throttlingPercentage = v2,
        lastUpdated = {26, 3, 4},
    }
end

local v3 = t.strictInterface({
    placeId = t.union(t.string, t.number),
    rootPlaceId = t.union(t.number, t.string),
    referralSource = t.optional(t.string),
    sortIndex = t.optional(t.string),
    sortEntryIndex = t.optional(t.string),
    gameSetTypeId = t.optional(t.string),
    gameSetTargetId = t.optional(t.number),
    linkId = t.optional(t.union(t.string, t.number)),
    linkType = t.optional(t.string),
    linkStatus = t.optional(t.string),
    conversationId = t.optional(t.union(t.number, t.string)),
    joinAttemptId = t.optional(t.string),
    uid = t.optional(t.string),
    launchData = t.optional(t.string),
    pageName = t.optional(t.string),
})
local v4 = t.strictInterface({
    placeId = t.union(t.string, t.number),
    rootPlaceId = t.union(t.number, t.string),
    referralSource = t.optional(t.string),
    universeId = t.string,
    launchData = t.optional(t.string),
    tileType = t.optional(t.string),
    nativeAdData = t.optional(t.string),
    pageName = t.optional(t.string),
    actionType = t.optional(t.string),
})
local v5 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    universeId = t.string,
    referralSource = t.optional(t.string),
    sortIndex = t.string,
    sortEntryIndex = t.string,
    gameSetTypeId = t.optional(t.string),
    gameSetTargetId = t.optional(t.number),
    appliedFilters = t.optional(t.string),
    topicDataPosition = t.optional(t.number),
    nativeAdData = t.optional(t.string),
    pageName = t.optional(t.string),
    positionInRow = t.optional(t.number),
    rowNumber = t.optional(t.number),
    feedRowNumber = t.optional(t.number),
    heroUnitId = t.optional(t.string),
    loadSource = t.optional(t.string),
    launchData = t.optional(t.string),
    sortSubId = t.optional(t.string),
    tileType = t.string,
    analyticsData = t.optional(t.table),
    actionType = t.optional(t.string),
})
local v6 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    universeId = t.string,
    sortEntryIndex = t.string,
    gameSetTypeId = t.string,
    sortIndex = t.string,
    rowOnPage = t.optional(t.number),
    topicDataPosition = t.optional(t.number),
    nativeAdData = t.optional(t.string),
    pageName = t.optional(t.string),
    launchData = t.optional(t.string),
    tileType = t.string,
    positionInRow = t.optional(t.number),
    rowNumber = t.optional(t.number),
    feedRowNumber = t.optional(t.number),
    actionType = t.optional(t.string),
})
local v7 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    joinAttemptId = t.optional(t.string),
    friendId = t.string,
    pageName = t.optional(t.string),
})
local v8 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    joinAttemptId = t.optional(t.string),
    friendId = t.string,
    pageName = t.optional(t.string),
})
local v9 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    joinAttemptId = t.optional(t.string),
    conversationId = t.optional(t.string),
    pageName = t.optional(t.string),
})
local v10 = if not FFlagEnableExperienceInviteCardJoinAnalytics then
    nil
else
    t.strictInterface({
        placeId = t.string,
        rootPlaceId = t.number,
        universeId = t.string,
        joinAttemptId = t.optional(t.string),
        conversationId = t.optional(t.string),
    })
local v11 = t.strictInterface({
    placeId = t.union(t.string, t.number),
    rootPlaceId = t.union(t.number, t.string),
    linkId = t.string,
    linkType = t.string,
    linkStatus = t.string,
    joinAttemptId = t.optional(t.string),
    pageName = t.optional(t.string),
})
local v12 = t.strictInterface({
    friendId = t.string,
    pageName = t.string,
    placeId = t.optional(t.string),
    rootPlaceId = t.optional(t.string),
    joinAttemptId = t.string,
})
local v13 = t.strictInterface({
    placeId = t.string,
    rootPlaceId = t.number,
    universeId = t.string,
    referralSource = t.string,
    sortIndex = t.string,
    sortEntryIndex = t.string,
    gameSetTypeId = t.string,
    gameSetTargetId = t.optional(t.number),
    topicDataPosition = t.optional(t.number),
    nativeAdData = t.optional(t.string),
    pageName = t.optional(t.string),
    tileType = t.string,
    actionType = t.optional(t.string),
})
local v14 = if not FFlagTraversalHistoryDiscoveryTelemetry then
    nil
else
    t.strictInterface({
        placeId = t.string,
        universeId = t.string,
        sortEntryIndex = t.string,
        pageName = t.optional(t.string),
    })
local u401 = {
    PlayButton = v4,
    [Constants.Context.ExperienceTile] = v5,
    [Constants.Context.SearchExperienceTile] = v6,
    [Constants.Context.PeopleListInHomePage] = v7,
    [Constants.Context.GamePlayIntentInPlacesList] = v8,
    ["shareLinks"] = v11,
    ["PlayGameFromPlayTogether"] = v3,
    ["PlayGameFromLinkCard"] = v9,
}
local v15 = if not FFlagEnableExperienceInviteCardJoinAnalytics then nil else v10
u401[Constants.Context.ChatInviteCard] = v15
u401[Constants.Context.PlayerContextualMenu] = v12
u401[Constants.Context.HoldToPlayLauncher] = v13
v15 = if not FFlagTraversalHistoryDiscoveryTelemetry then nil else v14
u401[Constants.Context.InExpHistoryTile] = v15
v15 = if not FFlagLuaAppContinueSortInstantPlay then nil else v5
u401[Constants.Context.InstantPlay] = v15

local function addMobileAdvertisingIdToEventParams(a1) -- Line: 225; upvalues: AppStorageService (val)
    local Item = AppStorageService:GetItem("MobileAdvertisingId")

    if Item and Item ~= "" then
        a1.mobileAdvertisingId = Item
    end
end

return function(a1, a2, a3)
    -- Line: 232
    -- upvalues: u401 (val), DiscoveryEventErrorLogger (val), HttpService (val)
    -- upvalues: FFlagLuaAppGamePlayIntentEventMobileAdsId (val), AppStorageService (val)
    -- upvalues: FFlagLuaAppMigrateGameEventsTelemetryService (val), Cryo (val), TelemetryService (val), u82 (ref)
    -- upvalues: getPlatformTarget (val), FFlagLuaAppGameEventsTelemetryServiceShadowTraffic (val), u93 (ref)
    -- types: a2: string
    local v1

    if u401[a2] == nil then
        DiscoveryEventErrorLogger.reportError(
            "GamePlayIntentMissingInterface",
            ("Missing interface for eventContext %* to type check gamePlayIntent event parameters"):format(a2),
            {eventContext = a2}
        )
    else
        local v2
        v1, v2 = u401[a2](a3)

        if not v1 then
            DiscoveryEventErrorLogger.reportError("GamePlayIntentInvalidInterface", v2)
        end
    end

    local analyticsData = a3.analyticsData

    if not a3.interactionUuid then
        a3.interactionUuid = HttpService:GenerateGUID(false)
    end

    if not a3.contentType then
        a3.contentType = "Game"
    end

    if not a3.actionType then
        a3.actionType = "PlayButtonClick"
    end

    if FFlagLuaAppGamePlayIntentEventMobileAdsId then
        local Item = AppStorageService:GetItem("MobileAdvertisingId")

        if Item and Item ~= "" then
            a3.mobileAdvertisingId = Item
        end
    end

    if not FFlagLuaAppMigrateGameEventsTelemetryService then
        v1 = {
            placeId = a3.placeId,
            rootPlaceId = a3.rootPlaceId,
            universeId = a3.universeId,
            referralSource = a3.referralSource,
            sortIndex = a3.sortIndex,
            sortEntryIndex = a3.sortEntryIndex,
            gameSetTypeId = a3.gameSetTypeId,
            gameSetTargetId = a3.gameSetTargetId,
            linkId = a3.linkId,
            linkType = a3.linkType,
            linkStatus = a3.linkStatus,
            conversationId = a3.conversationId,
            joinAttemptId = a3.joinAttemptId,
            friendId = a3.friendId,
            pageName = a3.pageName,
            rowOnPage = a3.rowOnPage,
            appliedFilters = a3.appliedFilters,
            topicDataPosition = a3.topicDataPosition,
            nativeAdData = a3.nativeAdData,
            interactionUuid = a3.interactionUuid,
            contentType = a3.contentType,
            actionType = a3.actionType,
            positionInRow = a3.positionInRow,
            rowNumber = a3.rowNumber,
            feedRowNumber = a3.feedRowNumber,
            heroUnitId = a3.heroUnitId,
        }
        v1.mobileAdvertisingId = if not FFlagLuaAppGamePlayIntentEventMobileAdsId then
            nil
        else
            a3.mobileAdvertisingId
        v1.loadSource = a3.loadSource
        v1.launchData = if not a3.launchData then nil else a3.launchData
        v1.sortSubId = a3.sortSubId
        v1.tileType = a3.tileType

        if analyticsData then
            v1 = Cryo.Dictionary.join(analyticsData, v1)
        end

        a1:sendEventDeferred(a2, "gamePlayIntent", v1)
    else
        v1 = {
            placeId = a3.placeId,
            rootPlaceId = a3.rootPlaceId,
            universeId = a3.universeId,
            referralSource = a3.referralSource,
            sortIndex = a3.sortIndex,
            sortEntryIndex = a3.sortEntryIndex,
            gameSetTypeId = a3.gameSetTypeId,
            gameSetTargetId = a3.gameSetTargetId,
            linkId = a3.linkId,
            linkType = a3.linkType,
            linkStatus = a3.linkStatus,
            conversationId = a3.conversationId,
            joinAttemptId = a3.joinAttemptId,
            friendId = a3.friendId,
            pageName = a3.pageName,
            rowOnPage = a3.rowOnPage,
            appliedFilters = a3.appliedFilters,
            topicDataPosition = a3.topicDataPosition,
            nativeAdData = a3.nativeAdData,
            interactionUuid = a3.interactionUuid,
            contentType = a3.contentType,
            actionType = a3.actionType,
            positionInRow = a3.positionInRow,
            rowNumber = a3.rowNumber,
            feedRowNumber = a3.feedRowNumber,
            heroUnitId = a3.heroUnitId,
        }
        v1.mobileAdvertisingId = if not FFlagLuaAppGamePlayIntentEventMobileAdsId then
            nil
        else
            a3.mobileAdvertisingId
        v1.loadSource = a3.loadSource
        v1.launchData = if not a3.launchData then nil else a3.launchData
        v1.sortSubId = a3.sortSubId
        v1.tileType = a3.tileType

        if analyticsData then
            v1 = Cryo.Dictionary.join(analyticsData, v1)
        end

        TelemetryService:LogEvent(
            u82,
            {
                eventContext = a2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v1,
                legacyOverrideTargetForEventIngest = getPlatformTarget(),
            }
        )
    end

    if FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
        local v3 = {
            eventContext = a2,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = {
                placeId = a3.placeId,
                rootPlaceId = a3.rootPlaceId,
                universeId = a3.universeId,
                referralSource = a3.referralSource,
                sortIndex = a3.sortIndex,
                sortEntryIndex = a3.sortEntryIndex,
                gameSetTypeId = a3.gameSetTypeId,
                gameSetTargetId = a3.gameSetTargetId,
                linkId = a3.linkId,
                linkType = a3.linkType,
                linkStatus = a3.linkStatus,
                conversationId = a3.conversationId,
                joinAttemptId = a3.joinAttemptId,
                friendId = a3.friendId,
                pageName = a3.pageName,
                rowOnPage = a3.rowOnPage,
                appliedFilters = a3.appliedFilters,
                topicDataPosition = a3.topicDataPosition,
                nativeAdData = a3.nativeAdData,
                interactionUuid = a3.interactionUuid,
                contentType = a3.contentType,
                actionType = a3.actionType,
                positionInRow = a3.positionInRow,
                rowNumber = a3.rowNumber,
                feedRowNumber = a3.feedRowNumber,
                heroUnitId = a3.heroUnitId,
                mobileAdvertisingId = if not FFlagLuaAppGamePlayIntentEventMobileAdsId then nil else a3.mobileAdvertisingId,
                loadSource = a3.loadSource,
                launchData = if not a3.launchData then nil else a3.launchData,
                sortSubId = a3.sortSubId,
                tileType = a3.tileType,
            },
            legacyOverrideTargetForEventIngest = getPlatformTarget(),
        }
        TelemetryService:LogEvent(u93, v3)
    end
end