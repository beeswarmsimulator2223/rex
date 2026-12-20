-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.TopBarChip
-- Decompile time: 4.16 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), View (val), Image (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = math.floor(v1.Stroke.Thicker)
    local v3 = a1.isEmphasis == true

    return React.createElement(
        View,
        {
            tag = {
                ["row align-x-center align-y-center shrink size-0-1000 auto-x radius-circle clip bg-system-emphasis"] = v3,
                ["row align-x-center align-y-center shrink size-0-1000 auto-x radius-circle clip bg-over-media-300"] = not v3,
            },
            onActivated = a1.onActivated,
            onStateChanged = a1.onStateChanged,
            isDisabled = a1.isDisabled,
            GroupTransparency = if not a1.isDisabled then 0 else 0.5,
            selection = {Selectable = a1.isDisabled ~= true},
            LayoutOrder = a1.LayoutOrder,
            ref = a1.chipRef,
            testId = a1.testId,
            sizeConstraint = if a1.maxWidth == nil then nil else {MaxSize = Vector2.new(a1.maxWidth, (1 / 0))},
            cursor = {
                radius = UDim.new(0, v1.Radius.Circle),
                offset = v2 * 2,
                borderWidth = v2,
            },
        },
        {
            Leading = React.createElement(
                View,
                {
                    tag = "auto-xy",
                    LayoutOrder = 1,
                    padding = {left = UDim.new(0, v1.Size.Size_250)},
                },
                {
                    ImagePlate = React.createElement(
                        View,
                        {tag = "size-600 radius-circle clip bg-shift-200"},
                        {
                            Image = React.createElement(
                                Image,
                                {
                                    tag = "size-full",
                                    Image = a1.image,
                                    testId = if a1.testId == nil then nil else ("%*--image"):format(a1.testId),
                                }
                            ),
                        }
                    ),
                }
            ),
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    Text = a1.text,
                    tag = {
                        ["shrink size-0-full auto-x text-label-large text-no-wrap text-align-x-center text-align-y-center text-truncate-end content-action-emphasis"] = v3,
                        ["shrink size-0-full auto-x text-label-large text-no-wrap text-align-x-center text-align-y-center text-truncate-end content-action-standard"] = not v3,
                    },
                    padding = {
                        left = UDim.new(0, v1.Padding.Small),
                        right = UDim.new(0, v1.Padding.Large),
                    },
                }
            ),
        }
    )
end