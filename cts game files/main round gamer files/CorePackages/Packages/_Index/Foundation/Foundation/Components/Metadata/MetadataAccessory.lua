-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Metadata.MetadataAccessory
-- Decompile time: 2.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local AccessoryType = require(Foundation.Enums.AccessoryType)
local AvatarIcon = require(Foundation.Components.AvatarIcon)
local Icon = require(Foundation.Components.Icon)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
require(script.Parent.useMetadataVariants)

return function(a1)
    -- Line: 26
    -- upvalues: AccessoryType (val), React (val), View (val), AvatarIcon (val), Icon (val)
    -- types: a1: table
    local variant = a1.variant
    local config_2 = if type(a1.config) ~= "string" then
        a1.config
    else
        {iconName = a1.config}

    if config_2.type == AccessoryType.Avatar then
        return React.createElement(
            View,
            {tag = variant.avatarTag, LayoutOrder = a1.LayoutOrder},
            {
                Avatar = React.createElement(
                    AvatarIcon,
                    {
                        userId = config_2.userId,
                        size = variant.avatarSize,
                        testId = a1.testId,
                    }
                ),
            }
        )
    end

    return React.createElement(
        Icon,
        {
            name = config_2.iconName,
            variant = config_2.iconVariant,
            size = variant.iconSize,
            style = variant.style,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        }
    )
end