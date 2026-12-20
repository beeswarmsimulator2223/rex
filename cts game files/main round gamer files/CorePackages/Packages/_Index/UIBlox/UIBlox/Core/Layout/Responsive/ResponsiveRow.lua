-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.ResponsiveRow
-- Decompile time: 15.24 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent.Parent.Parent
local Parent = Parent_3.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Array = LuauPolyfill.Array
local UIBloxConfig = require(Parent_3.UIBloxConfig)
local ResponsiveLayoutContext = require(Parent_2.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Parent_2.ResponsiveLayoutConfigReader)
local ResponsiveBaseRow = require(Parent_2.ResponsiveBaseRow)
local ResponsiveCell = require(Parent_2.ResponsiveCell)
local u36 = Roact.PureComponent:extend("ResponsiveRow")
u36.validateProps = t.strictInterface({
    kind = t.optional(t.string),
    layoutOrder = t.optional(t.integer),
    zIndex = t.optional(t.number),
    scrollable = t.optional(t.boolean),
    clipsDescendants = t.optional(t.boolean),
    selectable = t.optional(t.boolean),
    multiLine = t.optional(t.boolean),
    displayLines = t.optional(t.NumberRange),
    relativeHeight = t.optional(t.UDim),
    data = t.optional(t.any),
    getItem = t.optional(t.callback),
    getItemCount = t.optional(t.callback),
    renderItem = t.optional(t.callback),
    keyExtractor = t.optional(t.callback),
    getCellColspan = t.optional(t.callback),
    getCellRowspan = t.optional(t.callback),
    getCellOrder = t.optional(t.callback),
    scrollingFrameRef = t.optional(t.table),
    forwardedRef = t.optional(t.union(t.table, t.callback)),
})
u36.defaultProps = {
    kind = "default",
    multiLine = false,
    data = {},
    getItem = function(a1, a2, a3) -- Line: 78
        if type(a1) == "table" then
            return a1[a2]
        end

        return nil
    end,
    renderItem = function(a1, a2) -- Line: 85
        return a1
    end,
    getCellColspan = function(a1, a2) -- Line: 88
        return nil
    end,
    getCellRowspan = function(a1, a2) -- Line: 91
        return nil
    end,
    getCellOrder = function(a1, a2) -- Line: 94
        return nil
    end,
}

local function countItems(a1, a2) -- Line: 99; upvalues: u36 (val)
    if a1.getItemCount then
        return a1.getItemCount(a1.data, a2)
    end

    if a1.getItem == u36.defaultProps.getItem then
        return #a1.data
    end

    local columns = a2.columns

    for i = 1, columns do
        if a1.getItem(a1.data, i, a2) == nil then
            return i - 1
        end
    end

    return a2.columns
end

local function resolveCellProp(a1, a2, a3, a4) -- Line: 114
    if a1 then
        local v1 = a1(a2, a3)

        if v1 ~= nil then
            local v2 = type(v1)

            if v2 ~= table then
                return v1
            else
                v2 = a3.breakpoint or "default"

                if v1[v2] ~= nil then
                    return v1[v2]
                end

                if v1.default ~= nil then
                    return v1.default
                end
            end
        end
    end

    return a4
end

