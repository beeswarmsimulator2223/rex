-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.MusicPlayingIcon
-- Decompile time: 2.50 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local AnimatedBar = require(Songbird.Components.AnimatedBar)
local u17 = {numAnimatedBars = 5, isMoving = true}
local u18 = {0.4, 0.3, 0.75, 0.55}

return function(a1)
    -- Line: 27
    -- upvalues: Cryo (val), u17 (val), React (val), AnimatedBar (val), u18 (val)
    -- types: a1: table
    local v1
    local v2 = Cryo.Dictionary.join(u17, a1)
    local v3 = 8 / v2.numAnimatedBars
    local v4 = {}
    local numAnimatedBars = v2.numAnimatedBars

    for i = 1, numAnimatedBars do
        v1 = ("Bar%*"):format(i)
        v4[v1] = (React.createElement(
            AnimatedBar,
            {
                layoutOrder = i,
                width = UDim.new(1 / (v2.numAnimatedBars * 1.3), -v3),
                heightRange = v2.heightRange,
                isMoving = v2.isMoving,
                staticHeight = u18[i],
            }
        ))
    end

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = v2.zIndex},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, v3),
                }
            ),
        },
        v4
    )
end