-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.Title
-- Decompile time: 2.44 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Parent = script.Parent.Parent.Parent
local FTUXSlideshowData = require(Parent.Resources.FTUXSlideshowData)

require(Parent.Enums.PlatformEnum)

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), FTUXSlideshowData (val), withLocalization (val), React (val), UIBlox (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font

    return withLocalization({titleText = FTUXSlideshowData[a1.platform][a1.currentIndex].title})(function(a1)
        -- Line: 30
        -- upvalues: React (upval), UIBlox (upval), Font (val), Theme (val)
        return React.createElement(
            UIBlox.App.Text.StyledTextLabel,
            {
                layoutOrder = 1,
                text = a1.titleText,
                fontStyle = Font.SubHeader1,
                colorStyle = Theme.TextEmphasis,
                textXAlignment = Enum.TextXAlignment.Left,
                size = UDim2.new(1, 0, 0.031, 0),
            }
        )
    end)
end