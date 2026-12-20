-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.TooltipV2.TooltipController
-- Decompile time: 18.18 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Portal = require(Parent_3.Roact).Portal
local LuauPolyfill = require(Parent_3.LuauPolyfill)

require(Parent_4.Types)

local Constants = require(Parent_4.Constants)
local withAnimation = require(Parent_2.Core.Animation.withAnimation)
local TooltipCallout = require(Parent_4.TooltipCallout)
local TooltipOrientation = require(Parent.Tooltip.Enum.TooltipOrientation)

local function argmax(a1, a2) -- Line: 19; types: a1: table, a2: table
    local v1 = nil
    local v2, v3 = a2, a1

    for k, v in pairs(a1) do
        if not v2[k] then
            if v1 == nil or v3[v1] < v then
                v1 = k
            end
        end
    end

    return v1
end

local function getDistances(a1, a2)
    -- Line: 32
    -- upvalues: TooltipOrientation (val), Constants (val)
    -- types: a1: userdata, a2: userdata
    local v1 = {}
    v1[TooltipOrientation.Top] = a1.Y - Constants.SCREEN_MARGIN
    v1[TooltipOrientation.Bottom] = a2.Y - a1.Y - Constants.SCREEN_MARGIN
    v1[TooltipOrientation.Left] = a1.X - Constants.SCREEN_MARGIN
    v1[TooltipOrientation.Right] = a2.X - a1.X - Constants.SCREEN_MARGIN

    return v1
end

