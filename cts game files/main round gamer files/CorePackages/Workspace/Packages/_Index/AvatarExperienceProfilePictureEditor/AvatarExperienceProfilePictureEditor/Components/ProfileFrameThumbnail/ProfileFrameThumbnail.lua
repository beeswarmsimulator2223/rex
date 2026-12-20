-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.ProfileFrameThumbnail.ProfileFrameThumbnail
-- Decompile time: 1.50 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Icon = Foundation.Icon
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local mapWidgetContentToFrameItems = require(AvatarExperienceProfilePictureEditor.Utils.mapWidgetContentToFrameItems)

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), React (val), Skeleton (val), Radius (val), View (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), mapWidgetContentToFrameItems (val), Image (val)
    -- types: a1: table
    local v1 = useTokens()
    local previewSize = a1.previewSize or v1.Size.Size_800

    return React.createElement(
        View,
        {
            testId = "profile-frame-preview-thumbnail",
            tag = "align-x-center align-y-center radius-medium bg-surface-100",
            Size = UDim2.fromOffset(previewSize, previewSize),
        },
        {
            Content = if a1.isLoading then
                React.createElement(
                    Skeleton,
                    {
                        Size = UDim2.fromOffset(previewSize, previewSize),
                        radius = Radius.Medium,
                    }
                )
            else
                if a1.frameAssetId ~= nil then
                    React.createElement(
                        View,
                        {testId = "frame-preview-image", tag = "size-full-full padding-xsmall"},
                        {
                            Image = React.createElement(
                                Image,
                                {
                                    tag = "size-full-full",
                                    Image = mapWidgetContentToFrameItems.getProfileFramePickerImage(a1.frameAssetId),
                                }
                            ),
                        }
                    )
                else
                    React.createElement(
                        View,
                        {testId = "none-frame-icon", tag = "auto-xy"},
                        {
                            Icon = React.createElement(
                                Icon,
                                {name = IconName.CircleSlash, size = IconSize.Medium}
                            ),
                        }
                    ),
        }
    )
end