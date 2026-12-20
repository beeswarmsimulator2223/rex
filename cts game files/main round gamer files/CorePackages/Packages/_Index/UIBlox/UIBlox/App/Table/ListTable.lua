-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Table.ListTable
-- Decompile time: 3.98 ms

local Parent = script.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local t = require(Parent_2.t)
local Roact = require(Parent_2.Roact)
local withStyle = require(Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("ListTable")
v1.validateProps = t.strictInterface({
    layoutOrder = t.optional(t.integer),
    size = t.optional(t.UDim2),
    showDividers = t.optional(t.boolean),
    dividerStartOffset = t.optional(t.number),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    automaticSize = t.optional(t.enum(Enum.AutomaticSize)),
    cells = t.array(t.table),
})
v1.defaultProps = {showDividers = true, dividerStartOffset = 24}

function v1.render(a1) -- Line: 49; upvalues: withStyle (val), Roact (val)
    return withStyle(function(a1_2) -- Line: 50; upvalues: a1 (val), Roact (upval)
        local createElement_3, showDividers, v1, v2, v3, v4, v5
        local size = a1.props.size
        local automaticSize = a1.props.automaticSize

        if not size then
            size = if not automaticSize then
                UDim2.fromScale(1, 1)
            else
                if automaticSize ~= Enum.AutomaticSize.X then
                    if automaticSize ~= Enum.AutomaticSize.Y then
                        if automaticSize ~= Enum.AutomaticSize.XY then
                            UDim2.fromScale(1, 1)
                        else
                            UDim2.fromScale(0, 0)
                    else
                        UDim2.fromScale(1, 0)
                else
                    UDim2.fromScale(0, 1)
        end

        local v6 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
        }
        local cells = a1.props.cells

        for i, v in ipairs(cells) do
            v2 = "Cell " .. i
            showDividers = a1.props.showDividers and i < #cells
            createElement_3 = Roact.createElement
            v3 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = i,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            v4 = {Content = v}
            v5 = showDividers
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 100,
                        Size = UDim2.new(1, -a1.props.dividerStartOffset, 0, 1),
                        Position = UDim2.new(0, a1.props.dividerStartOffset, 1, -1),
                        BackgroundColor3 = v1.Theme.Divider.Color,
                        BackgroundTransparency = v1.Theme.Divider.Transparency,
                    }
                )
                or nil
            v4.Divider = v5
            v6[v2] = (createElement_3("Frame", v3, v4))
        end

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = a1.props.layoutOrder,
                Size = size,
                AutomaticSize = automaticSize,
                AnchorPoint = a1.props.anchorPoint,
                Position = a1.props.position,
            },
            v6
        )
    end)
end

return v1