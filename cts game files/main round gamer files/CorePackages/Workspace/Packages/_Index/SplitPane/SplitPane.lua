-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane
-- Decompile time: 1.88 ms

local AppSplitView = require(script.Parent.AppSplitView)
local FFlagSplitPaneEnableStackVisibilityRules = require(script.Parent.SharedFlags).FFlagSplitPaneEnableStackVisibilityRules

return {
    SplitPaneStore = require(script.Stores.SplitPaneStore),
    SplitPaneTelemetry = require(script.Telemetry.SplitPaneTelemetry),
    useSplitLayoutStatus = require(script.Hooks.useSplitLayoutStatus),
    useSplitPaneRender = require(script.Hooks.useSplitPaneRender),
    SplitPaneContext = require(script.Context.SplitPaneContext),
    PaneHostContext = require(script.Context.PaneHostContext),
    SplitPaneNavigationLayout = require(script.Components.SplitPaneNavigationLayout),
    isSupportPaneScreen = require(script.Utils.isSupportPaneScreen),
    isSupportPaneTopRoute = require(script.Utils.isSupportPaneTopRoute),
    expandSupportPaneIfCollapsed = require(script.Utils.supportPaneInputRules).expandSupportPaneIfCollapsed,
    routeIdentityMatches = require(script.Utils.routeIdentityMatches),
    SplitPaneVariant = require(script.Utils.SplitPaneVariant),
    getOnScreenContextValue = require(script.Utils.getOnScreenContextValue),
    getTopOpaqueScreenIndex = if not FFlagSplitPaneEnableStackVisibilityRules then
        nil
    else
        require(script.Utils.getTopOpaqueScreenIndex),
    getVisibleScreenIndices = if not FFlagSplitPaneEnableStackVisibilityRules then
        nil
    else
        require(script.Utils.getVisibleScreenIndices),
    stackScreenRules = if not FFlagSplitPaneEnableStackVisibilityRules then
        nil
    else
        require(script.Utils.stackScreenRules),
    OnScreenCardProvider = require(script.Components.OnScreenCardProvider),
    OnScreenStore = require(script.Stores.OnScreenStore),
    createNavigationHandle = require(script.Utils.createNavigationHandle),
    routeIdentity = require(script.Utils.routeIdentity),
    NavigateDownWithHandle = require(script.Thunks.NavigateDownWithHandle),
    SplitPaneSlot = AppSplitView.Enums.SplitPaneSlot,
    SplitL3SessionHelper = require(script.Utils.SplitL3SessionHelper),
    SplitL3SessionManager = require(script.Components.SplitL3SessionManager),
    SupportPaneMode = AppSplitView.Enums.SupportPaneMode,
    ["jest.config"] = script["jest.config"],
    getSplitPaneEducationalTourStore = require(script.Stores.getSplitPaneEducationalTourStore),
    SplitPaneEducationalTourCollapsedControl = require(script.Components.SplitPaneEducationalTourCollapsedControl),
    isSplitPaneTourSupported = require(script.Utils.isSplitPaneTourSupported),
}