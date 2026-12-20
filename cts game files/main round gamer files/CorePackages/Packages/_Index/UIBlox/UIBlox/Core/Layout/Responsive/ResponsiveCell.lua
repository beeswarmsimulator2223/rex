-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Responsive.ResponsiveCell
-- Decompile time: 6.77 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Object = (require(Parent.LuauPolyfill)).Object
local ResponsiveLayoutContext = require(Parent_2.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Parent_2.ResponsiveLayoutConfigReader)
local u26 = Roact.PureComponent:extend("ResponsiveCell")
local interface = t.interface
local v1 = {
    layoutOrder = t.optional(t.integer),
    zIndex = t.optional(t.integer),
    colspan = t.optional(t.union(t.integer, t.table)),
    rowspan = t.optional(t.union(t.integer, t.table)),
    order = t.optional(t.union(t.integer, t.table)),
}
v1[Roact.Children] = (t.optional(t.table))
v1.gridCellRef = t.optional(t.union(t.table, t.callback))
u26.validateProps = interface(v1)

local function findProp(a1, a2, a3) -- Line: 35
    if a3 == nil then
        a3 = "default"
    end

    if a1[a2 .. "_" .. a3] ~= nil then
        return a1[a2 .. "_" .. a3]
    end

    if a1[a2] == nil then
        return nil
    end

    if type(a1[a2]) ~= "table" then
        return a1[a2]
    end

    if a1[a2][a3] ~= nil then
        return a1[a2][a3]
    end

    return a1[a2].default
end

function u26:getColspan(a2) -- Line: 56; upvalues: findProp (val)
    local v1 = findProp(self.props, "colspan", a2)

    if v1 ~= nil then
        return v1
    end

    return 1
end

function u26:getRowspan(a2) -- Line: 61; upvalues: findProp (val)
    local v1 = findProp(self.props, "rowspan", a2)

    if v1 ~= nil then
        return v1
    end

    return 1
end

function u26:getOrder(a2) -- Line: 66; upvalues: findProp (val)
    if self.props.layoutOrder then
        return self.props.layoutOrder
    end

    return (findProp(self.props, "order", a2))
end

local function round(a1, a2) -- Line: 75
    local v1 = math.floor(a1)
    a2.subPixelOffset = a2.subPixelOffset + (a1 - v1)
    local v2 = math.floor(a2.subPixelOffset + 0.5)
    a2.subPixelOffset = a2.subPixelOffset - v2

    return v1 + v2
end

function u26.getSize(a1, a2, a3, a4) -- Line: 84; upvalues: ResponsiveLayoutConfigReader (val)
    local v1 = ResponsiveLayoutConfigReader.getValue(a4, "gutter") or 0

    if a4.multiLine then
        return UDim2.new(a2, (a2 - 1) * v1, a3, (a3 - 1) * (ResponsiveLayoutConfigReader.getValue(a4, "verticalGutter") or v1))
    end

    local v2 = ResponsiveLayoutConfigReader.getValue(a4, "columns") or 1

    if a4.scrollable then
        v2 = v2 * math.max(a4.pages, 1)
    end

    local new_2 = UDim2.new
    local v3 = a2 / v2
    local v4 = (a2 / v2 - 1) * v1
    local v5 = math.floor(v4)
    a4.subPixelOffset = a4.subPixelOffset + (v4 - v5)
    local v6 = math.floor(a4.subPixelOffset + 0.5)
    a4.subPixelOffset = a4.subPixelOffset - v6

    return new_2(v3, v5 + v6, 1, 0)
end

function u26.render(a1) -- Line: 103; upvalues: Roact (val), ResponsiveLayoutContext (val)
    return Roact.createElement(
        ResponsiveLayoutContext.Consumer,
        {
            render = function(a1_2) -- Line: 105; upvalues: a1 (val), Roact (upval)
                local v1 = a1:getColspan(a1_2.breakpoint)
                local v2 = if not a1_2.multiLine then 1 else a1:getRowspan(a1_2.breakpoint)

                if v1 > 0 and v2 > 0 then
                    local v3 = a1:getOrder(a1_2.breakpoint)
                    local v4 = if not v3 then
                        "ResponsiveCell"
                    else
                        string.format("ResponsiveCell%02d", v3)
                    local multiLine = a1_2.multiLine

                    if multiLine then
                        multiLine = true

                        if not (v1 > 1) then
                            multiLine = v2 > 1
                        end
                    end

                    local createElement = Roact.createElement
                    local v5 = {
                        Name = if not multiLine then v4 else nil,
                        Size = a1:getSize(v1, v2, a1_2),
                        AutomaticSize = if not a1_2.relativeHeight then
                            Enum.AutomaticSize.Y
                        else
                            Enum.AutomaticSize.None,
                        BackgroundTransparency = 1,
                        LayoutOrder = v3,
                        ZIndex = a1.props.zIndex,
                    }
                    v5[Roact.Ref] = a1.props.gridCellRef
                    local v6 = createElement("Frame", v5, a1.props[Roact.Children])

                    if multiLine then
                        return Roact.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, Name = v4, LayoutOrder = v3},
                            {ResponsiveCellInner = v6}
                        )
                    end

                    return v6
                end

                return nil
            end,
        }
    )
end

return Roact.forwardRef(function(a1, a2) -- Line: 141; upvalues: Roact (val), u26 (val), Object (val)
    return Roact.createElement(
        u26,
        Object.assign(
            {},
            a1,
            {gridCellRef = a2}
        )
    )
end)