-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutQuickSigninButton
-- Decompile time: 3.02 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local InputSize = Foundation.Enums.InputSize
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local SharedFlags = require(Parent.SharedFlags)
local FFlagCTAChangeMorePageFlyoutButtonText = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonText
local FFlagFlyoutMediumBottomActionButtons = SharedFlags.FFlagFlyoutMediumBottomActionButtons

return function(a1)
    -- Line: 31
    -- upvalues: useDispatch (val), useRoactService (val), AppEventIngestService (val), React (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: FlyoutContentSettings (val), FlyoutAnalytics (val), useLocalization (val)
    -- upvalues: FFlagCTAChangeMorePageFlyoutButtonText (val), Button (val), ButtonVariant (val)
    -- upvalues: FFlagFlyoutMediumBottomActionButtons (val), InputSize (val), ButtonSize (val)
    local u2 = useDispatch()
    local u5 = useRoactService(AppEventIngestService)
    local useCallback = React.useCallback
    local v1 = {u5, a1.closeDrawer}
    local v2 = useCallback(
        function()
            -- Line: 35
            -- upvalues: a1 (val), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u2 (val), NavigateDown (upval), FlyoutContentSettings (upval), FlyoutAnalytics (upval)
            -- upvalues: u5 (val)
            a1.closeDrawer()

            local v1 = {name = AppPage.CrossDeviceLogin}

            if not FFlagSignalsNavP3Dispatch then
                u2(NavigateDown(v1))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            end

            local QuickSignin = FlyoutContentSettings.ItemType.QuickSignin
            FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent(u5, QuickSignin)
        end,
        v1
    )
    local v3 = useLocalization({
        title = if not FFlagCTAChangeMorePageFlyoutButtonText then
            "Authentication.CrossDevice.Heading.QuickLogin"
        else
            "Authentication.Login.Action.QuickSignIn",
    })
    local createElement = React.createElement
    local v4 = {
        testId = "--core-ui-flyout-button-quick-signin",
        isDisabled = false,
        text = v3.title,
        variant = ButtonVariant.Standard,
        LayoutOrder = a1.layoutOrder,
        onActivated = v2,
    }
    local Medium = if not FFlagFlyoutMediumBottomActionButtons then
        ButtonSize.Large
    else
        InputSize.Medium
    v4.size = Medium
    v4.width = UDim.new(1, 0)

    return createElement(Button, v4)
end