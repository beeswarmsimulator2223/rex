-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextColorButton
-- Decompile time: 1.97 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FFlagMomentsTextOverlayColorPickerIcon = require(MomentsCreation.Flags.FFlagMomentsTextOverlayColorPickerIcon)
local Image = Foundation.Image
local IconButton = Foundation.IconButton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 35
    -- upvalues: useTokens (val), FFlagMomentsTextOverlayColorPickerIcon (val), React (val), View (val)
    -- upvalues: IconButton (val), BuilderIcons (val), Foundation (val), Image (val)
    -- types: a1: table
    local v1 = useTokens()

    if not FFlagMomentsTextOverlayColorPickerIcon then
        return React.createElement(
            View,
            {tag = "auto-xy radius-circle", LayoutOrder = a1.LayoutOrder},
            {
                Icon = React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        icon = BuilderIcons.Icon.PaintBucket,
                        onActivated = a1.onToggle,
                        size = Foundation.Enums.InputSize.Medium,
                    }
                ),
                Highlight = if not a1.expanded then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            ZIndex = 2,
                            tag = "size-full radius-circle",
                            backgroundStyle = v1.Color.State.Hover,
                        }
                    ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "radius-circle",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromOffset(v1.Size.Size_1000, v1.Size.Size_1000),
            onActivated = a1.onToggle,
            cursor = {
                radius = UDim.new(0, v1.Radius.Circle),
                offset = v1.Size.Size_150,
                borderWidth = v1.Stroke.Thicker,
            },
        },
        {
            Highlight = if not a1.expanded then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 1,
                        tag = "size-full radius-circle",
                        backgroundStyle = v1.Color.State.Hover,
                    }
                ),
            Icon = React.createElement(
                Image,
                {
                    ZIndex = 2,
                    Image = "rbxasset://textures/ui/Moments/text-color-picker.png",
                    tag = "position-center-center anchor-center-center",
                    Size = UDim2.fromOffset(v1.Size.Size_600, v1.Size.Size_600),
                }
            ),
        }
    )
end