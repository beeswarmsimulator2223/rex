-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.FTUXPanel
-- Decompile time: 1.79 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local Parent = script.Parent.Parent
local FTUXSlideshow = require(Parent.Components.FTUXSlideshow)
local FTUXConstants = require(Parent.Resources.FTUXConstants)

require(Parent.Enums.PlatformEnum)

local u36 = game:DefineFastInt("FTUXPanelXOffset", 50)

return function(a1)
    -- Line: 20
    -- upvalues: useStyle (val), FTUXConstants (val), React (val), u36 (val), FTUXSlideshow (val)
    -- types: a1: table
    local v1 = useStyle()
    local PanelConstants = FTUXConstants[a1.platform].PanelConstants
    local MAIN_SCREEN_SIZE_WIDTH = PanelConstants.MAIN_SCREEN_SIZE_WIDTH
    local MAIN_SCREEN_SIZE_HEIGHT = PanelConstants.MAIN_SCREEN_SIZE_HEIGHT

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, u36, 0, 0),
        },
        {
            Slideshow = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
                    Size = UDim2.new(PanelConstants.SLIDESHOW_FRAME_WIDTH / MAIN_SCREEN_SIZE_WIDTH, 0, PanelConstants.SLIDESHOW_FRAME_HEIGHT / MAIN_SCREEN_SIZE_HEIGHT, 0),
                    Position = UDim2.new(PanelConstants.SLIDESHOW_FRAME_X / MAIN_SCREEN_SIZE_WIDTH, 0, PanelConstants.SLIDESHOW_FRAME_Y / MAIN_SCREEN_SIZE_HEIGHT, 0),
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0.02, 0)}
                    ),
                    Slideshow = React.createElement(
                        FTUXSlideshow,
                        {platform = a1.platform},
                        {}
                    ),
                }
            ),
        }
    )
end