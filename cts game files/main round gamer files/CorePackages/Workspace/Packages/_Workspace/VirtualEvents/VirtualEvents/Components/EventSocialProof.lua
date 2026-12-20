-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventSocialProof
-- Decompile time: 12.73 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local Foundation = require(VirtualEvents.Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local u23 = UDim.new(0, -8)

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), Cryo (val), u23 (val), Image (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.userIds, a1.desiredFirstUserId}
    local v3 = useMemo(
        function() -- Line: 24; upvalues: a1 (val), Cryo (upval)
            if a1.desiredFirstUserId
                and Cryo.List.find(a1.userIds, a1.desiredFirstUserId) then
                return a1.desiredFirstUserId
            end

            return a1.userIds[1]
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.userIds}
    local v5 = useMemo_2(
        function() -- Line: 35; upvalues: a1 (val)
            return a1.userIds[2] or nil
        end,
        v4
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = u23,
                }
            ),
            FirstUser = if not v3 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        ZIndex = 3,
                        BackgroundColor3 = v1.Inverse.Surface.Surface_300.Color3,
                        Size = UDim2.fromOffset(25, 25),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    },
                    {
                        Corner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(1, 0)}
                        ),
                        FirstUserFace = React.createElement(
                            Image,
                            {
                                ZIndex = 4,
                                tag = "radius-circle",
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=100&h=100"):format(v3),
                                backgroundStyle = {
                                    Transparency = 0,
                                    Color3 = v1.Color.Shift.Shift_200.Color3,
                                },
                                Size = UDim2.fromOffset(20, 20),
                            }
                        ),
                    }
                ),
            SecondUser = if not v5 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        ZIndex = 1,
                        BackgroundColor3 = v1.Inverse.Surface.Surface_300.Color3,
                        Size = UDim2.fromOffset(25, 25),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    },
                    {
                        Corner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(1, 0)}
                        ),
                        SecondUserFace = React.createElement(
                            Image,
                            {
                                ZIndex = 2,
                                tag = "radius-circle",
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=100&h=100"):format(v5),
                                backgroundStyle = {
                                    Transparency = 0,
                                    Color3 = v1.Color.Shift.Shift_200.Color3,
                                },
                                Size = UDim2.fromOffset(20, 20),
                            }
                        ),
                    }
                ),
        }
    )
end