local function addPaddingCells(a1, a2) -- Line: 133; upvalues: Array (val), Object (val)
    local u2 = {}

    local function shouldSkip(a1) -- Line: 135; upvalues: a2 (val), u2 (val)
        local v1 = math.floor(a1 / a2.columns)
        return u2[string.format("%d,%d", a1 - v1 * a2.columns, v1)]
    end

    local function setSkip(a1, a2_2, a3) -- Line: 140; upvalues: a2 (val), u2 (val)
        local v1
        local v2 = math.floor(a1 / a2.columns)
        local v3 = a1 - v2 * a2.columns
        local v4 = v3 + a2_2 - 1

        for i = v3, v4 do
            v1 = v2 + a3 - 1

            for j = v2, v1 do
                u2[(string.format("%d,%d", i, j))] = true
            end
        end
    end

    return Array.reduce(
        a1,
        function(a1, a2_2) -- Line: 149; upvalues: a2 (val), u2 (val), setSkip (val), Object (upval)
            local v1, v2

            while true do
                v1 = #a1
                v2 = math.floor(v1 / a2.columns)

                if not u2[string.format("%d,%d", v1 - v2 * a2.columns, v2)] then
                    break
                end

                table.insert(
                    a1,
                    {order = #a1 + 1}
                )
            end

            if 1 < a2_2.colspan or 1 < a2_2.rowspan then
                setSkip(#a1, a2_2.colspan, a2_2.rowspan)
            end

            table.insert(
                a1,
                (Object.assign(
                    {},
                    a2_2,
                    {order = #a1 + 1}
                ))
            )

            return a1
        end,
        {}
    )
end

local function formatCellKey(a1, a2) -- Line: 169
    return string.format("ResponsiveRowCell%0" .. (math.floor((math.log10(a2)) + 1)) .. "d", a1)
end

function filterDisplayedCells(a1, a2, a3) -- Line: 175; upvalues: Array (val), Object (val)
    local u7 = (a3.Min - 1) * a2.columns + 1
    local u10 = a3.Max * a2.columns
    local v1 = Array.filter(
        a1,
        function(a1, a2) -- Line: 179; upvalues: u7 (val), u10 (val)
            local v1 = false

            if u7 <= a2 then
                v1 = a2 <= u10
            end

            return v1
        end
    )
    local u21 = (a3.Max - a3.Min + 1) * a2.columns

    return Array.map(
        v1,
        function(a1, a2) -- Line: 184; upvalues: Object (upval), u21 (val)
            local assign = Object.assign
            local v1 = {}
            local v2 = (a1.order - 1) % u21 + 1
            v1.key = string.format("ResponsiveRowCell%0" .. (math.floor((math.log10(u21)) + 1)) .. "d", v2)

            return assign(
                {},
                a1,
                v1
            )
        end
    )
end

function u36.init(a1) -- Line: 193
    a1.itemCache = {}
end

function u36:renderChildren(a2)
    -- Line: 197
    -- upvalues: countItems (val), Array (val), addPaddingCells (val), UIBloxConfig (val), Roact (val)
    -- upvalues: ResponsiveCell (val)
    local default, default_2, default_3, getCellColspan, getCellOrder, getCellRowspan, v1, v2, v3, v4, v5, v6
    local u333 = {}
    local v7 = {}
    local v8 = 1
    local v9 = 1
    local v10 = countItems(self.props, a2)

    for i = 1, v10 do
        v6 = self.props.getItem(self.props.data, i, a2)
        v1 = nil
        v2 = nil

        if self.props.keyExtractor then
            v1 = self.props.keyExtractor(v6, i, a2)
        end

        if v1 and self.itemCache[v1] then
            v2 = self.itemCache[v1]
        end

        if not v2 then
            v2 = self.props.renderItem(v6, a2)
        end

        if v1 then
            v7[v1] = v2
        end

        v3 = {}
        getCellColspan = self.props.getCellColspan

        if not getCellColspan then
            default = 1
        else
            v4 = getCellColspan(v6, a2)

            if v4 == nil then
                default = 1
            else
                v5 = type(v4)

                if v5 ~= table then
                    default = v4
                else
                    v5 = a2.breakpoint or "default"
                    default = if v4[v5] == nil then
                        if v4.default == nil then 1 else v4.default
                    else
                        v4[v5]
                end
            end
        end

        v3.colspan = default
        getCellRowspan = self.props.getCellRowspan

        if not getCellRowspan then
            default_2 = 1
        else
            v4 = getCellRowspan(v6, a2)

            if v4 == nil then
                default_2 = 1
            else
                v5 = type(v4)

                if v5 ~= table then
                    default_2 = v4
                else
                    v5 = a2.breakpoint or "default"
                    default_2 = if v4[v5] == nil then
                        if v4.default == nil then 1 else v4.default
                    else
                        v4[v5]
                end
            end
        end

        v3.rowspan = default_2
        getCellOrder = self.props.getCellOrder

        if not getCellOrder then
            default_3 = i
        else
            v4 = getCellOrder(v6, a2)

            if v4 == nil then
                default_3 = i
            else
                v5 = type(v4)

                if v5 ~= table then
                    default_3 = v4
                else
                    v5 = a2.breakpoint or "default"
                    default_3 = if v4[v5] == nil then
                        if v4.default == nil then i else v4.default
                    else
                        v4[v5]
                end
            end
        end

        v3.order = default_3
        v3.cell = v2

        table.insert(u333, v3)
    end

    self.itemCache = v7

    if self.props.multiLine then
        Array.sort(
            u333,
            function(a1, a2) -- Line: 227
                return a1.order - a2.order
            end
        )

        u333 = addPaddingCells(u333, a2)
        v8 = math.ceil(#u333 / a2.columns)

        if self.props.displayLines then
            u333 = filterDisplayedCells(u333, a2, self.props.displayLines)
        end
    elseif self.props.scrollable then
        v9 = (Array.reduce(
            u333,
            function(a1, a2) -- Line: 237
                return a1 + a2.colspan
            end,
            0
        ))
            / a2.columns
    end

    if UIBloxConfig.setZIndexOnGridCells then
        v10 = #u333

        for j = 1, v10 do
            u333[j].zIndex = #u333 + 2 - j
        end
    end

    local v11 = u333

    return (Array.map(
        v11,
        function(a1, a2) -- Line: 250; upvalues: Roact (upval), ResponsiveCell (upval), u333 (ref)
            local createElement = Roact.createElement
            local v1 = ResponsiveCell
            local v2 = {}
            local key = a1.key
                or string.format("ResponsiveRowCell%0" .. (math.floor((math.log10(#u333)) + 1)) .. "d", a2)
            v2.key = key
            v2.colspan = a1.colspan
            v2.rowspan = a1.rowspan
            v2.order = a1.order
            v2.zIndex = a1.zIndex

            return createElement(
                v1,
                v2,
                {ResponsiveItem = a1.cell}
            )
        end
    )), v9, v8
end

function u36.render(a1)
    -- Line: 265
    -- upvalues: Roact (val), ResponsiveLayoutContext (val), Object (val), ResponsiveLayoutConfigReader (val)
    -- upvalues: ResponsiveBaseRow (val)
    return Roact.createElement(
        ResponsiveLayoutContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 267
                -- upvalues: Object (upval), a1 (val), ResponsiveLayoutConfigReader (upval), Roact (upval)
                -- upvalues: ResponsiveBaseRow (upval)
                local v1, v2
                local assign = Object.assign
                local v3 = {}
                local kind = a1.props.kind or Object.None
                v3.kind = kind
                local v4 = assign(
                    {},
                    a1_2,
                    v3
                )
                v1, v2, v3 = a1:renderChildren({
                    breakpoint = v4.breakpoint,
                    kind = v4.kind,
                    width = ResponsiveLayoutConfigReader.getValue(v4, "width") or 1,
                    columns = ResponsiveLayoutConfigReader.getValue(v4, "columns") or 1,
                    margin = ResponsiveLayoutConfigReader.getValue(v4, "margin") or 1,
                    gutter = ResponsiveLayoutConfigReader.getValue(v4, "gutter") or 1,
                    verticalGutter = ResponsiveLayoutConfigReader.getValue(v4, "verticalGutter"),
                })
                local createElement = Roact.createElement
                local v5 = ResponsiveBaseRow
                local v6 = {
                    kind = a1.props.kind,
                    layoutOrder = a1.props.layoutOrder,
                    zIndex = a1.props.zIndex,
                    scrollable = a1.props.scrollable,
                    clipsDescendants = a1.props.clipsDescendants,
                    selectable = a1.props.selectable,
                    pages = v2,
                    multiLine = a1.props.multiLine,
                    lines = v3,
                }
                v6.paddingTopLines = if not a1.props.multiLine
                    or not a1.props.displayLines then
                    nil
                else
                    math.max(a1.props.displayLines.Min - 1, 0)
                v6.relativeHeight = a1.props.relativeHeight
                v6.scrollingFrameRef = a1.props.scrollingFrameRef
                v6[Roact.Ref] = a1.props.forwardedRef

                return createElement(v5, v6, v1)
            end,
        }
    )
end

return Roact.forwardRef(function(a1, a2) -- Line: 302; upvalues: Roact (val), u36 (val), Object (val)
    return Roact.createElement(
        u36,
        Object.assign(
            {},
            a1,
            {forwardedRef = a2}
        )
    )
end)