-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.DragHandle
-- Decompile time: 1.46 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 27; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        tag = "size-300-1000 radius-medium bg-system-contrast",
        AnchorPoint = a1.anchorPoint,
        Position = a1.position,
        stroke = {
            Color = v1.Color.System.Contrast.Color3,
            Transparency = v1.Color.System.Contrast.Transparency,
            Thickness = v1.Stroke.Thicker,
        },
    }
    local v3 = {
        Line = React.createElement(
            View,
            {
                tag = "position-center-center anchor-center-center size-100-400 radius-circle bg-surface-300",
                ZIndex = 2,
            }
        ),
    }
    local createElement_2 = React.createElement
    local v4 = {tag = "anchor-center-center size-100-1000 bg-system-contrast"}
    local v5 = if not a1.isFlipped then
        UDim2.new(1, -v1.Size.Size_50, 0.5, 0)
    else
        UDim2.new(0, v1.Size.Size_50, 0.5, 0)
    v4.Position = v5
    v4.stroke = {
        Color = v1.Color.System.Contrast.Color3,
        Transparency = v1.Color.System.Contrast.Transparency,
        Thickness = v1.Stroke.Thicker,
    }
    v3.Box = createElement_2(View, v4)
    v3.DragDetector = React.createElement(
        "UIDragDetector",
        {
            DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
            ref = a1.dragDetectorRef,
            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
        }
    )

    return createElement(View, v2, v3)
end