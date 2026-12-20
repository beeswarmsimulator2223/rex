-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.FitTextLabel
-- Decompile time: 3.10 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)
local Immutable = require(Parent.AppCommonLib).Immutable
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local FitChildren = require(AuthCommon.Components.FitChildren)
local v1 = Roact.PureComponent:extend("FitTextLabel")
v1.defaultProps = {fitAxis = FitChildren.FitAxis.Height}

function v1.init(a1) -- Line: 22; upvalues: FitChildren (val), GetTextSize (val)
    function a1.onRef(a1_2) -- Line: 23; upvalues: a1 (val)
        a1.ref = a1_2
    end

    function a1.resize(a1_2) -- Line: 27; upvalues: a1 (val), FitChildren (upval), GetTextSize (upval)
        local v1
        local fitAxis = a1.props.fitAxis
        local maxWidth = a1.props.maxWidth

        if fitAxis ~= FitChildren.FitAxis.Width and fitAxis ~= FitChildren.FitAxis.Both then
            a1:setState({
                width = a1_2.Size.Width,
                height = UDim.new(0, GetTextSize(a1_2.Text, a1_2.TextSize, a1_2.FontFace, Vector2.new(a1_2.AbsoluteSize.X, 10000)).Y),
            })
            return
        end

        local v2 = UDim.new(0, GetTextSize(a1_2.Text, a1_2.TextSize, a1_2.FontFace, Vector2.new(10000, 10000)).X)

        if maxWidth == nil or not (maxWidth < v2.Offset) then
            v1 = not (fitAxis ~= FitChildren.FitAxis.Both)
                and UDim.new(0, a1_2.TextSize)
                or a1_2.Size.Height
        else
            v2 = UDim.new(0, maxWidth)
            v1 = UDim.new(0, GetTextSize(a1_2.Text, a1_2.TextSize, a1_2.FontFace, Vector2.new(v2.Offset, 10000)).Y)
        end

        a1:setState({width = v2, height = v1})
    end

    a1:setState({})
end

function v1.render(a1) -- Line: 74; upvalues: FitChildren (val), Immutable (val), Roact (val), normalizeFontFace (val)
    local fitAxis = a1.props.fitAxis or FitChildren.FitAxis.Height
    local v1 = Immutable.RemoveFromDictionary(a1.props, "fitAxis", "maxWidth", "Font", "FontFace")
    local width = a1.state.width
    local height = a1.state.height

    if width and height then
        v1 = Immutable.JoinDictionaries(
            v1,
            {Size = UDim2.new(width, height)}
        )
    end

    local createElement = Roact.createElement
    local JoinDictionaries_2 = Immutable.JoinDictionaries
    local v2 = {
        FontFace = if a1.props.FontFace then
            normalizeFontFace(a1.props.FontFace or a1.props.Font)
        else
            if not a1.props.Font then
                nil
            else
                normalizeFontFace(a1.props.FontFace or a1.props.Font),
    }
    local v3 = {}
    v3[Roact.Ref] = a1.onRef
    v3[Roact.Change.Text] = a1.resize
    v3[Roact.Change.TextSize] = a1.resize
    local AbsoluteSize = Roact.Change.AbsoluteSize
    v3[AbsoluteSize] = not (fitAxis ~= FitChildren.FitAxis.Height) and a1.resize or nil
    v3[Roact.Change.FontFace] = a1.resize

    return createElement("TextLabel", JoinDictionaries_2(v1, v2, v3))
end

function v1.didMount(a1) -- Line: 101
    a1.resize(a1.ref)
end

return v1