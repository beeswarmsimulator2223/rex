-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlusEarlyAccessUpsellBanner
-- Decompile time: 2.47 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local RoactServiceTags = require(Parent.RoactServiceTags)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local usePlayButtonState = require(GamePlayButton.usePlayButtonState)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), useRoactService (val), RoactServiceTags (val), usePlayButtonState (val)
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization({
        subscribe = "Feature.RobloxSubscription.Action.Subscribe",
        joinEarly = "Feature.RobloxSubscription.Description.JoinEarly",
    })
    local earlyAccess = usePlayButtonState(useRoactService(RoactServiceTags.RoactNetworking), a1.universeId).earlyAccess

    if earlyAccess ~= nil and earlyAccess.showPlusUpsell then
        return React.createElement(
            View,
            {
                tag = "row align-y-center gap-small size-full-1100 padding-medium stroke-default radius-medium clip",
                testId = "--early-access-plus-upsell",
                LayoutOrder = a1.LayoutOrder,
                onActivated = earlyAccess.openUpsell,
            },
            {
                PlusIcon = React.createElement(
                    Icon,
                    {LayoutOrder = 1, name = IconName.RobloxPlus, size = IconSize.Medium}
                ),
                Label = React.createElement(
                    Text,
                    {
                        tag = "fill auto-y text-body-medium text-align-x-left text-truncate-end content-emphasis",
                        LayoutOrder = 2,
                        Text = v1.joinEarly,
                    }
                ),
                Subscribe = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium content-emphasis",
                        RichText = true,
                        LayoutOrder = 3,
                        testId = "--early-access-subscribe",
                        Text = ("<u>%*</u>"):format(v1.subscribe),
                    }
                ),
            }
        )
    end

    return nil
end)