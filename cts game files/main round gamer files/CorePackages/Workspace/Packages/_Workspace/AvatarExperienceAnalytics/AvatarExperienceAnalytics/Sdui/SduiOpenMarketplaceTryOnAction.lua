-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Sdui.SduiOpenMarketplaceTryOnAction
-- Decompile time: 38.75 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.UnifiedEventEnums)

local UnifiedEventLogConstants = require(AvatarExperienceAnalytics.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local sendUnifiedEventLog = require(AvatarExperienceAnalytics.sendUnifiedEventLog)
local UnifiedEventCounterAggregator = require(AvatarExperienceAnalytics.Lib.UnifiedEventCounterAggregator)
local AXUnifiedEventFilter = require(AvatarExperienceAnalytics.AXUnifiedEventFilter)
local FFlagAXUnifiedEventCounters = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local DiscoveryTabCategory = require(Parent.AvatarExperienceNavigation).Enums.DiscoveryTabCategory
local NavigationRodux = require(Parent.NavigationRodux)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local AppPage = RobloxAppEnums.AppPage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local AnalyticsService = require(AvatarExperienceAnalytics.AnalyticsService)
local ImpressionEnums = require(AvatarExperienceAnalytics.Enums.ImpressionEnums)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAXEnableHomeTryOnComplexView = SharedFlags.FFlagAXEnableHomeTryOnComplexView
local FFlagAXFixHomeAvatarsUnifiedPurchase = SharedFlags.FFlagAXFixHomeAvatarsUnifiedPurchase
local FFlagAXDiscoveryItemPurchaseAttribution = SharedFlags.FFlagAXDiscoveryItemPurchaseAttribution
local FFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u89 = game:DefineFastFlag("AXFixHomepageTryOnScreenAnalytics", false)
local u90 = {}
u90[AppPage.Home] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE
u90[AppPage.SearchPage] = ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_SEARCH_RESULTS
local Campaign = AppPage.Campaign
u90[Campaign] = if not FFlagAppIaHomeCampaignSubTab then
    nil
else
    ImpressionEnums.MarketplaceSurfaceType.DISCOVERY_HOMEPAGE
local u107 = {}
u107[AppPage.Home] = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE
u107[AppPage.SearchPage] = UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS
local Campaign_2 = AppPage.Campaign
u107[Campaign_2] = if not FFlagAppIaHomeCampaignSubTab then
    nil
else
    UnifiedLoggingSurface.DISCOVERY_HOMEPAGE

local function reportOpenMarketplaceTryOnPropError(a1, a2, a3)
    -- Line: 61
    -- upvalues: SduiActionType (val), SduiErrorType (val)
    -- types: a2: string, a3: string?
    local v1 = {name = SduiActionType.OpenMarketplaceTryOn, message = a2}

    if a3 ~= nil then
        v1.propName = a3
    end

    a1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, v1, a1.appPage)
end

