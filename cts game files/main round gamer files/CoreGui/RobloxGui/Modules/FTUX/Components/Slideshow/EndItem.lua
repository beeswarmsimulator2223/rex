-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.EndItem
-- Decompile time: 1.36 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Parent = script.Parent.Parent.Parent
local FTUXSlideshowData = require(Parent.Resources.FTUXSlideshowData)
local Button = require(Parent.Components.Slideshow.Button)

require(Parent.Enums.PlatformEnum)

return function(a1)
    -- Line: 21
    -- upvalues: useStyle (val), FTUXSlideshowData (val), withLocalization (val), React (val), Button (val)
    -- upvalues: UIBlox (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local u7 = FTUXSlideshowData[a1.platform]

    return withLocalization({footerText = "CoreScripts.VRFTUX.Label.Footer"})(function(a1_2)
        -- Line: 31
        -- upvalues: a1 (val), u7 (val), React (upval), Button (upval), UIBlox (upval), Font (val), Theme (val)
        return not (a1.currentIndex == #u7)
            and React.createElement(
                Button,
                {
                    platform = a1.platform,
                    currentIndex = a1.currentIndex,
                    increaseCurrentIndex = a1.increaseCurrentIndex,
                }
            )
            or React.createElement(
                UIBlox.App.Text.StyledTextLabel,
                {
                    layoutOrder = 2,
                    text = a1_2.footerText,
                    fontStyle = Font.CaptionHeader,
                    colorStyle = Theme.TextEmphasis,
                    textXAlignment = Enum.TextXAlignment.Center,
                    textYAlignment = Enum.TextYAlignment.Center,
                    size = UDim2.new(1, 0, 1, 0),
                }
            )
    end)
end