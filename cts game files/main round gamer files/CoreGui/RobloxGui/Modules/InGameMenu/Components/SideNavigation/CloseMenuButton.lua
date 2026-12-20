-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SideNavigation.CloseMenuButton
-- Decompile time: 4.47 ms

local u95
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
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
local Assets = require(Parent.Resources.Assets)
local GlobalConfig = require(Parent.GlobalConfig)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Image = Foundation.Image
local ControlState = Foundation.Enums.ControlState
local u78 = t.strictInterface({
    AnchorPoint = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    onActivated = t.callback,
    onSelectionGained = t.optional(t.callback),
    onSelectionLost = t.optional(t.callback),
    forwardRef = t.optional(t.table),
})

local function isSelectedState(a1) -- Line: 39; upvalues: ControlState (val)
    local v1 = true

    if a1 ~= ControlState.Selected then
        v1 = a1 == ControlState.SelectedPressed
    end

    return v1
end

if not FFlagCoreUiMigrateUIBloxToFoundation then
    function u95(a1)
        -- Line: 86
        -- upvalues: withCursorMigration (val), GlobalConfig (val), u78 (val), Roact (val), ImageSetButton (val)
        -- upvalues: Assets (val), CursorType (val)
        return withCursorMigration(function(a1_2)
            -- Line: 87
            -- upvalues: GlobalConfig (upval), u78 (upval), a1 (val), Roact (upval), ImageSetButton (upval)
            -- upvalues: Assets (upval), CursorType (upval)
            if GlobalConfig.propValidation then
                assert((u78(a1)))
            end

            local createElement = Roact.createElement
            local v1 = ImageSetButton
            local v2 = {
                AnchorPoint = a1.AnchorPoint,
                BackgroundTransparency = 1,
                Image = Assets.Images.CloseButton,
                Position = a1.Position,
                Size = UDim2.new(0, 32, 0, 32),
                LayoutOrder = a1.layoutOrder,
                SelectionImageObject = a1_2(CursorType.RoundedRect),
            }
            v2[Roact.Event.Activated] = a1.onActivated
            v2[Roact.Event.SelectionGained] = a1.onSelectionGained
            v2[Roact.Event.SelectionLost] = a1.onSelectionLost
            v2[Roact.Ref] = a1.forwardRef

            return createElement(v1, v2)
        end)
    end
else
    u95 = Roact.Component:extend("CloseMenuButton")

    function u95.init(a1) -- Line: 48
        a1.wasSelected = false
    end

    function u95.render(a1)
        -- Line: 52
        -- upvalues: withCursorMigration (val), GlobalConfig (val), u78 (val), Roact (val), Image (val), Assets (val)
        -- upvalues: CursorType (val), ControlState (val)
        local props = a1.props
        return withCursorMigration(function(a1_2)
            -- Line: 54
            -- upvalues: GlobalConfig (upval), u78 (upval), props (val), Roact (upval), Image (upval), Assets (upval)
            -- upvalues: CursorType (upval), ControlState (upval), a1 (val)
            if GlobalConfig.propValidation then
                assert((u78(props)))
            end

            return Roact.createElement(
                Image,
                {
                    AnchorPoint = props.AnchorPoint,
                    Position = props.Position,
                    Size = UDim2.new(0, 32, 0, 32),
                    backgroundStyle = {Transparency = 1},
                    LayoutOrder = props.layoutOrder,
                    Image = Assets.Images.CloseButton,
                    selection = {SelectionImageObject = a1_2(CursorType.RoundedRect)},
                    onActivated = props.onActivated,
                    onStateChanged = function(a1_2) -- Line: 68; upvalues: ControlState (upval), a1 (upval), props (upval)
                        local v1 = true

                        if a1_2 ~= ControlState.Selected then
                            v1 = a1_2 == ControlState.SelectedPressed
                        end

                        if not v1 or a1.wasSelected then
                            if not v1 and a1.wasSelected and props.onSelectionLost then
                                props.onSelectionLost()
                            end
                        elseif props.onSelectionGained then
                            props.onSelectionGained()
                        end

                        a1.wasSelected = v1
                    end,
                    ref = props.forwardRef,
                }
            )
        end)
    end
end

return (Roact.forwardRef(function(a1, a2) -- Line: 110; upvalues: Roact (val), u95 (ref), Cryo (val)
    return Roact.createElement(
        u95,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end))