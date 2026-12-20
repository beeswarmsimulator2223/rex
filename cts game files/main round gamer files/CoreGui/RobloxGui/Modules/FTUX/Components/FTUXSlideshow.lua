-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.FTUXSlideshow
-- Decompile time: 5.15 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Parent = script.Parent.Parent
local FTUXSlideshowData = require(Parent.Resources.FTUXSlideshowData)
local FTUXConstants = require(Parent.Resources.FTUXConstants)

require(Parent.Enums.PlatformEnum)

local Header = require(Parent.Components.Slideshow.Header)
local Stepper = require(Parent.Components.Slideshow.Stepper)
local Title = require(Parent.Components.Slideshow.Title)
local Description = require(Parent.Components.Slideshow.Description)
local EndItem = require(Parent.Components.Slideshow.EndItem)
local EventHandler = require(Parent.Events.EventHandler)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), FTUXSlideshowData (val), FTUXConstants (val), EventHandler (val), Header (val)
    -- upvalues: Title (val), Description (val), Stepper (val), EndItem (val)
    -- types: a1: table
    local u4, u5 = React.useState(1)
    local platform = a1.platform
    local v1 = FTUXSlideshowData[platform]
    local PanelConstants = FTUXConstants[platform].PanelConstants
    local v2 = v1[u4]
    local CONTENT_HEIGHT_RATIO = PanelConstants.CONTENT_HEIGHT_RATIO
    local FOOTER_HEIGHT_RATIO = PanelConstants.FOOTER_HEIGHT_RATIO
    local v3 = PanelConstants.CONTENT_PADDING / PanelConstants.SLIDESHOW_FRAME_WIDTH
    local v4 = 1 - 2 * v3
    local v5 = {u4}
    local u26 = React.useCallback(
        function() -- Line: 37; upvalues: u5 (val), u4 (val)
            u5(u4 + 1)
        end,
        v5
    )
    local v6 = {u4}

    React.useEffect(
        function() -- Line: 41; upvalues: EventHandler (upval), platform (val), u4 (val), u26 (val)
            EventHandler.StartEvents(platform, u4, u26)
            return function() -- Line: 44; upvalues: EventHandler (upval), platform (upval), u4 (upval)
                EventHandler.StopEvents(platform, u4)
            end
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
    }
    local v7 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.05, 0)}
        ),
    }
    v7.SlideshowLayout = React.createElement(
        "UIListLayout",
        {
            Padding = UDim.new(0.05, 0),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    v7.Header = React.createElement(
        Header,
        {platform = platform}
    )
    v7.ContentFrame = React.createElement(
        "Frame",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, CONTENT_HEIGHT_RATIO, 0),
            Position = UDim2.new(0, 0, 0, 0),
        },
        {
            Content = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(v4, 0, 1, 0),
                    Position = UDim2.new(v3, 0, 0, 0),
                },
                {
                    ContentLayout = React.createElement(
                        "UIListLayout",
                        {
                            Padding = UDim.new(0.05, 0),
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    Title = React.createElement(
                        Title,
                        {platform = platform, currentIndex = u4}
                    ),
                    Description = React.createElement(
                        Description,
                        {platform = platform, currentIndex = u4}
                    ),
                    ImageFrame = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 3,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1.2, 0, 0.4, 0),
                            Position = UDim2.new(0, 0, 0, 0),
                        },
                        {
                            Image = React.createElement(
                                "ImageLabel",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 3,
                                    Image = v2.image,
                                    Size = UDim2.new(1, 0, 1, 0),
                                    ScaleType = Enum.ScaleType.Fit,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local createElement_12 = React.createElement
    local v8 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, FOOTER_HEIGHT_RATIO, 0),
        Position = UDim2.new(0, 0, 0, 0),
    }
    local v9 = {}
    local createElement_13 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(v4, 0, 1, 0),
        Position = UDim2.new(v3, 0, 0, 0),
    }
    local v11 = {}
    local createElement_14 = React.createElement
    local v12 = {}
    local v13 = not (u4 == #v1) and UDim.new(0.2, 0) or UDim.new(0, 0)
    v12.Padding = v13
    v12.FillDirection = Enum.FillDirection.Vertical
    v12.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v12.SortOrder = Enum.SortOrder.LayoutOrder
    v11.ContentLayout = createElement_14("UIListLayout", v12)
    v11.Stepper = React.createElement(
        Stepper,
        {layoutOrder = 1, numberActivated = u4, numberOfSteps = #v1},
        {}
    )
    v11.EndItem = React.createElement(
        EndItem,
        {platform = platform, currentIndex = u4, increaseCurrentIndex = u26}
    )
    v9.Footer = createElement_13("Frame", v10, v11)
    v7.FooterFrame = createElement_12("Frame", v8, v9)

    return createElement("Frame", v6, v7)
end