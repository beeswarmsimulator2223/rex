-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.OwnedActionBar
-- Decompile time: 1.52 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local useLocalization = Localization.Hooks.useLocalization
local FFlagAXShowMoreButtonOnOwnedItems = AvatarExperienceFlags.FFlagAXShowMoreButtonOnOwnedItems

return React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 19
        -- upvalues: Foundation (val), useLocalization (val), React (val), FFlagAXShowMoreButtonOnOwnedItems (val)
        -- types: a1: table
        local v1 = Foundation.Hooks.useTokens()
        local v2 = UDim2.fromScale(1, 0)
        local v3 = UDim2.fromScale(0, 1)
        local v4 = useLocalization({manageInCustomize = "Feature.Catalog.Action.Checkout.ManageInCustomize"})
        local createElement = React.createElement
        local View = Foundation.View
        local v5 = {
            ZIndex = 3,
            tag = {
                ["row items-center gap-medium anchor-bottom-left size-full-0 auto-y padding-x-xlarge padding-y-large bg-surface-0"] = FFlagAXShowMoreButtonOnOwnedItems,
                ["row items-center auto-y size-full-0 padding-y-large padding-x-xlarge bg-surface-0 anchor-bottom-left"] = not FFlagAXShowMoreButtonOnOwnedItems,
            },
            ref = a2,
        }
        v5.backgroundStyle = {
            Color3 = v1.Color.Surface.Surface_0.Color3,
            Transparency = v1.Color.Surface.Surface_0.Transparency,
        }
        v5.Size = v2
        v5.Position = v3
        local v6 = {
            ActionButton = React.createElement(
                Foundation.Button,
                {
                    text = v4.manageInCustomize,
                    onActivated = a1.onActivated,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    size = Foundation.Enums.ButtonSize.Medium,
                    fillBehavior = Foundation.Enums.FillBehavior.Fill,
                    LayoutOrder = if not FFlagAXShowMoreButtonOnOwnedItems then nil else 1,
                }
            ),
        }
        v6.MoreButton = if not FFlagAXShowMoreButtonOnOwnedItems or not a1.onMoreButtonActivated then
            nil
        else
            React.createElement(
                Foundation.Button,
                {
                    icon = "circle-three-dots-horizontal",
                    LayoutOrder = 2,
                    onActivated = a1.onMoreButtonActivated,
                    variant = Foundation.Enums.ButtonVariant.Standard,
                    size = Foundation.Enums.ButtonSize.Medium,
                }
            )

        return createElement(View, v5, v6)
    end))
)