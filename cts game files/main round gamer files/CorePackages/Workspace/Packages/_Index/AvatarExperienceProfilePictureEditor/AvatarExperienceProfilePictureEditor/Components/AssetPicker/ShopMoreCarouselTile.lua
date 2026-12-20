-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.AssetPicker.ShopMoreCarouselTile
-- Decompile time: 1.81 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 22
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-left gap-small auto-y",
            Size = UDim2.fromOffset(a1.tileSize, 0),
            LayoutOrder = a1.layoutOrder,
            onActivated = React.useCallback(
                function() -- Line: 23; upvalues: a1 (val)
                    a1.onActivated()
                end,
                {a1.onActivated}
            ),
        },
        {
            Thumbnail = React.createElement(
                View,
                {
                    tag = "align-x-center align-y-center radius-medium bg-surface-100",
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(a1.tileSize, a1.tileSize),
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {name = IconName.ShoppingCart, size = IconSize.XXLarge}
                    ),
                }
            ),
            Label = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-emphasis",
                    LayoutOrder = 2,
                    Text = a1.label,
                }
            ),
        }
    )
end