-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.Header
-- Decompile time: 2.23 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Parent = script.Parent.Parent.Parent
local FTUXConstants = require(Parent.Resources.FTUXConstants)

require(Parent.Enums.PlatformEnum)

return function(a1)
    -- Line: 18
    -- upvalues: useStyle (val), FTUXConstants (val), withLocalization (val), React (val), UIBlox (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local PanelConstants = FTUXConstants[a1.platform].PanelConstants
    local Color = Theme.BackgroundContrast.Color
    local HEADER_HEIGHT_RATIO = PanelConstants.HEADER_HEIGHT_RATIO
    local u14 = PanelConstants.CONTENT_PADDING / PanelConstants.SLIDESHOW_FRAME_WIDTH
    local u17 = 1 - 2 * u14

    return withLocalization({headerText = "CoreScripts.VRFTUX.Heading.Header"})(function(a1)
        -- Line: 33
        -- upvalues: React (upval), Color (val), HEADER_HEIGHT_RATIO (val), u17 (val), u14 (val), UIBlox (upval)
        -- upvalues: Font (val), Theme (val)
        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                BackgroundColor3 = Color,
                Size = UDim2.new(1, 0, HEADER_HEIGHT_RATIO, 0),
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.26, 0)}
                ),
                HeaderFrame = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        Position = UDim2.new(0, 0, 0, 0),
                    },
                    {
                        Box = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(u17, 0, 1, 0),
                                Position = UDim2.new(u14, 0, 0, 0),
                            },
                            {
                                HeaderText = React.createElement(
                                    UIBlox.App.Text.StyledTextLabel,
                                    {
                                        fluidSizing = true,
                                        text = a1.headerText,
                                        fontStyle = Font.Header1,
                                        colorStyle = Theme.TextEmphasis,
                                        textXAlignment = Enum.TextXAlignment.Left,
                                        size = UDim2.new(1, 0, 1, 0),
                                        automaticSize = Enum.AutomaticSize.XY,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end)
end