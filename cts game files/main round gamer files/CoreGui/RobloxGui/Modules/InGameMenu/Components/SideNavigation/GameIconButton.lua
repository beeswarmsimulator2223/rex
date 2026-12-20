-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SideNavigation.GameIconButton
-- Decompile time: 2.61 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local UIBlox = InGameMenuDependencies.UIBlox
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
local Parent_3 = script.Parent.Parent.Parent
local GameIcon = require(Parent_3.Components.GameIcon)
local u47 = UDim.new(0, 8)
local u54 = Roact.PureComponent:extend("GameIconButton")
u54.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    onActivated = t.callback,
    onSelectionGained = t.optional(t.callback),
    onSelectionLost = t.optional(t.callback),
    forwardRef = t.optional(t.table),
})

function u54:renderWithSelectionCursor(a2)
    -- Line: 37
    -- upvalues: Roact (val), CursorType (val), GameIcon (val), u47 (val)
    local createElement = Roact.createElement
    local v1 = {
        Text = "",
        AnchorPoint = self.props.anchorPoint,
        BackgroundTransparency = 1,
        Position = self.props.position,
        Size = UDim2.fromOffset(32, 32),
        LayoutOrder = self.props.layoutOrder,
        SelectionImageObject = a2(CursorType.RoundedRect),
    }
    v1[Roact.Event.Activated] = self.props.onActivated
    v1[Roact.Event.SelectionGained] = self.props.onSelectionGained
    v1[Roact.Event.SelectionLost] = self.props.onSelectionLost
    v1[Roact.Ref] = self.props.forwardRef

    return createElement(
        "TextButton",
        v1,
        {
            GameIconButton = Roact.createElement(
                GameIcon,
                {iconSize = 32, gameId = game.GameId, cornerRadius = u47}
            ),
        }
    )
end

function u54.render(a1) -- Line: 60; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 61; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 66; upvalues: Roact (val), u54 (val), Cryo (val)
    return Roact.createElement(
        u54,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)