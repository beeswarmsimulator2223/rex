-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutSidePanelLogging
-- Decompile time: 2.43 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local useFlyoutTradesEntryExposureLogging = require(FlyoutSidePanel.Hooks.useFlyoutTradesEntryExposureLogging)
local useFlyoutProfileEntryExposureLogging = require(FlyoutSidePanel.Hooks.useFlyoutProfileEntryExposureLogging)
local useCTAChangeMorePageFlyoutButtonTextExposureLogging = require(FlyoutSidePanel.Hooks.useCTAChangeMorePageFlyoutButtonTextExposureLogging)
local useFlyoutTradesEntryImpressionLogging = require(FlyoutSidePanel.Hooks.useFlyoutTradesEntryImpressionLogging)
local useFlyoutSidePanelExposureLogging = require(FlyoutSidePanel.Hooks.useFlyoutSidePanelExposureLogging)
local FFlagFlyoutTradesEntryExposureLogging = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryExposureLogging)
local FFlagFlyoutProfileEntryExposureLogging = require(FlyoutSidePanel.Flags.FFlagFlyoutProfileEntryExposureLogging)
local FFlagFlyoutTradesEntryImpressionLogging = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryImpressionLogging)
local FFlagFlyoutSidePanelIxpEnabled = require(FlyoutSidePanel.Flags.FFlagFlyoutSidePanelIxpEnabled)
local FFlagEnableFlyoutSessionTracking = require(FlyoutSidePanel.Flags.FFlagEnableFlyoutSessionTracking)
local useFlyoutSessionTracking = if not FFlagEnableFlyoutSessionTracking then
    nil
else
    require(FlyoutSidePanel.Hooks.useFlyoutSessionTracking)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableMeTabProfile = SharedFlags.FFlagEnableMeTabProfile
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled
local FFlagRenameMessagesToInboxIxpEnabled = SharedFlags.FFlagRenameMessagesToInboxIxpEnabled
local useRenameMessagesToInboxExposureLogging = if not FFlagRenameMessagesToInboxIxpEnabled then
    nil
else
    require(FlyoutSidePanel.Hooks.useRenameMessagesToInboxExposureLogging)

return function(a1)
    -- Line: 29
    -- upvalues: FFlagEnableFlyoutSessionTracking (val), useFlyoutSessionTracking (val)
    -- upvalues: FFlagFlyoutTradesEntryExposureLogging (val), useFlyoutTradesEntryExposureLogging (val)
    -- upvalues: FFlagFlyoutProfileEntryExposureLogging (val), FFlagEnableMeTabProfile (val)
    -- upvalues: useFlyoutProfileEntryExposureLogging (val), FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled (val)
    -- upvalues: useCTAChangeMorePageFlyoutButtonTextExposureLogging (val), FFlagRenameMessagesToInboxIxpEnabled (val)
    -- upvalues: useRenameMessagesToInboxExposureLogging (val), FFlagFlyoutTradesEntryImpressionLogging (val)
    -- upvalues: useFlyoutTradesEntryImpressionLogging (val), FFlagFlyoutSidePanelIxpEnabled (val)
    -- upvalues: useFlyoutSidePanelExposureLogging (val)
    -- types: a1: table
    if FFlagEnableFlyoutSessionTracking then
        useFlyoutSessionTracking()
    end

    if FFlagFlyoutTradesEntryExposureLogging then
        useFlyoutTradesEntryExposureLogging()
    end

    if FFlagFlyoutProfileEntryExposureLogging and FFlagEnableMeTabProfile then
        useFlyoutProfileEntryExposureLogging()
    end

    if FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then
        useCTAChangeMorePageFlyoutButtonTextExposureLogging()
    end

    if FFlagRenameMessagesToInboxIxpEnabled then
        useRenameMessagesToInboxExposureLogging(a1)
    end

    if FFlagFlyoutTradesEntryImpressionLogging then
        useFlyoutTradesEntryImpressionLogging(a1)
    end

    if FFlagFlyoutSidePanelIxpEnabled then
        useFlyoutSidePanelExposureLogging()
    end
end