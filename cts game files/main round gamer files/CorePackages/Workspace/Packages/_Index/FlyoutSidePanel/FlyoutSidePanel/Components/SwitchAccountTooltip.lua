-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.SwitchAccountTooltip
-- Decompile time: 1.04 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useAccountSwitcherTooltip = require(FlyoutSidePanel.Hooks.useAccountSwitcherTooltip)
local EducationalTooltip = Foundation.EducationalTooltip
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), useAccountSwitcherTooltip (val), React (val), EducationalTooltip (val)
    -- upvalues: PopoverAlign (val), PopoverSide (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.FlyoutSidePanel.Title.AccountSwitcherMoved",
        text = "Feature.FlyoutSidePanel.Description.SwitchAccountsHere",
    })
    local v2, v3, v4 = useAccountSwitcherTooltip(a1.anchorRef, a1.isEligible, a1.appStorage, a1.dismissRef)

    return React.createElement(
        EducationalTooltip,
        {
            testId = "--core-ui-flyout-account-switcher-tooltip",
            title = v1.title,
            text = v1.text,
            isOpen = v2,
            anchorRef = a1.anchorRef,
            align = PopoverAlign.Center,
            side = PopoverSide.Bottom,
            onClose = v3,
            onPressedOutside = v4,
        }
    )
end