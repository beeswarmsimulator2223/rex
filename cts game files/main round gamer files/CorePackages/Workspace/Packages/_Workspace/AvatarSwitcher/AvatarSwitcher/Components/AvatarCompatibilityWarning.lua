-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.AvatarCompatibilityWarning
-- Decompile time: 3.46 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagAvatarSwitcherExpiredItemsWarning = (require(Parent.AvatarExperienceFlags)).FFlagAvatarSwitcherExpiredItemsWarning

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), useLocalization (val), FFlagAvatarSwitcherExpiredItemsWarning (val), React (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        partiallyUnsupported = if not FFlagAvatarSwitcherExpiredItemsWarning then
            "Feature.AvatarSwitcher.Message.PartiallyUnsupported"
        else
            nil,
        message = if not FFlagAvatarSwitcherExpiredItemsWarning then nil else a1.message,
    })
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v4 = {
        InfoIcon = React.createElement(
            Foundation.Image,
            {
                Image = "icons/actions/info",
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v1.Size.Size_500, v1.Size.Size_500),
            }
        ),
    }
    local createElement_3 = React.createElement
    local Text = Foundation.Text
    local v5 = {
        tag = "auto-y position-top-right anchor-top-right text-caption-small text-wrap text-align-x-left padding-top-xsmall",
        LayoutOrder = 2,
        Size = UDim2.new(1, -v1.Size.Size_500 - v1.Gap.Small, 0, 0),
    }
    local message_2 = if not FFlagAvatarSwitcherExpiredItemsWarning then
        v2.partiallyUnsupported
    else
        v2.message
    v5.Text = message_2
    v4.CompatibilityWarning = createElement_3(Text, v5)

    return createElement(View, v3, v4)
end