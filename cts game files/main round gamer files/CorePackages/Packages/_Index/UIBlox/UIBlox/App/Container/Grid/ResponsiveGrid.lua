-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.Grid.ResponsiveGrid
-- Decompile time: 4.61 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactUtils = require(Parent_2.ReactUtils)
local useProperties = ReactUtils.useProperties
local usePropertiesDeferred = ReactUtils.usePropertiesDeferred
local UIBloxConfig = require(Parent.UIBloxConfig)
local ResponsiveRow = require(Parent.Core.Layout.Responsive.ResponsiveRow)
local useResponsiveLayout = require(Parent.Core.Layout.Responsive.useResponsiveLayout)

local function useCellAbsoluteHeight(a1, a2)
    -- Line: 60
    -- upvalues: useResponsiveLayout (val), React (val)
    -- types: a1: userdata?, a2: string?
    local u6 = useResponsiveLayout("columns", a2) or 1
    local u11 = useResponsiveLayout("gutter", a2) or 0
    local u16 = useResponsiveLayout("verticalGutter", a2) or u11
    local u21 = useResponsiveLayout("margin", a2) or 0
    local v1 = useResponsiveLayout("relativeHeight", a2)
    local u26 = a1 or v1

    return React.useCallback(
        function(a1) -- Line: 69; upvalues: u26 (val), u21 (val), u11 (val), u6 (val), u16 (val); types: a1: number
            if u26 then
                return (math.max(((a1 - 2 * u21 + u11) / u6 - u11) * u26.Scale + u26.Offset, 0))
                    + u16
            end

            return nil
        end,
        {u6, u11, u16, u21, u26}
    )
end

local v1 = NumberRange.new(0, 0)
local u36 = if not UIBloxConfig.responsiveGridDisplayLinesNonNil then nil else v1

return React.forwardRef(function(a1, a2)
    -- Line: 83
    -- upvalues: React (val), u36 (val), useCellAbsoluteHeight (val), usePropertiesDeferred (val), useProperties (val)
    -- upvalues: ResponsiveRow (val)
    -- types: a1: table
    local v1, u6 = React.useState(u36)
    local u10 = useCellAbsoluteHeight(a1.relativeHeight, a1.kind)
    local useCallback = React.useCallback
    local v2 = {u10, a1.absoluteWindowTop, a1.absoluteWindowHeight, u6}
    local v3 = useCallback(
        function(a1_2, a2) -- Line: 87; upvalues: a1 (val), u10 (val), u6 (val), u36 (upval)
            if a1.absoluteWindowTop and a1.absoluteWindowHeight then
                local v1 = u10(a2.X)

                if v1 and v1 > 0 then
                    local v2 = math.floor((math.max(a1.absoluteWindowTop - a1_2.Y, 0)) / v1)
                        + 1
                    return u6(NumberRange.new(v2, v2 + (math.ceil((math.max(a1.absoluteWindowHeight, 0)) / v1) + 1) - 1))
                end
            end

            return u6(u36)
        end,
        v2
    )
    v2 = (if not a1.enableDeferredRefPropEvents then useProperties else usePropertiesDeferred)(
        a2,
        v3,
        {"AbsolutePosition", "AbsoluteSize"}
    )
    local createElement = React.createElement
    local v4 = {scrollable = false, multiLine = true, kind = a1.kind, layoutOrder = a1.layoutOrder}
    v4.displayLines = if not a1.absoluteWindowTop then
        nil
    else
        if not a1.absoluteWindowHeight then nil else v1
    v4.relativeHeight = a1.relativeHeight
    v4.data = a1.data
    v4.getItem = a1.getItem
    v4.getItemCount = a1.getItemCount
    v4.renderItem = a1.renderItem
    v4.keyExtractor = a1.keyExtractor
    v4.getCellColspan = a1.getCellColspan
    v4.getCellRowspan = a1.getCellRowspan
    v4.getCellOrder = a1.getCellOrder
    v4.ref = v2

    return createElement(ResponsiveRow, v4)
end)