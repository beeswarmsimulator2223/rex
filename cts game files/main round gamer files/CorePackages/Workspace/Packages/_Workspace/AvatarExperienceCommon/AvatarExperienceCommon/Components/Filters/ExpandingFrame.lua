-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Filters.ExpandingFrame
-- Decompile time: 2.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local AnimatedFrame = require(Parent.UIBlox).Utility.SpringAnimatedItem.AnimatedFrame
local Dash = require(Parent.Dash)
local u18 = {dampingRatio = 1, frequency = 3.5}

local function ExpandingFrame(a1)
    -- Line: 38
    -- upvalues: React (val), AnimatedFrame (val), u18 (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.LayoutOrder,
        ClipsDescendants = true,
        ref = a1.frameRef,
        NextSelectionUp = a1.NextSelectionUp,
        NextSelectionDown = a1.NextSelectionDown,
        NextSelectionLeft = a1.NextSelectionLeft,
        NextSelectionRight = a1.NextSelectionRight,
    }
    v2[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v1.regularProps = v2
    v1.animatedValues = {
        yOffset = if not a1.isExpanded then 0 else a1.Size.Y.Offset,
        yScale = if not a1.isExpanded then 0 else a1.Size.Y.Scale,
    }

    function v1.mapValuesToProps(a1_2) -- Line: 58; upvalues: a1 (val)
        return {
            Size = UDim2.new(a1.Size.X.Scale, a1.Size.X.Offset, a1_2.yScale, a1_2.yOffset),
        }
    end

    v1.springOptions = u18

    return createElement(AnimatedFrame, v1, a1.children)
end

return React.forwardRef(function(a1, a2) -- Line: 68; upvalues: React (val), ExpandingFrame (val), Dash (val)
    return React.createElement(
        ExpandingFrame,
        Dash.join(
            a1,
            {frameRef = a2}
        )
    )
end)