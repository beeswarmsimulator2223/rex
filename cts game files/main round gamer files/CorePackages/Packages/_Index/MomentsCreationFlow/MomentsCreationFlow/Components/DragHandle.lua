-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.DragHandle
-- Decompile time: 3.66 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 21; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        tag = "bg-system-contrast radius-medium size-300-1000",
        AnchorPoint = a1.anchorPoint,
        Position = a1.position,
    }
    local v3 = {
        OutlineStroke = React.createElement(
            "UIStroke",
            {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = v1.Color.System.Contrast.Color3,
                Transparency = v1.Color.System.Contrast.Transparency,
                Thickness = v1.Stroke.Thicker,
            }
        ),
        Line = React.createElement(
            View,
            {
                tag = "anchor-center-center bg-surface-300 size-100-400 position-center-center radius-circle",
                ZIndex = 2,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v4 = {tag = "anchor-center-center bg-system-contrast size-100-1000"}
    local v5 = if not a1.isFlipped then
        UDim2.new(1, -v1.Size.Size_50, 0.5, 0)
    else
        UDim2.new(0, v1.Size.Size_50, 0.5, 0)
    v4.Position = v5
    v3.Box = createElement_3(
        View,
        v4,
        {
            OutlineStroke = React.createElement(
                "UIStroke",
                {
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = v1.Color.System.Contrast.Color3,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Transparency = v1.Color.System.Contrast.Transparency,
                    Thickness = v1.Stroke.Thicker,
                }
            ),
        }
    )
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