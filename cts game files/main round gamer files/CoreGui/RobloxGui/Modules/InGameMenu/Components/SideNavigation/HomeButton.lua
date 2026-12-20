-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SideNavigation.HomeButton
-- Decompile time: 3.84 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images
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
local Image = Foundation.Image
local u47 = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images["icons/menu/home_on"]
else
    "icons/menu/home_on"
local u51 = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images["icons/menu/home_off"]
else
    "icons/menu/home_off"
local v1 = Roact.PureComponent:extend("HomeButton")
v1.validateProps = t.strictInterface({
    on = t.optional(t.boolean),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    onActivated = t.callback,
})
v1.defaultProps = {on = false}

function v1:renderWithSelectionCursor(a2)
    -- Line: 45
    -- upvalues: u47 (val), u51 (val), Roact (val), FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val)
    -- upvalues: CursorType (val), ImageSetButton (val)
    local v1
    local v2 = self.props.on and u47 or u51
    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        AnchorPoint = self.props.anchorPoint,
        Position = self.props.position,
        Size = UDim2.fromOffset(64, 64),
        LayoutOrder = self.props.layoutOrder,
    }
    local v4 = {}

    if not FFlagCoreUiMigrateUIBloxToFoundation then
        local createElement_3 = Roact.createElement
        local v5 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Image = v2,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(32, 32),
            SelectionImageObject = a2(CursorType.RoundedRect),
        }
        v5[Roact.Event.Activated] = self.props.onActivated
        v1 = createElement_3(ImageSetButton, v5)
    else
        v1 = Roact.createElement(
            Image,
            {
                tag = "position-center-center anchor-center-center size-800",
                Image = v2,
                backgroundStyle = {Transparency = 1},
                selection = {SelectionImageObject = a2(CursorType.RoundedRect)},
                onActivated = self.props.onActivated,
            }
        )
    end

    v4.HomeButton = v1

    return createElement("Frame", v3, v4)
end

function v1.render(a1) -- Line: 74; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 75; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1