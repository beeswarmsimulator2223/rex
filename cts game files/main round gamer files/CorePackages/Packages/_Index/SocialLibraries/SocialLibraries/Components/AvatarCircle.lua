-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AvatarCircle
-- Decompile time: 8.13 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local ImageSetLabel = dependencies.UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("AvatarCircle")
v1.PresetSize = {Size36x36 = "Size36x36", Size48x48 = "Size48x48"}
local u19 = {
    [v1.PresetSize.Size36x36] = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-36x36.png",
    [v1.PresetSize.Size48x48] = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-48x48.png",
}
v1.defaultProps = {
    circleTransparency = 0,
    circleInteriorBackgroundTransparency = 0,
    circleDividerTransparency = 0,
    presenceIndicatorSize = 14,
    thumbnails = {},
    circleColor3 = Color3.new(0.9, 0.9, 0.9),
    circleInteriorBackgroundColor3 = Color3.new(0.8, 0.8, 0.8),
    circleDividerColor3 = Color3.new(0.7, 0.7, 0.7),
    overlaySize = v1.PresetSize.Size48x48,
}

local function createAlignedContainerElement(a1) -- Line: 43; upvalues: Roact (val)
    return {
        layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = a1,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
end

function v1:generateThumbnails(a2)
    -- Line: 54
    -- upvalues: Roact (val), ImageSetLabel (val), createAlignedContainerElement (val)
    local v1, v2, v3, v4, v5
    local v6 = #a2
    local v7 = v6 / 2
    local v8 = v6 % 2 == 0 and v7 or math.floor(v7)
    local v9 = v6 - v8
    local v10 = nil

    if v6 == 1 then
        v10 = if not self.props.showNewPresenceImage then
            Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, self.props.presenceIndicatorSize, 0, self.props.presenceIndicatorSize),
                    Image = self.props.presenceImage,
                }
            )
        else
            Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, self.props.presenceIndicatorSize, 0, self.props.presenceIndicatorSize),
                    Image = self.props.presenceImage,
                    ImageColor3 = self.props.presenceImageColor3,
                    ImageTransparency = self.props.presenceImageTransparency,
                }
            )
    end

    local v11 = createAlignedContainerElement(Enum.HorizontalAlignment.Right)
    local v12 = createAlignedContainerElement(Enum.HorizontalAlignment.Left)
    local v13 = createAlignedContainerElement(Enum.HorizontalAlignment.Center)
    local v14 = self

    for i, v in ipairs(a2) do
        v2 = 0
        v4 = nil

        if v6 == 1 then
            v1 = UDim2.new(1, 0, 1, 0)
            v3 = v13
        elseif not (i <= v8) then
            v1 = UDim2.new(1 / v9, 0, 1 / v9, 0)
            v3 = v12

            if v6 == 2 then
                v2 = -0.125
            end

            v4 = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
                {
                    border = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.new(0, 0, 0, -1),
                            BackgroundColor3 = v14.props.circleDividerColor3,
                            BackgroundTransparency = v14.props.circleDividerTransparency,
                        }
                    ),
                    borderVertical = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 2, 1, 0),
                            Position = UDim2.new(0, -1, 0, 0),
                            BackgroundColor3 = v14.props.circleDividerColor3,
                            BackgroundTransparency = v14.props.circleDividerTransparency,
                        }
                    ),
                }
            )
        else
            v1 = UDim2.new(1 / v8, 0, 1 / v8, 0)
            v3 = v11

            if v6 == 3 or v6 == 2 then
                v2 = 0.125
            end

            v4 = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
                {
                    border = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.new(0, 0, 1, -1),
                            BackgroundColor3 = v14.props.circleDividerColor3,
                            BackgroundTransparency = v14.props.circleDividerTransparency,
                        }
                    ),
                    borderVertical = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 2, 1, 0),
                            Position = UDim2.new(0, -1, 0, 0),
                            BackgroundColor3 = v14.props.circleDividerColor3,
                            BackgroundTransparency = v14.props.circleDividerTransparency,
                        }
                    ),
                }
            )
        end

        v5 = "thumbnail-" .. tostring(i + 1)
        v3[v5] = (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Size = v1,
                LayoutOrder = #v3 + 1,
            },
            {
                headshotContainer = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Position = UDim2.new(v2, 0, 0, 0),
                    },
                    {
                        headshot = Roact.createElement(
                            "ImageLabel",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, 0, 1, 0),
                                Image = v,
                            }
                        ),
                    }
                ),
                borderObject = v4,
            }
        ))
    end

    return {rightElements = v12, leftElements = v11, centerElements = v13, presenceIndicator = v10}
end

function v1.render(a1) -- Line: 195; upvalues: u19 (val), Roact (val)
    local thumbnails = a1.props.thumbnails
    local v1 = u19[a1.props.overlaySize]
    local v2 = a1:generateThumbnails(thumbnails)
    local createElement = Roact.createElement
    local v3 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = a1.props.circleInteriorBackgroundColor3,
        BackgroundTransparency = a1.props.circleInteriorBackgroundTransparency,
        BorderSizePixel = 0,
        Image = "",
        AutoButtonColor = false,
        ClipsDescendants = true,
    }
    v3[Roact.Event.Activated] = a1.props.onActivated

    return createElement(
        "ImageButton",
        v3,
        {
            imageMask = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = v1,
                    ImageColor3 = a1.props.circleColor3,
                    ImageTransparency = a1.props.circleTransparency,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    presenceFrame = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        {
                            layout = Roact.createElement(
                                "UIListLayout",
                                {
                                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                                }
                            ),
                            presenceIndicator = v2.presenceIndicator,
                        }
                    ),
                }
            ),
            center = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    elementContainer = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        v2.centerElements
                    ),
                }
            ),
            left = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -1, 1, 0),
                    Position = UDim2.new(-0.5, 0, 0, 0),
                },
                {
                    elementContainer = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        v2.leftElements
                    ),
                }
            ),
            right = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -1, 1, 0),
                    Position = UDim2.new(0.5, -2, 0, 0),
                },
                {
                    elementContainer = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                        v2.rightElements
                    ),
                }
            ),
        }
    )
end

return v1