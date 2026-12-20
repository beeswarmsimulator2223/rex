-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.ScrollbarButton.ScrollbarButton
-- Decompile time: 1.42 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)

require(Graphing.Types)

local InputDetector = require(Graphing.Components.InputDetector)
local StyleUtil = require(Graphing.Util.StyleUtil)

function ScrollbarButton(a1)
    -- Line: 36
    -- upvalues: React (val), StyleUtil (val), InputDetector (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        AnchorPoint = a1.AnchorPoint,
        Position = a1.Position,
        Rotation = a1.Rotation,
        Size = a1.Size,
        Image = a1.Image,
    }
    local Color3 = a1.Color3 or StyleUtil.SCROLLBAR_BUTTON_COLOR3
    v1.BackgroundColor3 = Color3
    v1.ZIndex = a1.ZIndex

    return createElement(
        "ImageButton",
        v1,
        {
            MouseDetector = React.createElement(
                InputDetector,
                {
                    AnchorPoint = a1.AnchorPoint,
                    OnClick = function() -- Line: 48; upvalues: a1 (val)
                        if a1.OnClick then
                            a1.OnClick()
                        end
                    end,
                    OnDragMoved = function(a1_2) -- Line: 53; upvalues: a1 (val)
                        if a1.OnMoved then
                            a1.OnMoved(a1_2)
                        end
                    end,
                }
            ),
        }
    )
end

return ScrollbarButton