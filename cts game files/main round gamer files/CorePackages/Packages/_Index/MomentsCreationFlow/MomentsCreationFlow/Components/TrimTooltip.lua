-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.TrimTooltip
-- Decompile time: 2.44 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local getFormatTime = MomentsCommon.Utils.getFormatTime
local DragHandle = require(MomentsCreationFlow.Enums.DragHandle)

return function(a1)
    -- Line: 27
    -- upvalues: useTokens (val), DragHandle (val), React (val), View (val), Text (val), getFormatTime (val)
    -- types: a1: table
    local u2 = useTokens()

    if a1.activeHandle ~= DragHandle.LeftHandle
        and a1.activeHandle ~= DragHandle.RightHandle then
        return nil
    end

    if not a1.timeLength then
        return nil
    end

    local leftHandlePosition = if a1.activeHandle ~= DragHandle.LeftHandle then
        if a1.activeHandle ~= DragHandle.RightHandle then nil else a1.rightHandlePosition
    else
        a1.leftHandlePosition

    return React.createElement(
        View,
        {
            tag = "align-x-center align-y-bottom anchor-bottom-center col gap-xsmall",
            Position = leftHandlePosition:map(function(a1) -- Line: 44; upvalues: u2 (val)
                return UDim2.new(a1, 0, 0, -u2.Padding.Small)
            end),
        },
        {
            TextContainer = React.createElement(
                View,
                {
                    tag = "anchor-center-center bg-system-contrast size-1600-800 radius-small",
                    LayoutOrder = 1,
                },
                {
                    TimeText = React.createElement(
                        Text,
                        {
                            tag = "anchor-center-center auto-xy content-inverse-default position-center-center text-caption-medium",
                            Text = leftHandlePosition:map(function(a1_2)
                                -- Line: 54
                                -- upvalues: getFormatTime (upval), a1 (val)
                                return getFormatTime(a1_2 * a1.timeLength)
                            end),
                        }
                    ),
                }
            ),
            VerticalBar = React.createElement(
                View,
                {tag = "anchor-center-center bg-system-contrast size-50-300", LayoutOrder = 2}
            ),
        }
    )
end