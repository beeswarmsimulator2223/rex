-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Services.Analytics
-- Decompile time: 7.41 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Cryo = require(CorePackages.Packages.Cryo)
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local default = (require(CorePackages.Workspace.Packages.LoggingProtocol)).default
local EventStreamReporter = require(CorePackages.Workspace.Packages.TelemetryService).EventStreamReporter
local UnifiedEventLogEnums = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogEnums
local UnifiedLoggingSurface = require(CorePackages.Workspace.Packages.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local UnifiedEventLogConstants = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogConstants
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local TIMED_OPTION_BY_DAYS = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Constants.TIMED_OPTION_BY_DAYS
local AXUnifiedEventFilter = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).AXUnifiedEventFilter
local UnifiedEventCounterAggregator = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventCounterAggregator
local FFlagAXUnifiedEventCounters = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventJourneySession
local JourneySession = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Lib.JourneySession
local getMarketplaceUnifiedItemType = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedItemType
local getMarketplaceUnifiedAssetType = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedAssetType
local getMarketplaceUnifiedBundleType = (require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics)).Utils.getMarketplaceUnifiedBundleType
local u138 = {}
u138.__index = u138

function u138.__tostring() -- Line: 54
    return "Service(Analytics)"
end

function u138.new(a1, a2, a3)
    -- Line: 60
    -- upvalues: u138 (val), EventStreamReporter (val), default (val), Players (val), UnifiedEventLogEnums (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), getMarketplaceUnifiedItemType (val)
    -- upvalues: TIMED_OPTION_BY_DAYS (val), ItemTypeEnum (val), getMarketplaceUnifiedAssetType (val)
    -- upvalues: getMarketplaceUnifiedBundleType (val), UserInputService (val), HttpService (val), RunService (val)
    -- upvalues: RbxAnalyticsService (val)
    -- types: a3: number?
    local u3 = {}
    setmetatable(u3, u138)

    u3.eventStream = EventStreamReporter.new(default)
    u3.pid = tostring(game.PlaceId)
    u3.uid = tostring(Players.LocalPlayer.UserId)
    u3.feature = "inspectAndBuy"
    u3.inspecteeUid = a1
    u3.ctx = a2
    u3.version = a3

    function u3.reportOpenInspectMenu() -- Line: 73; upvalues: u3 (val)
        u3:report(
            "inspectUser",
            {}
        )
    end

    function u3.reportTryOnButtonClicked(a1, a2) -- Line: 80; upvalues: u3 (val)
        u3:report(
            "tryItem",
            {itemType = a1, itemID = a2}
        )
    end

    function u3.reportFavoriteItem(a1, a2, a3, a4, a5, a6) -- Line: 90; upvalues: u3 (val)
        u3:report(
            "favoriteItem",
            {
                itemType = a1,
                itemID = a2,
                favorite = a3,
                success = a4,
                failureReason = a5,
                favoriteCount = a6,
            }
        )
    end

    function u3.reportPurchaseAttempt(a1, a2) -- Line: 104; upvalues: u3 (val)
        u3:report(
            "purchaseAttemptItem",
            {itemType = a1, itemID = a2}
        )
    end

    function u3.reportPurchaseAttemptUnifiedEvent(a1, a2, a3)
        -- Line: 114
        -- upvalues: u3 (val), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval)
        -- upvalues: getMarketplaceUnifiedItemType (upval), TIMED_OPTION_BY_DAYS (upval), ItemTypeEnum (upval)
        -- upvalues: getMarketplaceUnifiedAssetType (upval), getMarketplaceUnifiedBundleType (upval)
        -- types: a3: table
        local v1 = {action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT}
        v1.itemId = if not FFlagAXUnifiedEventStrictPayloads then
            a2
        else
            if a2 == nil then a2 else tostring(a2)
        v1.itemType = if not FFlagAXUnifiedEventStrictPayloads then
            a1
        else
            getMarketplaceUnifiedItemType(a1)
        v1.organicTimedOption = if a3.timedOptionDays == nil then
            nil
        else
            TIMED_OPTION_BY_DAYS[a3.timedOptionDays]
        v1.assetType = if a1 ~= ItemTypeEnum.Asset then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                a3.itemSubType
            else
                getMarketplaceUnifiedAssetType(a3.itemSubType)
        v1.bundleType = if a1 ~= ItemTypeEnum.Bundle then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                a3.itemSubType
            else
                getMarketplaceUnifiedBundleType(a3.itemSubType)
        v1.organicItemPrice = a3.price or 0

        u3:reportUnifiedEvent(v1)

        u3:report(
            "purchaseAttemptItem",
            {itemType = a1, itemID = a2}
        )
    end

    function u3.reportPurchaseSuccessUnifiedEvent(a1, a2, a3)
        -- Line: 144
        -- upvalues: u3 (val), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval)
        -- upvalues: getMarketplaceUnifiedItemType (upval), TIMED_OPTION_BY_DAYS (upval), ItemTypeEnum (upval)
        -- upvalues: getMarketplaceUnifiedAssetType (upval), getMarketplaceUnifiedBundleType (upval)
        -- types: a3: table
        local v1 = {action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS}
        v1.itemId = if not FFlagAXUnifiedEventStrictPayloads then
            a2
        else
            if a2 == nil then a2 else tostring(a2)
        v1.itemType = if not FFlagAXUnifiedEventStrictPayloads then
            a1
        else
            getMarketplaceUnifiedItemType(a1)
        v1.organicTimedOption = if a3.timedOptionDays == nil then
            nil
        else
            TIMED_OPTION_BY_DAYS[a3.timedOptionDays]
        v1.assetType = if a1 ~= ItemTypeEnum.Asset then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                a3.itemSubType
            else
                getMarketplaceUnifiedAssetType(a3.itemSubType)
        v1.bundleType = if a1 ~= ItemTypeEnum.Bundle then
            nil
        else
            if not FFlagAXUnifiedEventStrictPayloads then
                a3.itemSubType
            else
                getMarketplaceUnifiedBundleType(a3.itemSubType)
        v1.organicItemPrice = a3.price or 0

        u3:reportUnifiedEvent(v1)

        u3:report(
            "purchaseSuccessItem",
            {itemType = a1, itemID = a2}
        )
    end

    function u3.reportPurchaseSuccess(a1, a2) -- Line: 174; upvalues: u3 (val)
        u3:report(
            "purchaseSuccessItem",
            {itemType = a1, itemID = a2}
        )
    end

    function u3.reportItemDetailPageOpened(a1, a2) -- Line: 188; upvalues: u3 (val)
        u3:report(
            "itemDetailView",
            {itemType = a1, itemID = a2}
        )
    end

    u3.platformStr = (function() -- Line: 198; upvalues: UserInputService (upval), HttpService (upval)
        local Platform = UserInputService:GetPlatform()
        local v1 = "Unknown"

        if Platform == Enum.Platform.Windows then
            return "Windows"
        end

        if Platform == Enum.Platform.OSX then
            return "OSX"
        end

        if Platform == Enum.Platform.IOS then
            return "IOS"
        end

        if Platform == Enum.Platform.Android then
            local UserAgent = HttpService:GetUserAgent()
            v1 = if not string.find(UserAgent, "AmazonAppStore") then "Android" else "Amazon"

            if string.find(UserAgent, "OculusQuest3Store") then
                return "Quest"
            end

            return v1
        end

        if Platform ~= Enum.Platform.XBoxOne and Platform ~= Enum.Platform.XBox360 then
            if Platform == Enum.Platform.UWP then
                return "UWP"
            end

            if Platform == Enum.Platform.PS4
                or Platform == Enum.Platform.PS3
                or Platform == Enum.Platform.PS5 then
                v1 = "PlayStation"
            end

            return v1
        end

        return "XBox"
    end)()

    function u3.sendCounter(a1) -- Line: 231; upvalues: RunService (upval), u3 (val), RbxAnalyticsService (upval)
        if RunService:IsStudio() then
            return
        end

        local v1 = "inspectAndBuy" .. "_" .. u3.platformStr .. "_" .. a1
        RbxAnalyticsService:ReportCounter(v1)
    end

    return u3
