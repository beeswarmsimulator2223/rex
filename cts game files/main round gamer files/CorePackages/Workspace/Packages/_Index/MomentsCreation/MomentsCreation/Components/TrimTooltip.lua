-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TrimTooltip
-- Decompile time: 1.47 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local getFormatTime = require(MomentsCreation.Utils.getFormatTime)
local DragHandle = require(MomentsCreation.Enums.DragHandle)

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), DragHandle (val), React (val), View (val), Text (val), getFormatTime (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = true

    if a1.activeHandle ~= DragHandle.LeftHandle then
        v1 = a1.activeHandle == DragHandle.RightHandle
    end

    if v1 and a1.timeLength then
        local leftHandlePosition

        if (if a1.activeHandle ~= DragHandle.LeftHandle then
            if a1.activeHandle ~= DragHandle.RightHandle then nil else a1.rightHandlePosition
        else
            a1.leftHandlePosition)
            == nil then
            return nil
        end

        local timeLength = a1.timeLength

        return React.createElement(
            View,
            {
                tag = "col align-x-center align-y-bottom gap-xsmall anchor-bottom-center",
                Position = leftHandlePosition:map(function(a1) -- Line: 52; upvalues: u2 (val); types: a1: number
                    return UDim2.new(a1, 0, 0, -u2.Padding.Small)
                end),
            },
            {
                TextContainer = React.createElement(
                    View,
                    {
                        tag = "anchor-center-center size-1600-800 radius-small bg-system-contrast",
                        LayoutOrder = 1,
                    },
                    {
                        TimeText = React.createElement(
                            Text,
                            {
                                tag = "position-center-center anchor-center-center auto-xy text-caption-medium content-inverse-default",
                                Text = leftHandlePosition:map(function(a1)
                                    -- Line: 62
                                    -- upvalues: getFormatTime (upval), timeLength (val)
                                    -- types: a1: number
                                    return getFormatTime(a1 * timeLength)
                                end),
                            }
                        ),
                    }
                ),
                VerticalBar = React.createElement(
                    View,
                    {tag = "anchor-center-center size-50-300 bg-system-contrast", LayoutOrder = 2}
                ),
            }
        )
    end

    return nil
end