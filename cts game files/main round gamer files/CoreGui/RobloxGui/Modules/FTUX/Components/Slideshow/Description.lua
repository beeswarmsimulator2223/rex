-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.Description
-- Decompile time: 2.19 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Parent = script.Parent.Parent.Parent
local FTUXSlideshowData = require(Parent.Resources.FTUXSlideshowData)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)

require(Parent.Enums.PlatformEnum)

local withLocalization = (require(CorePackages.Workspace.Packages.Localization)).withLocalization

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), FTUXSlideshowData (val), withLocalization (val), React (val), LuauPolyfill (val)
    -- upvalues: UIBlox (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local text = FTUXSlideshowData[a1.platform][a1.currentIndex].text

    return withLocalization(text)(function(a1)
        -- Line: 28
        -- upvalues: React (upval), LuauPolyfill (upval), text (val), UIBlox (upval), Font (val), Theme (val)
        return React.createElement(
            "Frame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0.4, 0),
                Position = UDim2.new(0, 0, 0, 0),
            },
            React.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            LuauPolyfill.Array.map(
                text,
                function(a1_2, a2)
                    -- Line: 43
                    -- upvalues: React (upval), UIBlox (upval), a1 (val), Font (upval), Theme (upval), text (upval)
                    return (React.createElement(
                        UIBlox.App.Text.StyledTextLabel,
                        {
                            text = a1[a2],
                            fontStyle = Font.CaptionBody,
                            colorStyle = Theme.TextDefault,
                            textXAlignment = Enum.TextXAlignment.Left,
                            size = UDim2.new(1, 0, 1 / #text, 0),
                            layoutOrder = a2,
                        }
                    ))
                end
            )
        )
    end)
end