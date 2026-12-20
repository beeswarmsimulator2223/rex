-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendUnifiedEventLog
-- Decompile time: 7.72 ms

local SessionService = game:GetService("SessionService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Cryo = require(Parent.Cryo)
local isRunningInStudio = require(Parent.AppCommonLib).isRunningInStudio
local DebugPanel = require(Parent.DebugPanel)
local DeviceTier = (require(Parent.Devices)).DeviceTier
local AnalyticsService = require(script.Parent.AnalyticsService)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventPageStore = require(script.Parent.Store.UnifiedEventPageStore)
local UnifiedEventCounterAggregator = require(script.Parent.Lib.UnifiedEventCounterAggregator)
local JourneySession = require(script.Parent.Lib.JourneySession)
local AXUnifiedEventFilter = require(script.Parent.AXUnifiedEventFilter)

require(script.Parent.Generated.UnifiedEventTypes)

local checkUnifiedEventFields = require(script.Parent.checkUnifiedEventFields)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlags.FFlagAXSendUnifiedEventLogWithInstance
local FFlagAXDebugPanelImpressed = AvatarExperienceFlags.FFlagAXDebugPanelImpressed
local FFlagAXUnifiedEventPageContext = AvatarExperienceFlags.FFlagAXUnifiedEventPageContext
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession = AvatarExperienceFlags.FFlagAXUnifiedEventJourneySession
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local u88 = game:DefineFastFlag("AXSendUnifiedEventsInStudio", false)
local u90 = DeviceTier.GetDeviceMemoryTier()

return function(a1, a2, a3)
    -- Line: 42
    -- upvalues: FFlagAXUnifiedEventPageContext (val), SessionService (val), UnifiedEventPageStore (val), Cryo (val)
    -- upvalues: u90 (val), FFlagAXUnifiedEventJourneySession (val), JourneySession (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), UnifiedLoggingSurface (val), FFlagAXDebugPanelImpressed (val)
    -- upvalues: DebugPanel (val), FFlagAXSendUnifiedEventLogWithInstance (val), UnifiedEventLogConstants (val)
    -- upvalues: isRunningInStudio (val), u88 (val), FFlagAXUnifiedEventCounters (val), AXUnifiedEventFilter (val)
    -- upvalues: checkUnifiedEventFields (val), UnifiedEventCounterAggregator (val), AnalyticsService (val)
    -- types: a2: userdata?, a3: table?
    if FFlagAXUnifiedEventPageContext then
        local SessionTag = SessionService:GetSessionTag("level2a")
        local v1 = UnifiedEventPageStore.getPageFields()
        local join = Cryo.Dictionary.join
        local v2 = {
            navigationPage = v1.navigationPage,
            navigationOpaquePage = v1.navigationOpaquePage,
        }
        v2.sessionTag = if SessionTag == nil then
            UnifiedEventPageStore.UNKNOWN
        else
            if SessionTag == "" then UnifiedEventPageStore.UNKNOWN else SessionTag
        a1 = join(v2, a1)
    end

    local v3 = Cryo.Dictionary.join(
        {deviceTier = u90 or "Unknown"},
        a1
    )

    if FFlagAXUnifiedEventJourneySession then
        v3 = Cryo.Dictionary.join(
            v3,
            {journeySessionId = JourneySession.get()}
        )
    end

    if FFlagAXUnifiedEventStrictPayloads and v3.surface == nil then
        v3 = Cryo.Dictionary.join(
            v3,
            {surface = UnifiedLoggingSurface.UNDEFINED_SURFACE}
        )
    end

    if FFlagAXDebugPanelImpressed then
        DebugPanel.AnalyticsFeed.notify({
            feedId = "ax.marketplaceLogging",
            fields = v3,
            instance = if not FFlagAXSendUnifiedEventLogWithInstance then nil else a2,
            eventName = UnifiedEventLogConstants.EVENT_NAME,
            ctx = UnifiedEventLogConstants.EVENT_NAME,
        })
    end

    if isRunningInStudio() and not u88 then
        return
    end

    if FFlagAXUnifiedEventCounters then
        UnifiedEventCounterAggregator.record(
            v3,
            if a3 == nil or a3.filterPassed == nil then
                AXUnifiedEventFilter.filter(
                    v3,
                    {skipReporting = true}
                )
            else
                a3.filterPassed,
            if not FFlagAXUnifiedEventStrictPayloads then nil else if a3 == nil then checkUnifiedEventFields(v3) else if a3.skipConformanceCheck then nil else checkUnifiedEventFields(v3)
        )
    end

    AnalyticsService.EventStream:sendTelemetryEvent(UnifiedEventLogConstants.EVENT_NAME, UnifiedEventLogConstants.EVENT_NAME, v3)
end