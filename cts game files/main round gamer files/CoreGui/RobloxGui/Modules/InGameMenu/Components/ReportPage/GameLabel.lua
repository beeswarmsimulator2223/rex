-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage.GameLabel
-- Decompile time: 4.91 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local Cryo = InGameMenuDependencies.Cryo
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent = script.Parent.Parent.Parent
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local Assets = require(Parent.Resources.Assets)
local React = require(CorePackages.Packages.React)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Image = Foundation.Image
local u72 = Roact.PureComponent:extend("GameLabel")
local strictInterface = t.strictInterface
local v1 = {
    gameId = t.number,
    gameName = t.string,
    LayoutOrder = t.integer,
    onActivated = t.optional(t.callback),
}
v1[Roact.Children] = (t.optional(t.table))
v1.buttonRef = t.optional(t.table)
u72.validateProps = strictInterface(v1)

function u72:renderButtons() -- Line: 51; upvalues: Roact (val), Cryo (val)
    return (Cryo.Dictionary.join(
        self.props[Roact.Children] or {},
        {
            List = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 12),
                }
            ),
        }
    ))
end

function u72:renderWithSelectionCursor(a2)
    -- Line: 66
    -- upvalues: Assets (val), withFoundationOrUIBloxStyle (val), Roact (val), React (val), CursorType (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), ImageSetLabel (val), ThemedTextLabel (val)
    local gameId = self.props.gameId
    local PlaceholderGameIcon = Assets.Images.PlaceholderGameIcon

    if 0 < self.props.gameId then
        PlaceholderGameIcon = "rbxthumb://type=GameIcon&id=" .. gameId .. "&w=150&h=150"
    end

    return (withFoundationOrUIBloxStyle(
        function(a1) -- Line: 73
            return {}
        end,
        function(a1)
            -- Line: 75
            -- upvalues: Roact (upval), React (upval), self (val), a2 (val), CursorType (upval)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Image (upval), PlaceholderGameIcon (ref)
            -- upvalues: ImageSetLabel (upval), ThemedTextLabel (upval)
            local createElement = Roact.createElement
            local v1 = {
                [React.Tag] = "data-testid=experienceLabel",
                ["BackgroundTransparency"] = 1,
                ["LayoutOrder"] = self.props.LayoutOrder,
                ["Size"] = UDim2.new(1, 0, 0, 70),
                ["Text"] = "",
                ["AutoButtonColor"] = false,
                ["SelectionImageObject"] = a2(CursorType.Square),
            }
            v1[Roact.Ref] = self.props.buttonRef
            v1[Roact.Event.Activated] = self.props.onActivated
            local v2 = {}
            local v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 24, 0.5, 0),
                        Size = UDim2.new(0, 44, 0, 44),
                        Image = PlaceholderGameIcon,
                    }
                )
            else
                Roact.createElement(
                    Image,
                    {
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 24, 0.5, 0),
                        Size = UDim2.new(0, 44, 0, 44),
                        Image = PlaceholderGameIcon,
                    }
                )
            v2.GameIcon = v3
            v2.GameNameLabel = Roact.createElement(
                ThemedTextLabel,
                {
                    fontKey = "Header2",
                    themeKey = "TextEmphasis",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 80, 0.5, 0),
                    Size = UDim2.new(0, 219, 0, 22),
                    Text = self.props.gameName,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            v2.ButtonContainer = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -24, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                },
                self:renderButtons()
            )

            return createElement("TextButton", v1, v2)
        end
    ))
end

function u72.render(a1) -- Line: 124; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 125; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 130; upvalues: Roact (val), u72 (val), Cryo (val)
    return Roact.createElement(
        u72,
        Cryo.Dictionary.join(
            a1,
            {buttonRef = a2}
        )
    )
end)