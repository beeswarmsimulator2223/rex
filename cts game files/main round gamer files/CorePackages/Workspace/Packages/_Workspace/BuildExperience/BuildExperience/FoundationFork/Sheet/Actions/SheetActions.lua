-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.Actions.SheetActions
-- Decompile time: 17.62 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContext = require(Sheet.SheetContext)
local SheetType = require(Sheet.SheetType)
local useTokens = require(Foundation.Providers.Style.useTokens)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local View = require(Foundation.Components.View)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 19
        -- upvalues: useTokens (val), React (val), SheetContext (val), SheetType (val), View (val)
        -- upvalues: StateLayerAffordance (val), ReactRoblox (val)
        -- types: a1: table
        local u3 = useTokens()
        local v1 = React.useContext(SheetContext)
        local sheetHeightAvailable = v1.sheetHeightAvailable
        local actionsHeight = v1.actionsHeight
        local setActionsHeight = v1.setActionsHeight
        local hasActionsDivider = v1.hasActionsDivider
        local safeAreaPadding = v1.safeAreaPadding
        local bottomPadding = v1.bottomPadding
        local sheetType = v1.sheetType
        local testId = v1.testId

        assert(sheetHeightAvailable and actionsHeight and setActionsHeight and hasActionsDivider and safeAreaPadding and bottomPadding and testId, "SheetActions must be used within a Sheet")

        local innerSurface = v1.innerSurface
        local v2 = sheetType == SheetType.Bottom
        local v3 = React.createElement(
            View,
            {
                ZIndex = 1,
                LayoutOrder = 3,
                tag = {["row gap-small size-full-0 auto-y"] = true, ["bg-surface-100"] = v2},
                padding = {
                    top = UDim.new(0, u3.Margin.Small),
                    left = UDim.new(0, u3.Margin.Small),
                    right = UDim.new(0, u3.Margin.Small),
                    bottom = UDim.new(0, bottomPadding + u3.Margin.Small),
                },
                stroke = {
                    Color = u3.Color.Stroke.Default.Color3,
                    Transparency = u3.Color.Stroke.Default.Transparency,
                    Thickness = hasActionsDivider:map(function(a1) -- Line: 60; upvalues: u3 (val); types: a1: boolean
                        if a1 then
                            return u3.Stroke.Standard
                        end

                        return 0
                    end),
                },
                onAbsoluteSizeChanged = if not v2 then
                    nil
                else
                    function(a1)
                        -- Line: 69
                        -- upvalues: setActionsHeight (val), bottomPadding (val)
                        -- types: a1: userdata
                        setActionsHeight(a1.AbsoluteSize.Y - bottomPadding)
                    end,
                testId = ("%*--actions"):format(testId),
                Position = if not v2 then
                    nil
                else
                    React.joinBindings({sheetHeightAvailable = sheetHeightAvailable, actionsHeight = actionsHeight}):map(function(a1)
                        -- Line: 79
                        -- types: a1: table
                        return UDim2.new(0, 0, 1, -math.min(a1.sheetHeightAvailable, a1.actionsHeight))
                    end),
                ref = a2,
                onActivated = function() -- Line: 89
                end,
                selection = {Selectable = false},
                stateLayer = {affordance = StateLayerAffordance.None},
            },
            a1.children
        )

        if v2 then
            return innerSurface and ReactRoblox.createPortal(v3, innerSurface)
        end

        return v3
    end)
)