-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Bar.ControllerBar
-- Decompile time: 8.58 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ControllerBarHint = require(script.Parent.ControllerBarHint)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local ControllerBarHintInternalPadding = require(script.Parent.BarConstants).ControllerBarHintInternalPadding
local DefaultKeyLabelSize = require(Parent.Menu.MenuConstants).DefaultKeyLabelSize
local u49 = Roact.PureComponent:extend("ControllerBar")
local v1 = t.strictInterface({keyCode = t.enum(Enum.KeyCode), text = t.string})
u49.validateProps = t.strictInterface({leftHint = v1, rightHints = t.optional(t.map(t.number, v1))})

function u49.init(a1) -- Line: 47
    a1.state = {controllerBarWidth = 0}
end

function u49.calculateHintRatios(a1, a2)
    -- Line: 57
    -- upvalues: Cryo (val), GetTextSize (val), DefaultKeyLabelSize (val), ControllerBarHintInternalPadding (val)
    local v1 = 84
    local v2 = ""
    local v3 = {}
    local v4 = 0
    local v5 = Cryo.List.join(
        {a1},
        a2 or {}
    )

    for i, v in ipairs(v5) do
        v3[v.text] = GetTextSize(v.text, 17, Enum.Font.ArialBold, Vector2.new(10000, 10000)).X
        v4 = v4 + v3[v.text]
        v1 = v1 + DefaultKeyLabelSize + ControllerBarHintInternalPadding
        v2 = v2 .. v.text
    end

    for k, i2 in pairs(v3) do
        v3[k] = i2 / v4
    end

    v1 = v1 + math.max(#v5 - 2, 0) * 40

    return v3, v1, v2
end

function u49.getDerivedStateFromProps(a1) -- Line: 93; upvalues: u49 (val)
    local v1, v2, v3 = u49.calculateHintRatios(a1.leftHint, a1.rightHints)
    return {hintRatios = v1, requiredSpace = v2, hintStringsConcat = v3}
end

function u49:calculateHintSize(a2, a3) -- Line: 104; upvalues: GetTextSize (val), GetFontFromFontStyle (val)
    local v1 = a2 - self.state.requiredSpace
    local v2 = a3.Header2.RelativeSize * a3.BaseSize
    local v3 = a3.Header2.RelativeMinSize * a3.BaseSize
    local X = GetTextSize(self.state.hintStringsConcat, v3, GetFontFromFontStyle(a3.Header2), Vector2.new(10000, 10000)).X

    if X <= v1 then
        local X_2 = GetTextSize(self.state.hintStringsConcat, v2, GetFontFromFontStyle(a3.Header2), Vector2.new(10000, 10000)).X
        local v4 = (v2 - v3) / (X_2 - X)
        local v5 = v2 - v4 * X_2

        return nil, (math.clamp(v1 * v4 + v5, v3, v2))
    end

    local v6 = {}

    for k, v in pairs(self.state.hintRatios) do
        v6[k] = v * v1
    end

    return v6
end

function u49.render(a1) -- Line: 143; upvalues: withStyle (val), Cryo (val), Roact (val), ControllerBarHint (val)
    return withStyle(function(a1_2)
        -- Line: 144
        -- upvalues: a1 (val), Cryo (upval), Roact (upval), ControllerBarHint (upval)
        local Theme = a1_2.Theme
        local u9, u10 = a1:calculateHintSize(a1.state.controllerBarWidth, a1_2.Font)

        local function makeHint(a1, a2)
            -- Line: 149
            -- upvalues: Cryo (upval), u10 (val), u9 (val), Roact (upval), ControllerBarHint (upval)
            local join = Cryo.Dictionary.join
            local v1 = {key = "Hint" .. tostring(a2), hintTextSize = u10}
            v1.maxWidth = u9 and u9[a1.text] or nil

            return Roact.createElement(ControllerBarHint, (join(a1, v1)))
        end

        local v1 = nil

        if a1.props.rightHints then
            v1 = Roact.createFragment(Cryo.List.map(a1.props.rightHints, makeHint))
        end

        local createElement = Roact.createElement
        local v2 = {
            BorderSizePixel = 0,
            BackgroundTransparency = Theme.BackgroundUIContrast.Transparency,
            BackgroundColor3 = Theme.BackgroundUIContrast.Color,
            Size = UDim2.new(1, 0, 0, 72),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
        }

        v2[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 172; upvalues: a1 (upval)
            a1:setState({controllerBarWidth = a1_2.AbsoluteSize.X})
        end

        v2[Roact.Event.AncestryChanged] = function(a1_2) -- Line: 177; upvalues: a1 (upval)
            a1:setState({controllerBarWidth = a1_2.AbsoluteSize.X})
        end

        return createElement(
            "Frame",
            v2,
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
                ),
                LeftFrame = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(0.5, 1)},
                    {
                        Roact.createElement(
                            "UIListLayout",
                            {
                                key = "Layout",
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, 40),
                            }
                        ),
                        makeHint(a1.props.leftHint, "Left"),
                    }
                ),
                RightFrame = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.5, 1),
                        Position = UDim2.fromScale(1, 0),
                        AnchorPoint = Vector2.new(1, 0),
                    },
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, 40),
                            }
                        ),
                        RightHints = v1,
                    }
                ),
            }
        )
    end)
end

return u49