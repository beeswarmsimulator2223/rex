-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.ResponsiveBaseRow
-- Decompile time: 12.50 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Object = require(Parent.LuauPolyfill).Object
local ResponsiveLayoutContext = require(Parent_2.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Parent_2.ResponsiveLayoutConfigReader)
local u26 = Roact.PureComponent:extend("ResponsiveBaseRow")

local function multilineScrollingValidator(a1) -- Line: 16
    if a1.multiLine and a1.scrollable then
        return false, "multiLine can't be scrollable"
    end

    return true
end

local strictInterface = t.strictInterface
local v1 = {
    kind = t.optional(t.string),
    layoutOrder = t.optional(t.integer),
    zIndex = t.optional(t.number),
    scrollable = t.optional(t.boolean),
    clipsDescendants = t.optional(t.boolean),
    selectable = t.optional(t.boolean),
    pages = t.optional(t.numberPositive),
    multiLine = t.optional(t.boolean),
    lines = t.optional(t.intersection(t.integer, t.numberMin(0))),
    paddingTopLines = t.optional(t.intersection(t.integer, t.numberMin(0))),
    relativeHeight = t.optional(t.UDim),
    scrollingFrameRef = t.optional(t.table),
}
v1[Roact.Children] = (t.optional(t.table))
v1.gridBasicRowRef = t.optional(t.union(t.table, t.callback))
u26.validateProps = strictInterface(v1)
u26.defaultProps = {
    kind = "default",
    scrollable = false,
    selectable = false,
    clipsDescendants = true,
    multiLine = false,
}

function u26:renderChildrenWithPadding(a2, a3) -- Line: 64; upvalues: Object (val), Roact (val)
    local v1 = self.props.lines or 1
    local v2 = self.props.paddingTopLines or 0
    local assign = Object.assign
    local v3 = {}
    local createElement = Roact.createElement
    local v4 = {PaddingLeft = UDim.new(0, a2), PaddingRight = UDim.new(0, a2)}
    v4.PaddingTop = if not self.props.multiLine then
        nil
    else
        if not (v2 > 0) then
            nil
        else
            if not (v1 > 0) then nil else UDim.new(v2 / v1, v2 / v1 * a3)
    v3._uiblox_grid_padding_ = createElement("UIPadding", v4)

    return assign(v3, self.props[Roact.Children])
end

function u26:renderChildrenMultiline(a2, a3, a4, a5) -- Line: 80; upvalues: Object (val), Roact (val)
    local v1 = self.props.lines or 1

    if self.props.paddingTopLines then
        v1 = v1 - self.props.paddingTopLines
    end

    v1 = math.max(v1, 1)

    return Object.assign(
        {
            _uiblox_grid_layout_ = Roact.createElement(
                "UIGridLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirectionMaxCells = a2,
                    CellSize = UDim2.new(1 / a2, math.floor((1 - a2) / a2 * a4), 1 / v1, (math.floor((1 - v1) / v1 * a5))),
                    CellPadding = UDim2.fromOffset(a4, a5),
                }
            ),
        },
        self:renderChildrenWithPadding(a3, a5)
    )
end

function u26:renderChildren(a2, a3, a4, a5) -- Line: 102; upvalues: Object (val), Roact (val)
    local v1 = Object.assign(
        {
            _uiblox_grid_layout_ = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a4),
                }
            ),
        },
        self:renderChildrenWithPadding(a3, a5)
    )

    if not a2 then
        return v1
    end

    local v2 = self.props.pages or 1
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
    }
    v4.CanvasSize = UDim2.new(v2, (v2 - 1) * (a4 - 2 * a3), 1, 0)
    v4.AutomaticCanvasSize = self.props.pages and Enum.AutomaticSize.None
        or Enum.AutomaticSize.X
    v4.Selectable = self.props.selectable
    v4.ClipsDescendants = self.props.clipsDescendants
    v4[Roact.Ref] = self.props.scrollingFrameRef
    v3.ResponsiveRowScroller = createElement_2("ScrollingFrame", v4, v1)

    return v3
end

local function applyUDim(a1, a2) -- Line: 136
    return a1.Scale * a2 + a1.Offset
end

