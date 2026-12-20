-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutSwitchAccountButton
-- Decompile time: 2.37 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local InputSize = Foundation.Enums.InputSize
local FlyoutAccountSwitcherIXP = require(Parent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local SharedFlags = require(Parent.SharedFlags)
local FFlagCTAChangeMorePageFlyoutButtonText = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonText
local FFlagFlyoutMediumBottomActionButtons = SharedFlags.FFlagFlyoutMediumBottomActionButtons

return function(a1)
    -- Line: 23
    -- upvalues: React (val), FlyoutAccountSwitcherIXP (val), useLocalization (val)
    -- upvalues: FFlagCTAChangeMorePageFlyoutButtonText (val), Button (val), ButtonVariant (val)
    -- upvalues: FFlagFlyoutMediumBottomActionButtons (val), InputSize (val), ButtonSize (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {
        a1.onSwitchAccountActivated,
        if FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then nil else a1.closeDrawer,
    }
    local v2 = useCallback(
        function() -- Line: 25; upvalues: FlyoutAccountSwitcherIXP (upval), a1 (val)
            if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
                a1.closeDrawer()
            end

            if a1.onSwitchAccountActivated then
                a1.onSwitchAccountActivated()
            end
        end,
        v1
    )
    local v3 = useLocalization({
        title = if not FFlagCTAChangeMorePageFlyoutButtonText then
            "Authentication.AccountSwitch.Action.SwitchAccount"
        else
            "Authentication.AccountSwitch.Header.SwitchAccountSentenceCase",
    })
    local createElement = React.createElement
    local v4 = {
        testId = "--core-ui-flyout-button-switch-account",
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