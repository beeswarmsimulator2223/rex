-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.CloseableHeader
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

return (React.forwardRef(function(a1, a2)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Foundation.View,
        {
            tag = "size-full row flex-between",
            Size = a1.Size,
            ZIndex = a1.ZIndex,
            LayoutOrder = a1.LayoutOrder,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            backgroundStyle = v1.Color.Surface.Surface_0,
            ref = a2,
            padding = if not a1.padding then
                nil
            else
                {
                    left = UDim.new(0, a1.padding.left or 0),
                    right = UDim.new(0, a1.padding.right or 0),
                    top = UDim.new(0, a1.padding.top or 0),
                    bottom = UDim.new(0, a1.padding.bottom or 0),
                },
        },
        {
            Title = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-align-x-left text-heading-small",
                    LayoutOrder = 1,
                    Text = a1.text or "",
                }
            ),
            CloseButton = React.createElement(
                Foundation.View,
                {
                    tag = "auto-xy",
                    LayoutOrder = 2,
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                    onActivated = a1.onClose,
                },
                {
                    ButtonImage = React.createElement(
                        Foundation.Image,
                        {
                            Image = "icons/navigation/close",
                            tag = "size-600-600",
                            imageStyle = v1.Color.Content.Emphasis,
                        }
                    ),
                }
            ),
        }
    )
end))