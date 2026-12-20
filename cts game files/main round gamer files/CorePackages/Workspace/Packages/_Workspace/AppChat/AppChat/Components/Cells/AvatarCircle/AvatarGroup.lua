-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.AvatarCircle.AvatarGroup
-- Decompile time: 9.86 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Frame = require(AppChat.Components.Common.Frame)
local UIListLayout = require(AppChat.Components.Common.UIListLayout)
local AvatarThumbnail = require(script.Parent.AvatarThumbnail)
local CircleMask = require(script.Parent.CircleMask)

return function(a1)
    -- Line: 26
    -- upvalues: React (val), Frame (val), AvatarThumbnail (val), UIListLayout (val), CircleMask (val)
    -- types: a1: table
    local createElement_16, v1, v2, v3, v4, v5, v6
    local v7 = #a1.thumbnails
    local v8 = v7 / 2
    local v9 = v7 % 2 == 0 and v8 or math.floor(v8)
    local v10 = v7 - v9
    local v11 = {}
    local v12 = {}
    local v13 = nil
    local v14 = nil
    local v15 = a1

    for i, j in a1.thumbnails, v13, v14 do
        v2 = 0

        if not (i <= v9) then
            v1 = UDim2.new(1 / v10, 0, 1 / v10, 0)
            v3 = v12

            if v7 == 2 then
                v2 = -0.125
            end

            v4 = React.createElement(
                Frame,
                {ZIndex = 2},
                {
                    border = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.new(0, 0, 0, -1),
                            BackgroundColor3 = v15.circleDividerColor3,
                            BackgroundTransparency = v15.circleDividerTransparency,
                        }
                    ),
                    borderVertical = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(0, 2, 1, 0),
                            Position = UDim2.new(0, -1, 0, 0),
                            BackgroundColor3 = v15.circleDividerColor3,
                            BackgroundTransparency = v15.circleDividerTransparency,
                        }
                    ),
                }
            )
        else
            v1 = UDim2.new(1 / v9, 0, 1 / v9, 0)
            v3 = v11

            if v7 == 3 or v7 == 2 then
                v2 = 0.125
            end

            v4 = React.createElement(
                Frame,
                {ZIndex = 2, Size = UDim2.fromScale(1, 1)},
                {
                    border = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.new(0, 0, 1, -1),
                            BackgroundColor3 = v15.circleDividerColor3,
                            BackgroundTransparency = v15.circleDividerTransparency,
                        }
                    ),
                    borderVertical = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(0, 2, 1, 0),
                            Position = UDim2.new(0, -1, 0, 0),
                            BackgroundColor3 = v15.circleDividerColor3,
                            BackgroundTransparency = v15.circleDividerTransparency,
                        }
                    ),
                }
            )
        end

        v5 = "thumbnail-" .. tostring(i)
        createElement_16 = React.createElement
        v6 = {
            headshotContainer = React.createElement(
                Frame,
                {Size = UDim2.fromScale(1, 1), Position = UDim2.new(v2, 0, 0, 0)},
                {
                    headshot = React.createElement(
                        AvatarThumbnail,
                        {thumbnail = j}
                    ),
                }
            ),
            borderObject = v4,
        }
        v3[v5] = (createElement_16(
            Frame,
            {ClipsDescendants = true, Size = v1, LayoutOrder = i},
            v6
        ))
    end

    return React.createElement(
        CircleMask,
        {
            circleColor3 = v15.circleColor3,
            circleTransparency = v15.circleTransparency,
            circleInteriorBackgroundColor3 = v15.circleInteriorBackgroundColor3,
            circleInteriorBackgroundTransparency = v15.circleInteriorBackgroundTransparency,
            circleDividerColor3 = v15.circleDividerColor3,
            circleDividerTransparency = v15.circleDividerTransparency,
            LayoutOrder = v15.LayoutOrder,
            overlaySize = v15.overlaySize,
            onActivated = v15.onActivated,
            selectable = v15.selectable,
        },
        {
            fragment = React.createElement(
                React.Fragment,
                {},
                {
                    uiCorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                    left = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(1, -1, 1, 0),
                            Position = UDim2.fromScale(-0.5, 0),
                        },
                        {
                            elementContainer = React.createElement(
                                Frame,
                                {Size = UDim2.fromScale(1, 1)},
                                {
                                    layout = React.createElement(
                                        UIListLayout,
                                        {
                                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                        }
                                    ),
                                },
                                v11
                            ),
                        }
                    ),
                    right = React.createElement(
                        Frame,
                        {
                            Size = UDim2.new(1, -1, 1, 0),
                            Position = UDim2.new(0.5, -2, 0, 0),
                        },
                        {
                            elementContainer = React.createElement(
                                Frame,
                                {Size = UDim2.fromScale(1, 1)},
                                {
                                    layout = React.createElement(
                                        UIListLayout,
                                        {
                                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        }
                                    ),
                                },
                                v12
                            ),
                        }
                    ),
                }
            ),
        }
    )
end