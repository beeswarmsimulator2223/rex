-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.ItemExpirationDisplay
-- Decompile time: 4.41 ms

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Text = Foundation.Text
local Enums = Foundation.Enums
local LocalizationService = game:GetService("LocalizationService")

local function formatExpirationDateTime(a1) -- Line: 23; upvalues: LocalizationService (val); types: a1: string
    local v1 = DateTime.fromIsoDate(a1)

    if not v1 then
        return a1
    end

    return v1:FormatLocalTime("MMM DD, LT", LocalizationService.RobloxLocaleId)
end

return function(a1)
    -- Line: 34
    -- upvalues: useTokens (val), useLocalization (val), React (val), View (val), Foundation (val), Enums (val)
    -- upvalues: Text (val), LocalizationService (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({itemExpires = "Feature.Durables.Label.ItemExpires"})
    local createElement = React.createElement
    local v3 = {
        tag = "row align-y-center padding-large radius-medium flex-between size-full-0",
        backgroundStyle = v1.Color.Surface.Surface_100,
        LayoutOrder = a1.LayoutOrder,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v4 = {
        LeftContent = React.createElement(
            View,
            {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 1},
            {
                Icon = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = Enums.IconName.Clock,
                        variant = Enums.IconVariant.Regular,
                        size = Enums.IconSize.Small,
                    }
                ),
                Label = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-label-medium content-emphasis",
                        LayoutOrder = 2,
                        Text = v2.itemExpires,
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v5 = {}
    local createElement_6 = React.createElement
    local v6 = {tag = "auto-xy text-body-medium content-emphasis"}
    local expirationTime = a1.expirationTime
    local v7 = DateTime.fromIsoDate(expirationTime)
    v6.Text = if v7 then
        v7:FormatLocalTime("MMM DD, LT", LocalizationService.RobloxLocaleId)
    else
        expirationTime
    v5.ExpirationText = createElement_6(Text, v6)
    v4.RightContent = createElement_5(
        View,
        {tag = "auto-xy", LayoutOrder = 2},
        v5
    )

    return createElement(View, v3, v4)
end