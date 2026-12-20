-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.EarlyAccess.EarlyAccessPlusTooltip
-- Decompile time: 1.00 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local EducationalTooltip = Foundation.EducationalTooltip
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useLocalization (val), RobloxSubscriptionPurchaseApp (val), SignalsReact (val), React (val)
    -- upvalues: EducationalTooltip (val), PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Title",
        body = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Body",
    })

    if not SignalsReact.useSignalState((RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals.get()).getHasRobloxSubscription) then
        return nil
    end

    return React.createElement(
        EducationalTooltip,
        {
            isOpen = a1.isOpen,
            onClose = a1.onRequestClose,
            onPressedOutside = a1.onRequestClose,
            anchorRef = a1.anchorRef,
            title = v1.title,
            text = v1.body,
            side = PopoverSide.Top,
            align = PopoverAlign.Center,
        }
    )
end)