-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameIconHeader
-- Decompile time: 1.27 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Parent = script.Parent.Parent
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local GameIcon = require(Parent.Components.GameIcon)

return RoactRodux.UNSTABLE_connect2(function(a1) -- Line: 47
    return {gameName = a1.gameInfo.name}
end)(function(a1) -- Line: 17; upvalues: Roact (val), GameIcon (val), ThemedTextLabel (val)
    return Roact.createElement(
        "ImageLabel",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 148)},
        {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, 24),
                    PaddingLeft = UDim.new(0, 24),
                    PaddingRight = UDim.new(0, 24),
                    PaddingTop = UDim.new(0, 24),
                }
            ),
            GameIcon = Roact.createElement(
                GameIcon,
                {iconSize = 100, gameId = game.GameId}
            ),
            GameName = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Title",
                    themeKey = "TextEmphasis",
                    TextWrapped = true,
                    Position = UDim2.new(0, 112, 0, 0),
                    Size = UDim2.new(1, -112, 1, 0),
                    Text = a1.gameName,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                }
            ),
        }
    )
end)