end

function u138:report(a2, a3) -- Line: 243; upvalues: Cryo (val)
    self.eventStream:sendTelemetryEvent(
        self.ctx,
        a2,
        (Cryo.Dictionary.join(
            {
                feature = "inspectAndBuy",
                event_sender_api = 2,
                pid = self.pid,
                uid = self.uid,
                inspecteeUid = self.inspecteeUid,
                inspectAndBuyVersion = self.version,
            },
            a3
        ))
    )
end

function u138:reportUnifiedEvent(a2)
    -- Line: 257
    -- upvalues: UnifiedLoggingSurface (val), Cryo (val), FFlagAXUnifiedEventJourneySession (val), JourneySession (val)
    -- upvalues: FFlagAXUnifiedEventCounters (val), UnifiedEventCounterAggregator (val), AXUnifiedEventFilter (val)
    -- upvalues: UnifiedEventLogConstants (val)
    local v1 = Cryo.Dictionary.join(
        {surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY},
        a2,
        if not FFlagAXUnifiedEventJourneySession then {} else {journeySessionId = JourneySession.get()}
    )

    if FFlagAXUnifiedEventCounters then
        UnifiedEventCounterAggregator.record(
            v1,
            AXUnifiedEventFilter.filter(
                v1,
                {skipReporting = true}
            )
        )
    end

    self.eventStream:sendTelemetryEvent(self.ctx, UnifiedEventLogConstants.EVENT_NAME, v1)
end

return u138