function u26:getSize(a2, a3, a4, a5, a6) -- Line: 141
    if a2 == nil then
        return UDim2.fromScale(1, 0)
    end

    local v1 = a2.Scale / a6
    local v2 = a2.Scale * ((a3 - 2 * a5) / a6 - a3) + a2.Offset

    if self.props.multiLine and self.props.lines then
        if self.props.lines == 0 then
            return UDim2.fromScale(1, 0)
        end

        v1 = v1 * self.props.lines
        v2 = v2 * self.props.lines
        v2 = v2 + (self.props.lines - 1) * a4
    end

    return UDim2.new(1, 0, v1, v2)
end

function u26.render(a1)
    -- Line: 165
    -- upvalues: multilineScrollingValidator (val), Roact (val), ResponsiveLayoutContext (val), Object (val)
    -- upvalues: ResponsiveLayoutConfigReader (val)
    assert((multilineScrollingValidator(a1.props)))

    local relativeHeight = a1.props.relativeHeight
    local scrollable = a1.props.scrollable
    local multiLine = a1.props.multiLine
    local u19 = if not a1.props.layoutOrder then
        "ResponsiveRow"
    else
        string.format("ResponsiveRow%02d", a1.props.layoutOrder)

    return (Roact.createElement(
        ResponsiveLayoutContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 174
                -- upvalues: Object (upval), a1 (val), scrollable (val), multiLine (val), relativeHeight (ref)
                -- upvalues: ResponsiveLayoutConfigReader (upval), Roact (upval), ResponsiveLayoutContext (upval)
                -- upvalues: u19 (val)
                local v1
                local assign = Object.assign
                local v2 = {subPixelOffset = 0}
                local kind = a1.props.kind or Object.None
                v2.kind = kind
                v2.scrollable = scrollable
                v2.pages = a1.props.pages or 1
                v2.multiLine = multiLine
                v2.relativeHeight = relativeHeight
                local v3 = assign(
                    {},
                    a1_2,
                    v2
                )

                if not relativeHeight then
                    relativeHeight = ResponsiveLayoutConfigReader.getValue(v3, "relativeHeight")
                    v3.relativeHeight = relativeHeight
                end

                local v4 = ResponsiveLayoutConfigReader.getValue(v3, "width")
                local v5 = ResponsiveLayoutConfigReader.getValue(v3, "gutter") or 0
                v2 = ResponsiveLayoutConfigReader.getValue(v3, "verticalGutter") or v5
                local v6 = ResponsiveLayoutConfigReader.getValue(v3, "margin") or 0
                local v7 = ResponsiveLayoutConfigReader.getValue(v3, "columns") or 1
                local lines = relativeHeight and (if not multiLine then true else a1.props.lines)
                local v8 = a1:getSize(relativeHeight, v5, v2, v6, v7)
                local createElement = Roact.createElement
                local Provider = ResponsiveLayoutContext.Provider
                local v9 = {}
                local createElement_2 = Roact.createElement
                local v10 = {Size = v8, SizeConstraint = Enum.SizeConstraint.RelativeXX}
                v10.AutomaticSize = if not lines then
                    Enum.AutomaticSize.Y
                else
                    Enum.AutomaticSize.None
                v10.BackgroundTransparency = 1
                v10.LayoutOrder = a1.props.layoutOrder
                v10.ZIndex = a1.props.zIndex
                v10[Roact.Ref] = a1.props.gridBasicRowRef
                local assign_2 = Object.assign
                local v11 = {}

                if not v4 then
                    v1 = nil
                else
                    local v12
                    local createElement_3 = Roact.createElement
                    local v13 = {}
                    local new = Vector2.new

                    if not relativeHeight then
                        v12 = (1 / 0)
                    else
                        local Y = v8.Y
                        v12 = Y.Scale * v4 + Y.Offset
                    end

                    v13.MaxSize = new(v4, v12)
                    v1 = createElement_3("UISizeConstraint", v13)
                end

                v11._uiblox_grid_maxwidth_ = v1
                v9[u19] = (createElement_2("Frame", v10, assign_2(v11, if not multiLine then a1:renderChildren(scrollable, v6, v5, v2) else a1:renderChildrenMultiline(v7, v6, v5, v2))))

                return createElement(
                    Provider,
                    {value = v3},
                    v9
                )
            end,
        }
    ))
end

return Roact.forwardRef(function(a1, a2) -- Line: 230; upvalues: Roact (val), u26 (val), Object (val)
    return Roact.createElement(
        u26,
        Object.assign(
            {},
            a1,
            {gridBasicRowRef = a2}
        )
    )
end)