function getOrientationAndContentOffset(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: argmax (val), TooltipOrientation (val), Constants (val)
    -- types: a3: userdata, a4: userdata
    local Left, Top, v1, v2
    local v3 = {}
    local zero = Vector2.zero
    local v4, v5, v6, v7 = a1, a2, a3, a4

    while true do
        if not v4 then
            v1 = argmax(v5, v3)

            if v1 then
                v4 = v1

                if v4 == TooltipOrientation.Top then
                    if not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        Left = TooltipOrientation.Left

                        if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                            Left = TooltipOrientation.Right
                        end

                        v2 = v5[Left]

                        if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                            v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                            v3[v4] = true
                            v4 = Constants.OPPOSITE_ORIENTATION[v4]
                            continue
                        else
                            zero = math.max(0, v7.X / 2 - v2) * -1
                                * Constants.ORIENTATION_VECTOR[Left]
                        end
                    end
                elseif v4 ~= TooltipOrientation.Bottom then
                    if not (v6.X + Constants.DISTANCE_TO_CONTENT + v7.X <= v5[v4]) then
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        Top = TooltipOrientation.Top

                        if v5[TooltipOrientation.Bottom] < v5[TooltipOrientation.Top] then
                            Top = TooltipOrientation.Bottom
                        end

                        v2 = v5[Top]

                        if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                            v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                            v3[v4] = true
                            v4 = Constants.OPPOSITE_ORIENTATION[v4]
                            continue
                        else
                            zero = math.max(0, v7.Y / 2 - v2) * -1
                                * Constants.ORIENTATION_VECTOR[Top]
                        end
                    end
                elseif not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
                    v3[v4] = true
                    v4 = Constants.OPPOSITE_ORIENTATION[v4]
                    continue
                else
                    Left = TooltipOrientation.Left

                    if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                        Left = TooltipOrientation.Right
                    end

                    v2 = v5[Left]

                    if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                        v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        zero = math.max(0, v7.X / 2 - v2) * -1
                            * Constants.ORIENTATION_VECTOR[Left]
                    end
                end
            end

            return v4, zero
        end

        if v3[v4] then
            v1 = argmax(v5, v3)

            if v1 then
                v4 = v1

                if v4 == TooltipOrientation.Top then
                    if not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        Left = TooltipOrientation.Left

                        if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                            Left = TooltipOrientation.Right
                        end

                        v2 = v5[Left]

                        if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                            v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                            v3[v4] = true
                            v4 = Constants.OPPOSITE_ORIENTATION[v4]
                            continue
                        else
                            zero = math.max(0, v7.X / 2 - v2) * -1
                                * Constants.ORIENTATION_VECTOR[Left]
                        end
                    end
                elseif v4 ~= TooltipOrientation.Bottom then
                    if not (v6.X + Constants.DISTANCE_TO_CONTENT + v7.X <= v5[v4]) then
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        Top = TooltipOrientation.Top

                        if v5[TooltipOrientation.Bottom] < v5[TooltipOrientation.Top] then
                            Top = TooltipOrientation.Bottom
                        end

                        v2 = v5[Top]

                        if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                            v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                            v3[v4] = true
                            v4 = Constants.OPPOSITE_ORIENTATION[v4]
                            continue
                        else
                            zero = math.max(0, v7.Y / 2 - v2) * -1
                                * Constants.ORIENTATION_VECTOR[Top]
                        end
                    end
                elseif not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
                    v3[v4] = true
                    v4 = Constants.OPPOSITE_ORIENTATION[v4]
                    continue
                else
                    Left = TooltipOrientation.Left

                    if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                        Left = TooltipOrientation.Right
                    end

                    v2 = v5[Left]

                    if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                        v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                        v3[v4] = true
                        v4 = Constants.OPPOSITE_ORIENTATION[v4]
                        continue
                    else
                        zero = math.max(0, v7.X / 2 - v2) * -1
                            * Constants.ORIENTATION_VECTOR[Left]
                    end
                end
            end
        elseif v4 == TooltipOrientation.Top then
            if not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
                v3[v4] = true
                v4 = Constants.OPPOSITE_ORIENTATION[v4]
                continue
            else
                Left = TooltipOrientation.Left

                if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                    Left = TooltipOrientation.Right
                end

                v2 = v5[Left]

                if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                    v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                    v3[v4] = true
                    v4 = Constants.OPPOSITE_ORIENTATION[v4]
                    continue
                else
                    zero = math.max(0, v7.X / 2 - v2) * -1
                        * Constants.ORIENTATION_VECTOR[Left]
                end
            end
        elseif v4 ~= TooltipOrientation.Bottom then
            if not (v6.X + Constants.DISTANCE_TO_CONTENT + v7.X <= v5[v4]) then
                v3[v4] = true
                v4 = Constants.OPPOSITE_ORIENTATION[v4]
                continue
            else
                Top = TooltipOrientation.Top

                if v5[TooltipOrientation.Bottom] < v5[TooltipOrientation.Top] then
                    Top = TooltipOrientation.Bottom
                end

                v2 = v5[Top]

                if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                    v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                    v3[v4] = true
                    v4 = Constants.OPPOSITE_ORIENTATION[v4]
                    continue
                else
                    zero = math.max(0, v7.Y / 2 - v2) * -1
                        * Constants.ORIENTATION_VECTOR[Top]
                end
            end
        elseif not (v6.Y + Constants.DISTANCE_TO_CONTENT + v7.Y <= v5[v4]) then
            v3[v4] = true
            v4 = Constants.OPPOSITE_ORIENTATION[v4]
            continue
        else
            Left = TooltipOrientation.Left

            if v5[TooltipOrientation.Right] < v5[TooltipOrientation.Left] then
                Left = TooltipOrientation.Right
            end

            v2 = v5[Left]

            if not (Constants.MIN_DISTANCE_TO_CARET_MIDDLE <= v2) then
                v3[Constants.OPPOSITE_ORIENTATION[v4]] = true
                v3[v4] = true
                v4 = Constants.OPPOSITE_ORIENTATION[v4]
                continue
            else
                zero = math.max(0, v7.X / 2 - v2) * -1
                    * Constants.ORIENTATION_VECTOR[Left]
            end
        end

        return v4, zero
    end
end

return function(a1)
    -- Line: 106
    -- upvalues: React (val), TooltipOrientation (val), getDistances (val), Constants (val), LuauPolyfill (val)
    -- upvalues: TooltipCallout (val), Portal (val), withAnimation (val)
    local v1, u5 = React.useState(Vector2.zero)
    local v2, u10 = React.useState(Vector2.zero)
    local u14, u15 = React.useState(Vector2.zero)
    local v3, u20 = React.useState(Vector2.zero)
    local u24, u25 = React.useState(Vector2.zero)
    local v4 = React.useCallback(function(a1) -- Line: 113; upvalues: u5 (val), u10 (val); types: a1: userdata
        u5(a1.AbsolutePosition)
        u10(a1.AbsoluteSize)
    end)

    local function u30(a1) -- Line: 119; upvalues: u20 (val), u15 (val); types: a1: userdata
        if a1 then
            u20(a1.AbsolutePosition)
            u15(a1.AbsoluteSize)
        end
    end

    local u31 = v2 / 2
    local u33 = v1 + u31 - v3
    local preferredOrientation = a1.preferredOrientation

    if not preferredOrientation then
        preferredOrientation = TooltipOrientation.Top
    end

    local v5 = {preferredOrientation, u14, u33, u31, u24}
    local u51, u52 = React.useMemo(
        function()
            -- Line: 131
            -- upvalues: getDistances (upval), u33 (val), u14 (val), preferredOrientation (val), u31 (val), u24 (val)
            return getOrientationAndContentOffset(preferredOrientation, getDistances(u33, u14), u31, u24)
        end,
        v5
    )
    local v6 = withAnimation(
        if not (if not a1.disabled then a1.active else false) then Constants.INACTIVE_ANIMATION_TARGETS else Constants.ACTIVE_ANIMATION_TARGETS,
        function(a1_2)
            -- Line: 142
            -- upvalues: u51 (val), u33 (val), u31 (val), u52 (val), u25 (val), LuauPolyfill (upval), a1 (val)
            -- upvalues: React (upval), TooltipCallout (upval), u30 (val), Portal (upval)
            if a1_2.transparency == 1 then
                return nil
            end

            local v1 = {
                orientation = u51,
                triggerPointCenter = u33,
                triggerPointRadius = u31,
                contentOffsetVector = u52,
                onContentSizeChanged = u25,
                distanceOffset = a1_2.distanceOffset,
                transparency = a1_2.transparency,
            }
            local v2 = LuauPolyfill.Object.assign(
                {},
                a1.tooltipProps,
                v1
            )
            local v3 = {Tooltip = React.createElement(TooltipCallout, v2)}

            return React.createElement(
                Portal,
                {target = a1.guiTarget},
                {
                    TooltipLayer = if not a1.DEBUG_useTargetDirectly then
                        React.createElement(
                            "ScreenGui",
                            {
                                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                                IgnoreGuiInset = true,
                                DisplayOrder = a1.DisplayOrder,
                                [React.Change.AbsoluteSize] = u30,
                                [React.Change.AbsolutePosition] = u30,
                                ["ref"] = u30,
                            },
                            v3
                        )
                    else
                        React.createElement(
                            "Frame",
                            {
                                ZIndex = a1.DisplayOrder,
                                Size = UDim2.fromScale(1, 1),
                                BackgroundTransparency = 1,
                                [React.Change.AbsoluteSize] = u30,
                                [React.Change.AbsolutePosition] = u30,
                                ["ref"] = u30,
                            },
                            v3
                        ),
                }
            )
        end,
        Constants.ANIMATION_OPTIONS
    )
    local v7 = a1.triggerPointName or "TriggerPoint"
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v8 = {Portal = v6}
    v8[v7] = (a1.renderTriggerPoint(v4))

    return createElement(Fragment, nil, v8)
end