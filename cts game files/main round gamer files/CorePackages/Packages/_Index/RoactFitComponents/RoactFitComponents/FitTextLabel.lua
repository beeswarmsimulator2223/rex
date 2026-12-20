-- Script path: game:GetService("CorePackages").Packages._Index.RoactFitComponents.RoactFitComponents.FitTextLabel
-- Decompile time: 8.06 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local success, err = pcall(function() -- Line: 8
    return game:GetEngineFeature("TextBoundsRoundUp")
end)
local u14 = success and err
local TextService = game:GetService("TextService")

local function getTextHeight(a1, a2, a3, a4) -- Line: 16; upvalues: u14 (ref), TextService (val)
    if u14 then
        return TextService:GetTextSize(a1, a2, a3, (Vector2.new(a4, 10000))).Y
    end

    return TextService:GetTextSize(a1, a2, a3, (Vector2.new(a4, 10000))).Y + 2
end

local function getTextWidth(a1, a2, a3) -- Line: 24; upvalues: u14 (ref), TextService (val)
    if u14 then
        return TextService:GetTextSize(a1, a2, a3, (Vector2.new(10000, 10000))).X
    end

    return TextService:GetTextSize(a1, a2, a3, (Vector2.new(10000, 10000))).X + 2
end

local function getFontTextBoundsAsync(a1, a2, a3, a4) -- Line: 32; upvalues: TextService (val)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = a1
    GetTextBoundsParams.Font = a3
    GetTextBoundsParams.Size = a2
    GetTextBoundsParams.Width = a4
    local success, err = pcall(function() -- Line: 39; upvalues: TextService (upval), GetTextBoundsParams (val)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)

    GetTextBoundsParams:Destroy()

    if success and typeof(err) == "Vector2" then
        return err
    end

    return nil
end

local u23 = {FitToText = {}}
local u29 = Roact.PureComponent:extend("FitTextLabel")
u29.defaultProps = {
    Text = "Label",
    TextSize = 12,
    TextWrapped = true,
    maximumWidth = (1 / 0),
    Font = Enum.Font.SourceSans,
}

function u29.init(a1) -- Line: 66; upvalues: Roact (val)
    a1.measurementId = 0
    a1.mounted = false

    if Roact.Ref ~= "ref" then
        local v1 = a1.props[Roact.Ref] or Roact.createRef()
        a1.frameRef = v1
    else
        local forwardedRef = a1.props.forwardedRef or Roact.createRef()
        a1.frameRef = forwardedRef
    end

    function a1.onResize() -- Line: 76; upvalues: a1 (val)
        if not a1.frameRef.current then
            return
        end

        if typeof(a1.props.Font) == "Font" then
            a1:__resizeForFont(a1.frameRef.current)
            return
        end

        a1.measurementId = a1.measurementId + 1
        a1.frameRef.current.Size = a1:__getSize(a1.frameRef.current)
    end
end

function u29.render(a1) -- Line: 90; upvalues: Roact (val)
    return Roact.createElement(if not a1.props.onActivated then "TextLabel" else "TextButton", a1:__getFilteredProps())
end

function u29.didMount(a1) -- Line: 95
    a1.mounted = true
    a1.onResize()
end

function u29.didUpdate(a1) -- Line: 100
    a1.onResize()
end

function u29.willUnmount(a1) -- Line: 104
    a1.mounted = false
    a1.measurementId = a1.measurementId + 1
end

function u29:__getFilteredProps() -- Line: 109; upvalues: Cryo (val), Roact (val)
    local width_2 = not (typeof(self.props.width) ~= "UDim") and self.props.width
        or UDim.new(0, 0)
    local v1 = {
        width = Cryo.None,
        maximumWidth = Cryo.None,
        onActivated = Cryo.None,
        forwardedRef = Cryo.None,
        Size = UDim2.new(width_2, UDim.new(0, 0)),
    }
    v1[Roact.Ref] = self.frameRef
    local Children = Roact.Children
    local join = Cryo.Dictionary.join
    local v2 = self.props[Roact.Children] or {}
    local v3 = {}
    local v4 = false

    if self.props.maximumWidth < (1 / 0) then
        v4 = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(self.props.maximumWidth, (1 / 0))}
        )
    end

    v3.sizeConstraint = v4
    v1[Children] = (join(v2, v3))
    v1[Roact.Event.Activated] = self.props.onActivated

    v1[Roact.Change.AbsoluteSize] = function(a1) -- Line: 131; upvalues: self (val), Roact (upval)
        if self.props[Roact.Change.AbsoluteSize] then
            self.props[Roact.Change.AbsoluteSize](a1)
        end

        self.onResize()
    end

    if typeof(self.props.Font) == "Font" then
        v1.Font = Cryo.None
        v1.FontFace = self.props.Font
    end

    return Cryo.Dictionary.join(self.props, v1)
end

function u29:__resizeForFont(a2) -- Line: 147; upvalues: u23 (val), getFontTextBoundsAsync (val)
    self.measurementId = self.measurementId + 1
    local measurementId = self.measurementId
    local Text = self.props.Text
    local TextSize = self.props.TextSize
    local Font = self.props.Font
    local maximumWidth = self.props.maximumWidth
    local width = self.props.width
    local X = a2.AbsoluteSize.X
    local u24 = math.max(maximumWidth < (1 / 0) and maximumWidth or 0, X)

    task.spawn(function()
        -- Line: 158
        -- upvalues: width (ref), u23 (upval), getFontTextBoundsAsync (upval), Text (val), TextSize (val), Font (val)
        -- upvalues: maximumWidth (val), self (val), measurementId (val), u24 (val)
        local v1

        if width == u23.FitToText then
            v1 = getFontTextBoundsAsync(Text, TextSize, Font, 10000)
            width = UDim.new(0, v1 and math.min(math.ceil(v1.X), maximumWidth) or 0)
        end

        if self.mounted and self.measurementId == measurementId then
            v1 = getFontTextBoundsAsync(Text, TextSize, Font, u24)
            local v2 = v1 and math.ceil(v1.Y) or TextSize

            if self.mounted
                and self.measurementId == measurementId
                and self.frameRef.current then
                self.frameRef.current.Size = UDim2.new(width, UDim.new(0, v2))
            end
        end
    end)
end

function u29:__getSize(a2) -- Line: 179; upvalues: u23 (val), getTextWidth (val), getTextHeight (val)
    local maximumWidth = self.props.maximumWidth
    local width = self.props.width

    if width == u23.FitToText then
        width = UDim.new(0, (math.min(getTextWidth(self.props.Text, self.props.TextSize, self.props.Font), maximumWidth)))
    end

    return UDim2.new(width, UDim.new(0, (getTextHeight(self.props.Text, self.props.TextSize, self.props.Font, (math.max(maximumWidth < (1 / 0) and maximumWidth or 0, a2.AbsoluteSize.X))))))
end

local v1 = if Roact.Ref ~= "ref" then
    u29
else
    Roact.forwardRef(function(a1, a2) -- Line: 200; upvalues: Roact (val), u29 (val), Cryo (val)
        return Roact.createElement(
            u29,
            Cryo.Dictionary.join(
                a1,
                {forwardedRef = a2}
            )
        )
    end)
v1.Width = u23

return v1