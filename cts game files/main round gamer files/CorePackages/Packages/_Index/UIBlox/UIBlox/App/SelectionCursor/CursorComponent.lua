-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionCursor.CursorComponent
-- Decompile time: 3.64 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local EventConnection = (require(Parent_2.ReactUtils)).EventConnection
local useStyle = require(Parent.Core.Style.useStyle)

return React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 22
        -- upvalues: useStyle (val), React (val), EventConnection (val), RunService (val)
        -- types: a1: table
        local v1 = useStyle()
        local Selection = v1.Tokens.Color.Selection
        local ReducedMotion = v1.Settings.ReducedMotion
        local u21 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Selection.Start.Color3),
            (ColorSequenceKeypoint.new(1, Selection.End.Color3)),
        })
        local u34 = NumberSequence.new({
            NumberSequenceKeypoint.new(0, Selection.Start.Transparency),
            (NumberSequenceKeypoint.new(1, Selection.End.Transparency)),
        })
        local u38, u39 = React.useBinding(0)
        local v2, u44 = React.useBinding(u21)
        local v3, u49 = React.useBinding(u34)
        local createElement = React.createElement
        local v4 = {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(-a1.offset, -a1.offset),
            Size = UDim2.new(1, a1.offset * 2, 1, a1.offset * 2),
            ref = a2,
        }
        local v5 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = a1.cornerRadius}
            ),
            UIStroke = React.createElement(
                "UIStroke",
                {
                    Transparency = 0,
                    Color = Color3.new(1, 1, 1),
                    Thickness = a1.borderWidth,
                },
                {
                    UIGradient = React.createElement(
                        "UIGradient",
                        {Rotation = u38, Color = v2, Transparency = v3}
                    ),
                }
            ),
        }
        local isVisible = a1.isVisible
            and React.createElement(
                EventConnection,
                {
                    event = RunService.Heartbeat,
                    callback = function(a1)
                        -- Line: 60
                        -- upvalues: u38 (val), u21 (val), u34 (val), ReducedMotion (val), u39 (val), u44 (val)
                        -- upvalues: u49 (val)
                        local v1 = u38:getValue() + 2
                        local v2 = u21
                        local v3 = u34

                        if ReducedMotion then
                            local v4 = (math.sin((math.rad(v1))) + 1) / 2
                            local Value = v2.Keypoints[1].Value
                            local Value_2 = v2.Keypoints[#v2.Keypoints].Value
                            v2 = ColorSequence.new(Value:Lerp(Value_2, v4))
                            local Value_3 = v3.Keypoints[1].Value
                            local Value_4 = v3.Keypoints[#v3.Keypoints].Value
                            v3 = NumberSequence.new(Value_3 + (Value_4 - Value_3) * v4)
                        end

                        u39(v1)
                        u44(v2)
                        u49(v3)
                    end,
                }
            )
        v5.HeartbeatConnection = isVisible

        return createElement("Frame", v4, v5)
    end))
)