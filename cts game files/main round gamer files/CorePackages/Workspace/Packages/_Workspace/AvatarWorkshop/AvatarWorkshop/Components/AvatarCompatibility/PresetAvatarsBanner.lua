-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarCompatibility.PresetAvatarsBanner
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), React (val), Foundation (val), IconName (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-medium radius-medium bg-surface-200",
            testId = "avatar-workshop-preset-avatars-banner",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Icon = React.createElement(
                Foundation.Icon,
                {
                    tag = "content-emphasis",
                    LayoutOrder = 1,
                    name = IconName.CircleI,
                    size = IconSize.Small,
                }
            ),
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "fill size-0-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis",
                    LayoutOrder = 2,
                    Text = (useLocalization({message = "Feature.AvatarWorkshop.Message.UsesPresetAvatars"})).message,
                }
            ),
        }
    )
end