return function(a1, a2, a3)
    -- Line: 74
    -- upvalues: SduiActionType (val), SduiErrorType (val), UnifiedEventLogEnums (val)
    -- upvalues: FFlagAXUnifiedEventCounters (val), u107 (val), FFlagAppIaHomeCampaignSubTab (val), AppPage (val)
    -- upvalues: DiscoveryTabCategory (val), FFlagAXFixHomeAvatarsUnifiedPurchase (val)
    -- upvalues: findAnalyticsFieldInAncestors (val), u90 (val), ImpressionEnums (val), u89 (val)
    -- upvalues: AnalyticsService (val), FFlagAXUnifiedEventStrictPayloads (val), UnifiedLoggingSurface (val)
    -- upvalues: FFlagAXDiscoveryItemPurchaseAttribution (val), sendUnifiedEventLog (val)
    -- upvalues: UnifiedEventCounterAggregator (val), AXUnifiedEventFilter (val), UnifiedEventLogConstants (val)
    -- upvalues: AvatarScreen (val), FFlagAXEnableHomeTryOnComplexView (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val)
    local CAMPAIGN, itemPrice_2, requestId_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, widgetId_2, widgetItemIds_2,
        widgetType_2
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenMarketplaceTryOn},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local itemId = actionParams.itemId
    local v10 = tostring(itemId)

    if itemId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenMarketplaceTryOn,
                message = ("Missing itemId: %*"):format(v10),
                propName = "itemId",
            },
            a3.appPage
        )
        return
    end

    local v11 = tostring(actionParams.itemType)

    if v11 ~= "Asset" and v11 ~= "Bundle" and v11 ~= "Look" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenMarketplaceTryOn,
                message = ("Invalid itemType: %*"):format(v11),
                propName = "itemType",
            },
            a3.appPage
        )
        return
    end

    local ASSET = if v11 ~= "Asset" then
        if v11 ~= "Bundle" then
            if v11 ~= "Look" then
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.UNDEFINED_ITEM_TYPE
            else
                UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
        else
            UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
    else
        UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
    local itemSubTypeName = actionParams.itemSubTypeName

    if v11 ~= "Asset" and v11 ~= "Bundle" then
        itemPrice_2 = if not FFlagAXUnifiedEventCounters then
            actionParams.itemPrice
        else
            tonumber(actionParams.itemPrice)

        if itemPrice_2 == nil then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = SduiActionType.OpenMarketplaceTryOn,
                    message = ("Missing itemPrice: %*"):format(itemPrice_2),
                    propName = "itemPrice",
                },
                a3.appPage
            )
        end

        v1 = v11 .. v10
        v3 = u107[a3.appPage]
        CAMPAIGN = if not FFlagAppIaHomeCampaignSubTab then
            nil
        else
            if a3.appPage ~= AppPage.Campaign then nil else DiscoveryTabCategory.CAMPAIGN
        v4 = nil

        if FFlagAXFixHomeAvatarsUnifiedPurchase then
            v4 = {
                widgetId = findAnalyticsFieldInAncestors("widgetId", a2),
                widgetType = findAnalyticsFieldInAncestors("widgetType", a2),
                widgetItemIds = findAnalyticsFieldInAncestors("widgetItemIds", a2),
                requestId = findAnalyticsFieldInAncestors("requestId", a2),
                itemPosition = findAnalyticsFieldInAncestors("itemPosition", a2),
            }
        end

        v5 = "TryOnScreen"
        v2 = u90[a3.appPage]

        if v2 ~= nil then
            v6 = {
                group = "AvatarItemWidgetClick",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = v2,
                item_id = itemId,
                item_type = v11,
            }

            if not u89 and a3.appPage == AppPage.Home then
                v5 = "HomeTryOnScreen"
                v6 = {
                    group = "HomePageAvatarWidgetClick",
                    actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                    surface = ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE,
                    item_id = itemId,
                    item_type = v11,
                }
            end

            if not FFlagAppIaHomeCampaignSubTab or a3.appPage ~= AppPage.Campaign then
                v6.event_sender_api = ImpressionEnums.MarketplaceEventSenderAPI.SEND_ROBLOX_TELEMETRY_EVENT
                AnalyticsService.EventStream:sendTelemetryEvent(v5, "marketplaceOrganicFELog", v6)
            end

            if not FFlagAXFixHomeAvatarsUnifiedPurchase then
                v7 = {
                    widgetId = "DiscoveryHomepageAvatarWidget:1234",
                    widgetType = "DiscoveryHomepageAvatarWidget",
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
                    surface = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE,
                    itemId = itemId,
                    itemType = ASSET,
                    uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP,
                    widgetItemPrice = itemPrice_2,
                }
            else
                v8 = v4
                v9 = false

                if v8.widgetId ~= nil then
                    v9 = false

                    if v8.widgetType ~= nil then
                        v9 = false

                        if v8.widgetItemIds ~= nil then
                            v9 = v8.requestId ~= nil
                        end
                    end
                end

                v7 = {
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
                    surface = v3,
                    itemId = if not FFlagAXUnifiedEventStrictPayloads then itemId else v10,
                    itemType = ASSET,
                }

                if not v9 then
                    v7.organicItemPrice = itemPrice_2
                else
                    widgetId_2 = if not FFlagAXUnifiedEventStrictPayloads then
                        v8.widgetId
                    else
                        tostring(v8.widgetId)
                    v7.widgetId = widgetId_2
                    widgetType_2 = if not FFlagAXUnifiedEventStrictPayloads then
                        v8.widgetType
                    else
                        tostring(v8.widgetType)
                    v7.widgetType = widgetType_2
                    widgetItemIds_2 = if not FFlagAXUnifiedEventStrictPayloads then
                        v8.widgetItemIds
                    else
                        tostring(v8.widgetItemIds)
                    v7.widgetItemIds = widgetItemIds_2
                    requestId_2 = if not FFlagAXUnifiedEventStrictPayloads then
                        v8.requestId
                    else
                        tostring(v8.requestId)
                    v7.requestId = requestId_2
                    v7.uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP
                    v7.widgetItemPrice = itemPrice_2
                end
            end

            v7.category = CAMPAIGN

            if not FFlagAXDiscoveryItemPurchaseAttribution then
                if FFlagAXUnifiedEventCounters then
                    UnifiedEventCounterAggregator.record(
                        v7,
                        AXUnifiedEventFilter.filter(
                            v7,
                            {skipReporting = true}
                        )
                    )
                end

                AnalyticsService.EventStream:sendTelemetryEvent(UnifiedEventLogConstants.EVENT_NAME, UnifiedEventLogConstants.EVENT_NAME, v7)
            else
                sendUnifiedEventLog(v7)
            end
        else
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = SduiActionType.OpenMarketplaceTryOn,
                    message = ("Unsupported appPage for OpenMarketplaceTryOn action: %*"):format(a3.appPage),
                },
                a3.appPage
            )
        end

        v6 = {
            name = AppPage.AvatarExperienceWrapper,
            detail = v1,
            extraProps = {
                routeName = AvatarScreen.TryOnItem,
                params = {
                    mountAsFullView = false,
                    mountAnimation = true,
                    showRobuxBalance = true,
                    showDropDownTopBar = true,
                    hideTab = true,
                    shouldNavigateDown = true,
                    itemId = v10,
                    itemType = v11,
                    itemSubTypeName = if v11 ~= "Look" then itemSubTypeName else nil,
                    fromSurface = v3,
                    fromCategory = CAMPAIGN,
                    detail = v1,
                    simpleView = if a3.appPage ~= AppPage.Home then
                        false
                    else
                        not FFlagAXEnableHomeTryOnComplexView,
                    avatarUnifiedAttribution = if not FFlagAXFixHomeAvatarsUnifiedPurchase then nil else v4,
                },
            },
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v6))
            return
        end

        a3.dependencies.dispatch(NavigateDown(v6))

        return
    end

    if itemSubTypeName == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenMarketplaceTryOn,
                message = ("Missing itemSubTypeName: %*"):format(itemSubTypeName),
                propName = "itemSubTypeName",
            },
            a3.appPage
        )
        return
    end

    itemPrice_2 = if not FFlagAXUnifiedEventCounters then
        actionParams.itemPrice
    else
        tonumber(actionParams.itemPrice)

    if itemPrice_2 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenMarketplaceTryOn,
                message = ("Missing itemPrice: %*"):format(itemPrice_2),
                propName = "itemPrice",
            },
            a3.appPage
        )
    end

    v1 = v11 .. v10
    v3 = u107[a3.appPage]
    CAMPAIGN = if not FFlagAppIaHomeCampaignSubTab then
        nil
    else
        if a3.appPage ~= AppPage.Campaign then nil else DiscoveryTabCategory.CAMPAIGN
    v4 = nil

    if FFlagAXFixHomeAvatarsUnifiedPurchase then
        v4 = {
            widgetId = findAnalyticsFieldInAncestors("widgetId", a2),
            widgetType = findAnalyticsFieldInAncestors("widgetType", a2),
            widgetItemIds = findAnalyticsFieldInAncestors("widgetItemIds", a2),
            requestId = findAnalyticsFieldInAncestors("requestId", a2),
            itemPosition = findAnalyticsFieldInAncestors("itemPosition", a2),
        }
    end

    v5 = "TryOnScreen"
    v2 = u90[a3.appPage]

    if v2 ~= nil then
        v6 = {
            group = "AvatarItemWidgetClick",
            actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
            surface = v2,
            item_id = itemId,
            item_type = v11,
        }

        if not u89 and a3.appPage == AppPage.Home then
            v5 = "HomeTryOnScreen"
            v6 = {
                group = "HomePageAvatarWidgetClick",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE,
                item_id = itemId,
                item_type = v11,
            }
        end

        if not FFlagAppIaHomeCampaignSubTab or a3.appPage ~= AppPage.Campaign then
            v6.event_sender_api = ImpressionEnums.MarketplaceEventSenderAPI.SEND_ROBLOX_TELEMETRY_EVENT
            AnalyticsService.EventStream:sendTelemetryEvent(v5, "marketplaceOrganicFELog", v6)
        end

        if not FFlagAXFixHomeAvatarsUnifiedPurchase then
            v7 = {
                widgetId = "DiscoveryHomepageAvatarWidget:1234",
                widgetType = "DiscoveryHomepageAvatarWidget",
                action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
                surface = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE,
                itemId = itemId,
                itemType = ASSET,
                uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP,
                widgetItemPrice = itemPrice_2,
            }
        else
            v8 = v4
            v9 = false

            if v8.widgetId ~= nil then
                v9 = false

                if v8.widgetType ~= nil then
                    v9 = false

                    if v8.widgetItemIds ~= nil then
                        v9 = v8.requestId ~= nil
                    end
                end
            end

            v7 = {
                action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_SELECTED,
                surface = v3,
                itemId = if not FFlagAXUnifiedEventStrictPayloads then itemId else v10,
                itemType = ASSET,
            }

            if not v9 then
                v7.organicItemPrice = itemPrice_2
            else
                widgetId_2 = if not FFlagAXUnifiedEventStrictPayloads then
                    v8.widgetId
                else
                    tostring(v8.widgetId)
                v7.widgetId = widgetId_2
                widgetType_2 = if not FFlagAXUnifiedEventStrictPayloads then
                    v8.widgetType
                else
                    tostring(v8.widgetType)
                v7.widgetType = widgetType_2
                widgetItemIds_2 = if not FFlagAXUnifiedEventStrictPayloads then
                    v8.widgetItemIds
                else
                    tostring(v8.widgetItemIds)
                v7.widgetItemIds = widgetItemIds_2
                requestId_2 = if not FFlagAXUnifiedEventStrictPayloads then
                    v8.requestId
                else
                    tostring(v8.requestId)
                v7.requestId = requestId_2
                v7.uiTreatmentType = UnifiedEventLogEnums.WidgetUiTreatment.ITEM_GROUP
                v7.widgetItemPrice = itemPrice_2
            end
        end

        v7.category = CAMPAIGN

        if not FFlagAXDiscoveryItemPurchaseAttribution then
            if FFlagAXUnifiedEventCounters then
                UnifiedEventCounterAggregator.record(
                    v7,
                    AXUnifiedEventFilter.filter(
                        v7,
                        {skipReporting = true}
                    )
                )
            end

            AnalyticsService.EventStream:sendTelemetryEvent(UnifiedEventLogConstants.EVENT_NAME, UnifiedEventLogConstants.EVENT_NAME, v7)
        else
            sendUnifiedEventLog(v7)
        end
    else
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = SduiActionType.OpenMarketplaceTryOn,
                message = ("Unsupported appPage for OpenMarketplaceTryOn action: %*"):format(a3.appPage),
            },
            a3.appPage
        )
    end

    v6 = {
        name = AppPage.AvatarExperienceWrapper,
        detail = v1,
        extraProps = {
            routeName = AvatarScreen.TryOnItem,
            params = {
                mountAsFullView = false,
                mountAnimation = true,
                showRobuxBalance = true,
                showDropDownTopBar = true,
                hideTab = true,
                shouldNavigateDown = true,
                itemId = v10,
                itemType = v11,
                itemSubTypeName = if v11 ~= "Look" then itemSubTypeName else nil,
                fromSurface = v3,
                fromCategory = CAMPAIGN,
                detail = v1,
                simpleView = if a3.appPage ~= AppPage.Home then false else not FFlagAXEnableHomeTryOnComplexView,
                avatarUnifiedAttribution = if not FFlagAXFixHomeAvatarsUnifiedPurchase then nil else v4,
            },
        },
    }

    if FFlagSignalsNavP3Dispatch then
        NavigationCommands.down(NavigationCommands.fromLegacyPage(v6))
        return
    end

    a3.dependencies.dispatch(NavigateDown(v6))
end