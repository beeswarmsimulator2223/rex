-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ZonePortal
-- Decompile time: 2.93 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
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
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local Direction = require(Parent.Enums.Direction)
local SetCurrentZone = require(Parent.Actions.SetCurrentZone)
local PortalSize = Constants.Zone.PortalSize
local u53 = {}
u53[Direction.Up] = {size = UDim2.new(1, 0, 0, PortalSize), position = UDim2.new(0, 0, 0, 0)}
u53[Direction.Down] = {
    size = UDim2.new(1, 0, 0, PortalSize),
    position = UDim2.new(0, 0, 1, -PortalSize),
}
u53[Direction.Left] = {size = UDim2.new(0, PortalSize, 1, 0), position = UDim2.new(0, 0, 0, 0)}
u53[Direction.Right] = {
    size = UDim2.new(0, PortalSize, 1, 0),
    position = UDim2.new(1, -PortalSize, 0, 0),
}
local v1 = Roact.PureComponent:extend("ZonePortal")
v1.validateProps = t.strictInterface({
    targetZone = t.number,
    direction = Direction.isEnumValue,
    setCurrentZone = t.optional(t.callback),
})

function v1.render(a1) -- Line: 56; upvalues: u53 (val), withCursorMigration (val), Roact (val), CursorType (val)
    local u4 = u53[a1.props.direction]
    return withCursorMigration(function(a1_2)
        -- Line: 60
        -- upvalues: Roact (upval), u4 (val), CursorType (upval), a1 (val)
        local createElement = Roact.createElement
        local v1 = {
            Size = u4.size,
            Position = u4.position,
            BackgroundTransparency = 1,
            Selectable = true,
            ZIndex = 2147483647,
            SelectionImageObject = a1_2(CursorType.Invisible),
        }

        v1[Roact.Event.SelectionGained] = function() -- Line: 68; upvalues: a1 (upval)
            a1.props.setCurrentZone(a1.props.targetZone)
        end

        return createElement("Frame", v1)
    end)
end

return (RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 75; upvalues: SetCurrentZone (val)
        return {
            setCurrentZone = function(a1_2) -- Line: 77; upvalues: a1 (val), SetCurrentZone (upval)
                return a1(SetCurrentZone(a1_2))
            end,
        }
    end
)(v1))