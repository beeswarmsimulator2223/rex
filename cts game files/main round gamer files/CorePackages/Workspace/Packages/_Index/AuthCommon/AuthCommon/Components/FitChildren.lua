-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.FitChildren
-- Decompile time: 5.98 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local Immutable = require(Parent.AppCommonLib).Immutable
local Symbol = require(Parent.AppCommonLib).Symbol
local u20 = {}
u20.FitAxis = {
    Width = Symbol.named("Width"),
    Height = Symbol.named("Height"),
    Both = Symbol.named("Both"),
}

function u20.wrap(a1) -- Line: 35; upvalues: Roact (val), u20 (val), Immutable (val), Cryo (val)
    local u12 = Roact.PureComponent:extend((("FitChildren(%s)"):format((tostring(a1)))))

    function u12:disconnectSignals() -- Line: 38
        for i, v in ipairs(self.signals) do
            v:Disconnect()
        end
    end

    function u12:resize() -- Line: 44; upvalues: u20 (upval)
        local props = self.props
        local fitFields = props.fitFields

        if not fitFields then
            fitFields = if not props.fitAxis then
                {Size = u20.FitAxis.Both}
            else
                {Size = props.fitAxis}
        end

        self:disconnectSignals()

        self.signals = {}
        local current = self.ref.current

        if current == nil then
            return
        end

        local UIGridStyleLayout = current:FindFirstChildWhichIsA("UIGridStyleLayout")

        if not UIGridStyleLayout then
            self:resizeFromChildren(fitFields)

            for i, v in ipairs((current:GetChildren())) do
                if v:IsA("GuiBase2d") then
                    table.insert(
                        self.signals,
                        ((v:GetPropertyChangedSignal("Size")):Connect(function()
                            -- Line: 86
                            -- upvalues: self (val), fitFields (ref)
                            self:resizeFromChildren(fitFields)
                        end))
                    )

                    table.insert(
                        self.signals,
                        ((v:GetPropertyChangedSignal("Position")):Connect(function()
                            -- Line: 90
                            -- upvalues: self (val), fitFields (ref)
                            self:resizeFromChildren(fitFields)
                        end))
                    )
                end
            end
        else
            table.insert(
                self.signals,
                ((UIGridStyleLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                    -- Line: 72
                    -- upvalues: UIGridStyleLayout (val), self (val), fitFields (ref)
                    local AbsoluteContentSize = UIGridStyleLayout.AbsoluteContentSize
                    self:applyFit(fitFields, AbsoluteContentSize.x, AbsoluteContentSize.y)
                end))
            )

            local AbsoluteContentSize = UIGridStyleLayout.AbsoluteContentSize
            local x = AbsoluteContentSize.x
            local y = AbsoluteContentSize.y

            self:applyFit(fitFields, x, y)
        end
    end

    function u12:resizeFromChildren(a2) -- Line: 99; types: self: table, a2: table
        local AbsolutePosition_2, AbsoluteSize
        local current = self.ref.current

        if current == nil then
            return
        end

        local AbsolutePosition = current.AbsolutePosition
        local v1 = 0
        local v2 = 0

        for i, v in ipairs((current:GetChildren())) do
            if v:IsA("GuiBase2d") then
                AbsoluteSize = v.AbsoluteSize
                AbsolutePosition_2 = v.AbsolutePosition
                v1 = math.max(v1, AbsolutePosition_2.x - AbsolutePosition.x + AbsoluteSize.x)
                v2 = math.max(v2, AbsolutePosition_2.y - AbsolutePosition.y + AbsoluteSize.y)
            end
        end

        self:applyFit(a2, v1, v2)
    end

    function u12:applyFit(a2, a3, a4)
        -- Line: 121
        -- upvalues: u20 (upval)
        -- types: self: table, a2: table, a3: number, a4: number
        local v1, v2, v3, v4
        local props = self.props
        local current = self.ref.current

        if current == nil then
            return
        end

        local UIPadding = current:FindFirstChildOfClass("UIPadding")
        local Size = props.Size or UDim2.new(0, 0, 0, 0)
        local Width = u20.FitAxis.Width
        local Height = u20.FitAxis.Height

        local function calculateAxis(a1, a2, a3, a4, a5, a6)
            -- Line: 133
            -- upvalues: u20 (upval), UIPadding (val)
            -- types: a3: number, a4: UDim2, a5: string, a6: string
            local v1 = true

            if a1 ~= a2 then
                v1 = a1 == u20.FitAxis.Both
            end

            if not v1 then
                return a4.Scale, a4.Offset
            end

            local v2 = 0

            if not UIPadding then
                return v2, a3
            end

            local v3 = UIPadding[a5].Scale + UIPadding[a6].Scale
            local v4 = UIPadding[a5].Offset + UIPadding[a6].Offset

            if v3 ~= 1 then
                return v2, (a3 + v4) / (1 - v3)
            end

            error("Can not apply FitChildren to a component with 100% padding width")

            return v2, nil
        end

        for k, v in pairs(a2) do
            v1, v2 = calculateAxis(v, Width, a3, Size.X, "PaddingLeft", "PaddingRight")
            v3, v4 = calculateAxis(v, Height, a4, Size.Y, "PaddingTop", "PaddingBottom")
            current[k] = (UDim2.new(v1, v2, v3, v4))
        end
    end

    function u12.init(a1) -- Line: 171; upvalues: u12 (val), Roact (upval)
        a1.signals = {}
        local forwardRef = a1.props.forwardRef
        local v1 = ("%s does not support function ref forwarding"):format((tostring(u12)))

        assert(type(forwardRef) ~= "function", v1)

        a1.ref = forwardRef or Roact.createRef()
    end

    function u12.render(a1_2) -- Line: 185; upvalues: Immutable (upval), Roact (upval), a1 (val)
        local v1 = Immutable.RemoveFromDictionary(a1_2.props, "fitAxis", "fitFields", "forwardRef")
        v1[Roact.Ref] = a1_2.ref

        return Roact.createElement(a1, v1)
    end

    function u12.didMount(a1) -- Line: 192
        a1:resize()
    end

    function u12.didUpdate(a1) -- Line: 196
        a1:resize()
    end

    function u12.willUnmount(a1) -- Line: 200
        a1:disconnectSignals()
    end

    return Roact.forwardRef(function(a1, a2) -- Line: 204; upvalues: Roact (upval), u12 (val), Cryo (upval)
        return Roact.createElement(
            u12,
            Cryo.Dictionary.join(
                a1,
                {forwardRef = a2}
            )
        )
    end)
end

u20.FitFrame = u20.wrap("Frame")
u20.FitScrollingFrame = u20.wrap("ScrollingFrame")
u20.FitTextButton = u20.wrap("TextButton")

return u20