-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Analytics.FlyoutAnalytics
-- Decompile time: 4.34 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("FlyoutSidePanel")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local default = LoggingProtocol.default
local u27 = game:DefineFastFlag("FlyoutRemoveAddSessionInfo", false)
local u33 = game:DefineFastFlag("FlyoutRemoveLegacyMoreGridItemClick", false)
local u34 = {
    eventName = "coreui_flyout_side_panel_open",
    description = "FlyoutSidePanel open event, source can be Home, Chat, or Charts",
    links = "https://roblox.atlassian.net/browse/APPEXP-3739",
    backends = {"EventIngest"},
}
u34.throttlingPercentage = game:DefineFastInt("FlyoutSidePanelOpenEventThrottleHunderedthsPercent", 10000)
u34.lastUpdated = {2025, 10, 30}
local u47 = {
    eventName = "coreui_flyout_side_panel_close",
    description = "FlyoutSidePanel close event, source can be click, swipe, or shield",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
    backends = {"EventIngest"},
}
u47.throttlingPercentage = game:DefineFastInt("FlyoutSidePanelCloseEventThrottleHunderedthsPercent", 10000)
u47.lastUpdated = {2025, 10, 30}
local u60 = {
    eventName = "coreui_flyout_tooltip_show",
    description = "Flyout tooltip show event",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/9318",
    backends = {"EventIngest"},
}
u60.throttlingPercentage = game:DefineFastInt("FlyoutTooltipShowEventThrottleHunderedthsPercent", 10000)
u60.lastUpdated = {2026, 1, 21}
local u73 = {
    eventName = "coreui_flyout_tooltip_dismiss",
    description = "Flyout tooltip dismiss event, source can be click or shield",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
    backends = {"EventIngest"},
}
u73.throttlingPercentage = game:DefineFastInt("FlyoutTooltipDismissEventThrottleHunderedthsPercent", 10000)
u73.lastUpdated = {2025, 10, 30}
local u86 = {
    eventName = "coreui_flyout_content_item_click",
    description = "FlyoutSidePanel content item click event",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
    backends = {"EventIngest"},
}
u86.throttlingPercentage = game:DefineFastInt("FlyoutContentItemClickEventThrottleHunderedthsPercent", 10000)
u86.lastUpdated = {2025, 10, 30}
local u99 = {
    eventName = "coreui_flyout_content_item_impression",
    description = "FlyoutSidePanel content item impression event",
    links = "https://roblox.atlassian.net/browse/MKTUJ-5174",
    backends = {"EventIngest"},
}
u99.throttlingPercentage = game:DefineFastInt("FlyoutContentItemImpressionEventThrottleHunderedthsPercent", 10000)
u99.lastUpdated = {2026, 9, 3}
local u112 = {
    eventName = "coreui_flyout_switch_account_click",
    description = "Flyout switch account click",
    links = "",
    backends = {"EventIngest"},
}
u112.throttlingPercentage = game:DefineFastInt("FlyoutSwitchAccountClickEventThrottleHunderedthsPercent", 10000)
u112.lastUpdated = {2026, 11, 5}

local function checkEventNameMappings(a1) -- Line: 83; upvalues: FlyoutContentSettings (val); types: a1: string?
    if a1 and FlyoutContentSettings.EventNameMappings[a1] then
        return FlyoutContentSettings.EventNameMappings[a1]
    end

    return a1 or ""
end

local function logEventHelper(a1, a2, a3)
    -- Line: 90
    -- upvalues: u27 (val), FlyoutContentSettings (val), default (val)
    -- types: a2: string, a3: table
    local v1 = if not u27 then
        {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddPlaceInstanceId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        }
    else
        {
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddPlaceInstanceId,
            Enum.TelemetryStandardizedField.AddOsInfo,
        }
    local integrationId = a3.integrationId

    default:logRobloxTelemetryEvent(
        a1,
        v1,
        {
            integration_id = if not integrationId then
                integrationId or ""
            else
                if not FlyoutContentSettings.EventNameMappings[integrationId] then
                    integrationId or ""
                else
                    FlyoutContentSettings.EventNameMappings[integrationId],
            source = a3.source,
            local_timestamp = os.time(),
            count = a3.count,
        },
        a2
    )
end

local function sendMoreGridItemClickEvent_legacy(a1, a2, a3, a4) -- Line: 142
    a1:setRBXEventStream(
        "moreGridItem",
        "moreGridItemClick",
        {itemType = a2, localUserId = a3, url = a4}
    )
end

return {
    onFlyoutSidePanelClosed = function(a1) -- Line: 116; upvalues: logEventHelper (val), u47 (val); types: a1: table
        logEventHelper(u47, "flyout_close", a1)
    end,
    onFlyoutTooltipShown = function(a1) -- Line: 120; upvalues: logEventHelper (val), u60 (val); types: a1: table
        logEventHelper(u60, "flyout_tooltip_show", a1)
    end,
    onFlyoutTooltipDismissed = function(a1) -- Line: 124; upvalues: logEventHelper (val), u73 (val); types: a1: table
        logEventHelper(u73, "flyout_tooltip_dismiss", a1)
    end,
    onFlyoutContentItemClicked = function(a1) -- Line: 128; upvalues: logEventHelper (val), u86 (val), u47 (val); types: a1: table
        logEventHelper(u86, "flyout_item_click", a1)
        logEventHelper(u47, "flyout_close", a1)
    end,
    onFlyoutContentItemImpressed = function(a1) -- Line: 134; upvalues: logEventHelper (val), u99 (val); types: a1: table
        logEventHelper(u99, "flyout_item_impression", a1)
    end,
    onFlyoutSwitchAccountClicked = function(a1) -- Line: 138; upvalues: logEventHelper (val), u112 (val); types: a1: table
        logEventHelper(u112, "flyout_switch_account_click", a1)
    end,
    sendMoreLegacyAndFlyoutItemClickEvent = function(a1, a2, a3, a4)
        -- Line: 150
        -- upvalues: FlyoutContentSettings (val), logEventHelper (val), u86 (val), u47 (val), u33 (val)
        local v1 = {
            source = "click",
            integrationId = if not a2 then
                a2 or ""
            else
                if not FlyoutContentSettings.EventNameMappings[a2] then
                    a2 or ""
                else
                    FlyoutContentSettings.EventNameMappings[a2],
        }
        logEventHelper(u86, "flyout_item_click", v1)
        logEventHelper(u47, "flyout_close", v1)

        if not u33 then
            local v2
            a1:setRBXEventStream(
                "moreGridItem",
                "moreGridItemClick",
                {itemType = v2, localUserId = a3, url = a4}
            )
        end
    end,
    sendPageLoadEvent = function(a1, a2)
        -- Line: 158
        -- upvalues: LocalizationService (val), logEventHelper (val), u34 (val)
        -- types: a2: string?
        a1:setRBXEventStream(
            "AppRouter",
            "luaPageLoad",
            {page = "more", locale = LocalizationService.RobloxLocaleId, rootPageTitle = a2}
        )

        logEventHelper(
            u34,
            "flyout_open",
            {source = a2}
        )
    end,
}