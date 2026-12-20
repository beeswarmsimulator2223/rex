-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Components.Slideshow.Button
-- Decompile time: 1.32 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local Parent = script.Parent.Parent.Parent
local FTUXSlideshowData = require(Parent.Resources.FTUXSlideshowData)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization

require(Parent.Enums.PlatformEnum)

local ButtonEnum = require(Parent.Enums.ButtonEnum)

return function(a1)
    -- Line: 23
    -- upvalues: useStyle (val), FTUXSlideshowData (val), withLocalization (val), ButtonType (val), ButtonEnum (val)
    -- upvalues: React (val), Button (val)
    -- types: a1: table
    local Font = (useStyle()).Font
    local v1 = FTUXSlideshowData[a1.platform]
    local currentIndex = a1.currentIndex
    local increaseCurrentIndex = a1.increaseCurrentIndex
    local button = v1[currentIndex].button

    return withLocalization({skip = "CoreScripts.VRFTUX.Action.Skip", next = "CoreScripts.VRFTUX.Action.Next"})(function(a1)
        -- Line: 36
        -- upvalues: ButtonType (upval), button (val), ButtonEnum (upval), React (upval), Button (upval), Font (val)
        -- upvalues: increaseCurrentIndex (val)
        local Secondary = ButtonType.Secondary
        local skip = a1.skip

        if button == ButtonEnum.NextButton then
            Secondary = ButtonType.PrimaryContextual
            skip = a1.next
        end

        return React.createElement(
            Button,
            {
                layoutOrder = 4,
                buttonType = Secondary,
                text = skip,
                fontStyle = Font.Body,
                size = UDim2.new(1, 0, 0.6, 0),
                onActivated = increaseCurrentIndex,
            }
        )
    end)
end