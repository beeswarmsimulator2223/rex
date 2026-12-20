-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ToggleSwitch
-- Decompile time: 6.50 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Otter = InGameMenuDependencies.Otter
local t = InGameMenuDependencies.t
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
local Parent_2 = script.Parent.Parent
local divideTransparency = require(Parent_2.Utility.divideTransparency)
local AssetImage = require(script.Parent.AssetImage)
local u59 = UDim2.new(0, -3, 0.5, 0)
local u65 = UDim2.new(1, -39, 0.5, 0)
local u66 = {frequency = 4}
local v1 = Roact.PureComponent:extend("ToggleSwitch")
v1.validateProps = t.strictInterface({
    checked = t.boolean,
    onToggled = t.callback,
    disabled = t.optional(t.boolean),
    buttonRef = t.optional(t.union(t.callback, t.table)),
    AnchorPoint = t.optional(t.Vector2),
    LayoutOrder = t.optional(t.integer),
    Position = t.optional(t.UDim2),
    NextSelectionUp = t.optional(t.union(t.Instance, t.table)),
    onSelectionLost = t.optional(t.callback),
    onSelectionGained = t.optional(t.callback),
})

function v1.init(a1) -- Line: 49; upvalues: Roact (val), divideTransparency (val), u59 (val), u65 (val), Otter (val)
    local v1
    local v2, v3 = Roact.createBinding(if not a1.props.checked then 0 else 1)
    a1.progress = v2
    a1.setProgress = v3
    a1.fillTransparency = a1.progress:map(function(a1_2) -- Line: 53; upvalues: divideTransparency (upval), a1 (val)
        return divideTransparency(1 - a1_2, if not a1.props.disabled then 1 else 4)
    end)
    a1.knobPosition = a1.progress:map(function(a1) -- Line: 57; upvalues: u59 (upval), u65 (upval)
        return u59:lerp(u65, a1)
    end)
    a1.motor = Otter.createSingleMotor(v1)

    a1.motor:onStep(a1.setProgress)
end

function v1.renderWithSelectionCursor(a1, a2)
    -- Line: 65
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), AssetImage (val), divideTransparency (val)
    -- upvalues: CursorType (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 66
            return {
                Theme = {
                    SecondaryDefault = {
                        Color = a1.Color.Extended.White.White_70.Color3,
                        Transparency = a1.Color.Extended.White.White_70.Transparency,
                    },
                    Success = {
                        Color = a1.Color.System.Success.Color3,
                        Transparency = a1.Color.System.Success.Transparency,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 73
            -- upvalues: Roact (upval), AssetImage (upval), a1 (val), divideTransparency (upval), a2 (val)
            -- upvalues: CursorType (upval)
            local createElement = Roact.createElement
            local Button = AssetImage.Button
            local v1 = {
                Size = UDim2.new(0, 60, 0, 36),
                BackgroundTransparency = 1,
                Position = a1.props.Position,
                LayoutOrder = a1.props.LayoutOrder,
                imageKey = "ToggleOutline",
                AnchorPoint = a1.props.AnchorPoint,
                ImageColor3 = a1_2.Theme.SecondaryDefault.Color,
                ImageTransparency = divideTransparency(a1_2.Theme.SecondaryDefault.Transparency, if not a1.props.disabled then 1 else 4),
                NextSelectionUp = a1.props.NextSelectionUp,
            }
            v1[Roact.Event.Activated] = a1.props.onToggled
            v1[Roact.Ref] = a1.props.buttonRef
            v1[Roact.Event.SelectionLost] = a1.props.onSelectionLost
            v1[Roact.Event.SelectionGained] = a1.props.onSelectionGained
            v1.SelectionImageObject = a2(CursorType.Toggle)

            return createElement(
                Button,
                v1,
                {
                    Fill = Roact.createElement(
                        AssetImage.Label,
                        {
                            BackgroundTransparency = 1,
                            imageKey = "ToggleFill",
                            Size = UDim2.new(1, 0, 1, 0),
                            ImageColor3 = a1_2.Theme.Success.Color,
                            ImageTransparency = a1.fillTransparency,
                        }
                    ),
                    Knob = Roact.createElement(
                        AssetImage.Label,
                        {
                            BackgroundTransparency = 1,
                            imageKey = "ToggleKnob",
                            ZIndex = 2,
                            Size = UDim2.new(0, 42, 0, 42),
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = a1.knobPosition,
                            ImageTransparency = divideTransparency(0, if not a1.props.disabled then 1 else 4),
                        }
                    ),
                }
            )
        end
    )
end

function v1.render(a1) -- Line: 113; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 114; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didUpdate(a1) -- Line: 119; upvalues: Otter (val), u66 (val)
    a1.motor:setGoal((Otter.spring(if not a1.props.checked then 0 else 1, u66)))
end

function v1.willUnmount(a1) -- Line: 124
    a1.motor:destroy()
end

return v1