-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemSlots.AssetSlot
-- Decompile time: 3.72 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val), React (val)
    -- upvalues: Foundation (val), IconSize (val), IconVariant (val), IconName (val)
    -- types: a1: table
    local v1 = useTokens()

    if a1.assetId then
        return React.createElement(
            Foundation.Image,
            {
                tag = "size-full-full radius-medium",
                Image = getRbxThumb(ThumbnailType.Asset, a1.assetId, ThumbnailSize.Large),
            }
        )
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            PlaceholderIcon = React.createElement(
                Foundation.Icon,
                {
                    ZIndex = 1,
                    name = a1.placeholderIcon,
                    size = IconSize.Large,
                    variant = IconVariant.Filled,
                    style = v1.Color.Shift.Shift_400,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                }
            ),
            PlusIconContainer = React.createElement(
                Foundation.View,
                {
                    tag = "size-500-500 radius-circle bg-surface-300",
                    ZIndex = 2,
                    Position = UDim2.fromScale(0.5, 0.5),
                },
                {
                    PlusIcon = React.createElement(
                        Foundation.Icon,
                        {
                            name = IconName.PlusSmall,
                            size = IconSize.Small,
                            variant = IconVariant.Filled,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                        }
                    ),
                }
            ),
        }
    )
end