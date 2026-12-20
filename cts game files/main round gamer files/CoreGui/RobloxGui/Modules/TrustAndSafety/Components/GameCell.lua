-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.GameCell
-- Decompile time: 4.09 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Cell = UIBlox.App.Table.Cell
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local Parent_2 = script.Parent.Parent
local Dependencies = require(Parent_2.Dependencies)
local GameIcon = require(Dependencies.GameIcon)
local ThemedTextLabel = require(Dependencies.ThemedTextLabel)
local withLocalization = require(Dependencies.withLocalization)
local v1 = Roact.PureComponent:extend("GameCell")
v1.validateProps = t.strictInterface({
    gameId = t.number,
    layoutOrder = t.optional(t.union(t.integer, t.table)),
    onActivated = t.optional(t.callback),
})

function v1:renderWithSelectionCursor(a2)
    -- Line: 27
    -- upvalues: withLocalization (val), Roact (val), Cell (val), GameIcon (val), ThemedTextLabel (val)
    local props = self.props
    return withLocalization({labelText = "CoreScripts.InGameMenu.Report.ReportExperience"})(function(a1)
        -- Line: 31
        -- upvalues: Roact (upval), Cell (upval), props (val), GameIcon (upval), ThemedTextLabel (upval)
        return Roact.createElement(
            Cell,
            {
                onActivated = props.onActivated,
                layoutOrder = props.layoutOrder,
                size = UDim2.new(1, 0, 0, 72),
                head = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 72)},
                    {
                        GameIcon = Roact.createElement(
                            GameIcon,
                            {
                                iconSize = 48,
                                gameId = props.gameId,
                                cornerRadius = UDim.new(0, 8),
                                Position = UDim2.new(0, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0, 0.5),
                            }
                        ),
                        Label = Roact.createElement(
                            ThemedTextLabel,
                            {
                                fontKey = "Header2",
                                themeKey = "TextEmphasis",
                                BackgroundTransparency = 1,
                                AnchorPoint = Vector2.new(0, 0.5),
                                AutomaticSize = Enum.AutomaticSize.XY,
                                Text = a1.labelText,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Position = UDim2.new(0, 54, 0.5, 0),
                            }
                        ),
                    }
                ),
                tail = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 0, 0, 0),
                        Size = UDim2.new(0, 0, 1, 0),
                    }
                ),
            }
        )
    end)
end

function v1.render(a1) -- Line: 69; upvalues: withSelectionCursorProvider (val)
    return withSelectionCursorProvider(function(a1_2) -- Line: 70; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1