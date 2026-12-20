-- Script path: game:GetService("ReplicatedStorage").ModuleFilter
-- Decompile time: 51.14 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ModuleOrigin = require(ReplicatedStorage:WaitForChild("ModuleOrigin"))
local u11 = {}
local u12 = {"Nation", "Era"}
local u15 = {"Nation", "Era", "Tier"}
local u19 = {
    Nation = {all = "All nations", many = "nations"},
    Era = {all = "All eras", many = "eras"},
    Tier = {all = "All tiers", many = "tiers"},
}
local UNSET = ModuleOrigin.UNSET
local eraRank = ModuleOrigin.eraRank
u11.UNSET = UNSET
u11.eraRank = ModuleOrigin.eraRank

function u11.canon(a1, a2) -- Line: 22; upvalues: UNSET (val), ModuleOrigin (val)
    if a1 ~= "Tier" then
        return ModuleOrigin.canon(a1, a2)
    end

    local v1 = tonumber(a2)

    if not v1 then
        v1 = false

        if type(a2) == "string" then
            v1 = tonumber((a2:match("%d+")))
        end
    end

    return v1 and "Tier " .. math.floor(v1) or UNSET
end

local function tierOf(a1) -- Line: 30
    return (tonumber(not (type(a1) ~= "string") and a1:match("%d+") or nil))
end

local function alphabetical(a1, a2) -- Line: 34
    local v1 = a1:lower()
    local v2 = a2:lower()

    if v1 ~= v2 then
        return v1 < v2
    end

    return a1 < a2
end

local function comparator(a1) -- Line: 42; upvalues: UNSET (val), eraRank (val)
    if a1 == "Tier" then
        return function(a1, a2) -- Line: 44; upvalues: UNSET (upval)
            if a1 == UNSET ~= (a2 == UNSET) then
                return a2 == UNSET
            end

            local v1 = tonumber(not (type(a1) ~= "string") and a1:match("%d+") or nil)
            local v2 = tonumber(not (type(a2) ~= "string") and a2:match("%d+") or nil)

            if v1 and v2 and v1 ~= v2 then
                return v1 < v2
            end

            local v3 = a1:lower()
            local v4 = a2:lower()

            if v3 ~= v4 then
                return v3 < v4
            end

            return a1 < a2
        end
    end

    if a1 ~= "Era" then
        return function(a1, a2) -- Line: 56; upvalues: UNSET (upval)
            if a1 == UNSET ~= (a2 == UNSET) then
                return a2 == UNSET
            end

            local v1 = a1:lower()
            local v2 = a2:lower()

            if v1 ~= v2 then
                return v1 < v2
            end

            return a1 < a2
        end
    end

    return function(a1, a2) -- Line: 63; upvalues: UNSET (upval), eraRank (upval)
        if a1 == UNSET ~= (a2 == UNSET) then
            return a2 == UNSET
        end

        local v1 = eraRank(a1)
        local v2 = eraRank(a2)

        if v1 and v2 then
            return v1 < v2
        end

        if not v1 and not v2 then
            local v3 = a1:lower()
            local v4 = a2:lower()

            if v3 ~= v4 then
                return v3 < v4
            end

            return a1 < a2
        end

        return v1 ~= nil
    end
end

local u33 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u34 = {}

local function fieldTables() -- Line: 84; upvalues: u15 (val)
    local v1 = {}

    for i, v in ipairs(u15) do
        v1[v] = {}
    end

    return v1
end

local function accent() -- Line: 94; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
end

local u37 = {}
u37.__index = u37
local u41 = setmetatable(
    {},
    {__mode = "k"}
)

function u11.scope(a1) -- Line: 104; upvalues: u41 (val), u12 (val), fieldTables (val), u37 (val)
    local v1 = u41[a1]

    if not v1 then
        local v2 = {
            headerW = 0.485,
            searchBox = a1,
            fields = table.clone(u12),
            picked = fieldTables(),
            sources = {},
            counts = fieldTables(),
            ordered = fieldTables(),
            listeners = {},
            widgets = {},
            metrics = {
                rowH = 20,
                boxSize = 10,
                gap = 4,
                scrollPad = 8,
                textMax = 14,
            },
        }
        u41[a1] = (setmetatable(v2, u37))
    end

    return v1
end

function u37.onChanged(a1, a2) -- Line: 125
    a1.listeners[#a1.listeners + 1] = a2
end

function u37:fire() -- Line: 129
    for i, v in ipairs(self.listeners) do
        task.spawn(v)
    end
end

function u37.hasPicks(a1) -- Line: 135
    for i, v in ipairs(a1.fields) do
        if next(a1.picked[v]) ~= nil then
            return true
        end
    end

    return false
end

function u37:matchValues(a2, a3) -- Line: 144; upvalues: UNSET (val)
    local v1, v2
    local v3, v4, v5 = a3, self, a2

    for i, v in ipairs(self.fields) do
        if v ~= v3 then
            v2 = v4.picked[v]

            if next(v2) ~= nil then
                v1 = v5[v] or UNSET

                if not v2[v1] then
                    return false
                end
            end
        end
    end

    return true
end

function u37:matches(a2, a3) -- Line: 156
    return self:matchValues({Nation = a2, Era = a3})
end

function u37.canonOf(a1, a2, a3) -- Line: 160; upvalues: u11 (val)
    return u11.canon(a2, a3)
end

function u37.matchesRaw(a1, a2, a3) -- Line: 164; upvalues: u11 (val)
    if a2 == nil and a3 == nil then
        return true
    end

    return a1:matches(u11.canon("Nation", a2), (u11.canon("Era", a3)))
end

function u37.matchesButton(a1, a2) -- Line: 172; upvalues: u11 (val)
    local Attribute
    local v1 = {}
    local v2 = false
    local v3, v4 = a1, a2

    for i, v in ipairs(a1.fields) do
        Attribute = v4:GetAttribute(v)

        if Attribute ~= nil then
            v2 = true
        end

        v1[v] = (u11.canon(v, Attribute))
    end

    if not v2 then
        return true
    end

    return v3:matchValues(v1)
end

function u37:refreshCounts() -- Line: 187; upvalues: UNSET (val)
    local v1, v2
    local v3 = self

    for i, v in ipairs(self.fields) do
        v2 = {}

        for k, i2 in pairs(v3.sources) do
            for i3, j in ipairs(i2) do
                if v3:matchValues(j, v) then
                    v1 = j[v] or UNSET
                    v2[v1] = (v2[v1] or 0) + 1
                end
            end
        end

        v3.counts[v] = v2
    end
end

local function sameList(a1, a2) -- Line: 202
    if #a1 ~= #a2 then
        return false
    end

    local v1 = #a1

    for i = 1, v1 do
        if a1[i] ~= a2[i] then
            return false
        end
    end

    return true
end

function u37:recompute() -- Line: 214; upvalues: UNSET (val), comparator (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = false
    local v9 = false
    local v10 = self

    for i, v in ipairs(self.fields) do
        v6 = {}

        for k, i2 in pairs(v10.sources) do
            for i3, j in ipairs(i2) do
                v5 = j[v] or UNSET
                v6[v5] = true
            end
        end

        v7 = {}

        for k2 in pairs(v6) do
            v7[#v7 + 1] = k2
        end

        table.sort(v7, (comparator(v)))

        v2 = v10.ordered[v]

        if #v7 == #v2 then
            v3 = #v7

            for k3 = 1, v3 do
                if v7[k3] ~= v2[k3] then
                    if true then
                        v9 = true
                    end

                    v10.ordered[v] = v7

                    for k4 in pairs(v10.picked[v]) do
                        if not v6[k4] then
                            v4 = v10.picked[v]
                            v4[k4] = nil
                            v8 = true
                        end
                    end

                    break
                end
            end

            v1 = true
        else
            v1 = false
        end

        if not v1 then
            v9 = true
        end

        v10.ordered[v] = v7

        for k5 in pairs(v10.picked[v]) do
            if not v6[k5] then
                v4 = v10.picked[v]
                v4[k5] = nil
                v8 = true
            end
        end
    end

    v10:refreshCounts()

    if v10.root then
        v10:refreshHeaders()

        if v10.openField then
            if not v9 then
                v10:refreshRowStates(v10.openField)
            else
                v10:rebuildRows(v10.openField)
            end
        end
    end

    if v8 then
        v10:fire()
    end
end

function u37:setOptions(a2, a3) -- Line: 263
    self.sources[a2] = a3
    self:recompute()
end

function u37.setOptionsFromButtons(a1, a2, a3) -- Line: 268; upvalues: u15 (val), u11 (val)
    local Attribute, v1, v2
    local v3 = {}
    local v4, v5 = a2, a1

    for i, v in ipairs(a3) do
        v2 = {}
        v1 = false

        for i2, i3 in ipairs(u15) do
            Attribute = v:GetAttribute(i3)

            if Attribute ~= nil then
                v1 = true
            end

            v2[i3] = (u11.canon(i3, Attribute))
        end

        if v1 then
            v3[#v3 + 1] = v2
        end
    end

    v5:setOptions(v4, v3)
end

function u37:headerText(a2) -- Line: 286; upvalues: u19 (val)
    local v1 = self.counts[a2] or {}
    local v2 = u19[a2] or {all = a2, many = a2}
    local v3 = 0
    local v4 = nil
    local v5 = 0

    for k in pairs(self.picked[a2]) do
        v3 = v3 + 1
        v4 = k
        v5 = v5 + (v1[k] or 0)
    end

    if v3 == 0 then
        return v2.all
    end

    if v3 == 1 then
        return (("%* (%*)"):format(v4, v5))
    end

    return (("%* %* (%*)"):format(v3, v2.many, v5))
end

function u37:refreshHeaders() -- Line: 304
    local v1

    for i, v in ipairs(self.fields) do
        v1 = self.widgets[v]

        if v1 then
            v1.header.Text = self:headerText(v)
        end
    end
end

function u37:layoutHeaders() -- Line: 313
    local v1 = #self.fields
    local v2 = (1 - (v1 - 1) * 0.030000000000000027) / v1
    self.headerW = v2

    for i, v in ipairs(self.fields) do
        v1 = self.widgets[v]

        if v1 then
            v1.xScale = (i - 1) * (v2 + 0.030000000000000027)
            v1.header.Position = UDim2.new(v1.xScale, 0, 0, 0)
            v1.header.Size = UDim2.new(v2, 0, 1, 0)

            self:layoutPopup(v)
        end
    end
end

function u37:layoutPopup(a2) -- Line: 328
    local v1 = self.widgets[a2]
    local v2 = (math.min(v1.rowCount or 1, 9)) * self.metrics.rowH

    if v1.popup.Parent == self.root then
        v1.popup.Position = UDim2.new(v1.xScale, 0, 1, 5)
        v1.popup.Size = UDim2.new(self.headerW, 0, 0, v2)

        return
    end

    local Parent = v1.popup.Parent
    local AbsolutePosition = v1.header.AbsolutePosition
    local AbsoluteSize = v1.header.AbsoluteSize
    local AbsolutePosition_2 = Parent.AbsolutePosition
    v1.popup.Position = UDim2.fromOffset(math.round(AbsolutePosition.X - AbsolutePosition_2.X), (math.round(AbsolutePosition.Y - AbsolutePosition_2.Y + AbsoluteSize.Y + 5)))
    v1.popup.Size = UDim2.fromOffset(math.round(AbsoluteSize.X), v2)
end

function u37:setOpen(a2) -- Line: 343; upvalues: ReplicatedStorage (val)
    local THEME, Value, header, v1
    self.openField = a2
    local v2, v3 = self, a2

    for i, v in ipairs(self.fields) do
        v1 = v2.widgets[v]

        if v1 then
            v1.popup.Visible = v == v3
            header = v1.header

            if v ~= v3 then
                Value = Color3.new(1, 1, 1)
            else
                THEME = ReplicatedStorage:FindFirstChild("THEME")
                Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
                    or Color3.new(1, 1, 1)
            end

            header.TextColor3 = Value
        end
    end

    if v2.backdrop then
        v2.backdrop.Visible = v3 ~= nil
    end

    if v3 then
        v2:rebuildRows(v3)
    end
end

function u37:refreshRowStates(a2) -- Line: 360; upvalues: u34 (val), ReplicatedStorage (val)
    local THEME, THEME_2, Value, Value_2, Value_3, box, count, label, v1, v2, v3
    local v4 = self.widgets[a2]
    local v5 = next(self.picked[a2]) == nil
    local v6 = self.counts[a2]
    local v7 = 0

    for k, v in pairs(v6) do
        v7 = v7 + v
    end

    local v8, v9 = self, a2

    for k2, i in pairs(v4.rows) do
        v1 = not (k2 ~= u34) and v5 or v8.picked[v9][k2] == true
        box = i.box

        if not v1 then
            Value = Color3.fromRGB(20, 20, 20)
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
                or Color3.fromRGB(20, 20, 20)
        end

        box.BackgroundColor3 = Value
        v3 = if not v1 then 0.25 else 0
        i.box.BackgroundTransparency = v3
        label = i.label

        if not v1 then
            Value_2 = Color3.new(1, 1, 1)
        else
            THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
            Value_2 = THEME_2 and THEME_2.Value or Color3.fromRGB(189, 203, 255)
                or Color3.new(1, 1, 1)
        end

        label.TextColor3 = Value_2
        v2 = not (k2 ~= u34) and v7 or v6[k2] or 0
        i.count.Text = ("(%*)"):format(v2)
        count = i.count

        if not v1 then
            Value_3 = Color3.fromRGB(165, 165, 165)
        else
            v2 = ReplicatedStorage:FindFirstChild("THEME")
            Value_3 = v2 and v2.Value or Color3.fromRGB(189, 203, 255)
                or Color3.fromRGB(165, 165, 165)
        end

        count.TextColor3 = Value_3
    end
end

function u37:toggle(a2, a3) -- Line: 381
    local v1

    if not self.picked[a2][a3] then
        v1 = self.picked[a2]
        v1[a3] = true
    else
        v1 = self.picked[a2]
        v1[a3] = nil
    end

    self:refreshCounts()
    self:refreshHeaders()
    self:refreshRowStates(a2)
    self:fire()
end

function u37:clearField(a2) -- Line: 394
    local v1 = next(self.picked[a2]) ~= nil
    self:setOpen(nil)

    if not v1 then
        return
    end

    table.clear(self.picked[a2])
    self:refreshCounts()
    self:refreshHeaders()
    self:refreshRowStates(a2)
    self:fire()
end

function u37:rebuildRows(a2) -- Line: 408; upvalues: u33 (val), u34 (val), u19 (val)
    local u3 = self.widgets[a2]
    local metrics = self.metrics
    local CanvasPosition = u3.popup.CanvasPosition

    for i, v in ipairs(u3.popup:GetChildren()) do
        if v:IsA("GuiButton") then
            v:Destroy()
        end
    end

    table.clear(u3.rows)

    local u26 = 0

    local function addRow(a1, a2, a3) -- Line: 422; upvalues: u26 (ref), u3 (val), metrics (val), u33 (upval)
        u26 = u26 + 1
        local TextButton = Instance.new("TextButton")
        TextButton.Name = a2
        TextButton.Text = ""
        TextButton.AutoButtonColor = true
        TextButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        TextButton.BackgroundTransparency = 0.35
        TextButton.BorderSizePixel = 0
        TextButton.ZIndex = u3.popup.ZIndex + 1
        TextButton.LayoutOrder = u26
        TextButton.Size = UDim2.new(1, -metrics.scrollPad, 0, metrics.rowH)
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.25, 0)
        UICorner.Parent = TextButton
        local Frame = Instance.new("Frame")
        Frame.Name = "Box"
        Frame.AnchorPoint = Vector2.new(0, 0.5)
        Frame.Position = UDim2.new(0, metrics.gap, 0.5, 0)
        Frame.Size = UDim2.new(0, metrics.boxSize, 0, metrics.boxSize)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = u3.popup.ZIndex + 2
        Frame.Parent = TextButton
        local UICorner_2 = Instance.new("UICorner")
        UICorner_2.CornerRadius = UDim.new(0, 3)
        UICorner_2.Parent = Frame
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.new(1, 1, 1)
        UIStroke.Transparency = 0.6
        UIStroke.Thickness = 1
        UIStroke.Parent = Frame
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Label"
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = UDim2.new(0, metrics.gap * 2 + metrics.boxSize, 0, 0)
        TextLabel.Size = UDim2.new(0.74, -(metrics.gap * 3 + metrics.boxSize), 1, 0)
        TextLabel.FontFace = u33
        TextLabel.TextScaled = true
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.Text = a2
        TextLabel.ZIndex = u3.popup.ZIndex + 2
        TextLabel.Parent = TextButton
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint.MinTextSize = 6
        UITextSizeConstraint.MaxTextSize = metrics.textMax
        UITextSizeConstraint.Parent = TextLabel
        local TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "Count"
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.AnchorPoint = Vector2.new(1, 0)
        TextLabel_2.Position = UDim2.new(1, -metrics.gap, 0, 0)
        TextLabel_2.Size = UDim2.new(0.26, -metrics.gap, 1, 0)
        TextLabel_2.FontFace = u33
        TextLabel_2.TextScaled = true
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Right
        TextLabel_2.Text = ""
        TextLabel_2.ZIndex = u3.popup.ZIndex + 2
        TextLabel_2.Parent = TextButton
        local UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint_2.MinTextSize = 6
        UITextSizeConstraint_2.MaxTextSize = metrics.textMax
        UITextSizeConstraint_2.Parent = TextLabel_2

        TextButton.MouseButton1Click:Connect(a3)

        TextButton.Parent = u3.popup
        u3.rows[a1] = {box = Frame, label = TextLabel, count = TextLabel_2}
    end

    addRow(
        u34,
        u19[a2] and u19[a2].all or a2,
        function() -- Line: 501; upvalues: self (val), a2 (val)
            self:clearField(a2)
        end
    )

    for i2, i3 in ipairs(self.ordered[a2]) do
        addRow(
            i3,
            i3,
            function() -- Line: 505; upvalues: self (val), a2 (val), i3 (val)
                self:toggle(a2, i3)
            end
        )
    end

    u3.rowCount = u26
    self:layoutPopup(a2)
    self:refreshRowStates(a2)

    if 0 < CanvasPosition.Y then
        task.defer(function() -- Line: 514; upvalues: u3 (val), CanvasPosition (val)
            if u3.popup.Parent then
                u3.popup.CanvasPosition = CanvasPosition
            end
        end)
    end
end

function u37:applyMetrics() -- Line: 522
    local v1
    local Y = self.root.AbsoluteSize.Y

    if Y <= 0 then
        return
    end

    local metrics = self.metrics
    metrics.rowH = math.max(12, (math.round(Y * 0.95)))
    metrics.boxSize = math.max(6, (math.round(Y * 0.4)))
    metrics.gap = math.max(3, (math.round(Y * 0.14)))
    metrics.scrollPad = math.max(6, (math.round(Y * 0.22)))
    metrics.textMax = math.clamp(math.round(Y * 0.45), 8, 22)

    for i, v in ipairs(self.fields) do
        v1 = self.widgets[v]

        if v1 then
            v1.headerConstraint.MaxTextSize = metrics.textMax
            v1.popup.ScrollBarThickness = math.max(4, (math.round(Y * 0.12)))
        end
    end

    if self.openField then
        self:rebuildRows(self.openField)
    end
end

function u37:buildField(a2, a3, a4, a5) -- Line: 547; upvalues: u33 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a2
    TextButton.AutoButtonColor = true
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    TextButton.BackgroundTransparency = 0.5
    TextButton.BorderSizePixel = 0
    TextButton.FontFace = u33
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextScaled = true
    TextButton.TextXAlignment = Enum.TextXAlignment.Left
    TextButton.TextTruncate = Enum.TextTruncate.AtEnd
    TextButton.Text = self:headerText(a2)
    TextButton.ZIndex = a5 + 2
    TextButton.Position = UDim2.new(a3, 0, 0, 0)
    TextButton.Size = UDim2.new(self.headerW, 0, 1, 0)
    TextButton.Parent = self.root
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0.25, 0)
    UICorner.Parent = TextButton
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 6)
    UIPadding.PaddingRight = UDim.new(0.16, 0)
    UIPadding.PaddingTop = UDim.new(0.1, 0)
    UIPadding.PaddingBottom = UDim.new(0.1, 0)
    UIPadding.Parent = TextButton
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MinTextSize = 6
    UITextSizeConstraint.MaxTextSize = 14
    UITextSizeConstraint.Parent = TextButton
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Chevron"
    TextLabel.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel.Position = UDim2.new(1, 0, 0.5, 0)
    TextLabel.Size = UDim2.new(0.16, 0, 0.6, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u33
    TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel.TextScaled = true
    TextLabel.Text = "^"
    TextLabel.ZIndex = a5 + 2
    TextLabel.Parent = TextButton
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = a2 .. "Options"
    ScrollingFrame.Active = true
    ScrollingFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    ScrollingFrame.BackgroundTransparency = 0.5
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.ClipsDescendants = true
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    ScrollingFrame.ScrollBarThickness = 5
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    ScrollingFrame.Position = UDim2.new(a3, 0, 1, 5)
    ScrollingFrame.Size = UDim2.new(self.headerW, 0, 0, 0)
    ScrollingFrame.Visible = false
    ScrollingFrame.ZIndex = a5 + 3
    ScrollingFrame.Parent = a4 or self.root
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0, 6)
    UICorner_2.Parent = ScrollingFrame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 0)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = ScrollingFrame

    TextButton.MouseButton1Click:Connect(function() -- Line: 620; upvalues: self (val), a2 (val)
        if self.openField == a2 then
            self:setOpen(nil)
            return
        end

        self:setOpen(a2)
    end)

    self.widgets[a2] = {
        rowCount = 0,
        header = TextButton,
        popup = ScrollingFrame,
        headerConstraint = UITextSizeConstraint,
        xScale = a3,
        rows = {},
    }
end

function u37.mount(a1, a2) -- Line: 638
    local v1 = a2 or {}

    if not a1.root then
        local searchBox = a1.searchBox
        local v2 = searchBox:FindFirstAncestorWhichIsA("ScreenGui")

        if not v2 then
            return
        end

        local v3 = v1.zBase or 28
        local popupHost = v1.popupHost
        local u17 = v1.rootParent or searchBox
        local Frame = Instance.new("Frame")
        Frame.Name = "NationEraFilter"
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.ZIndex = v3 + 2
        local position = v1.position or UDim2.new(0, 0, 2.95, 0)
        Frame.Position = position
        local size = v1.size or UDim2.new(1.5, 0, 1, 0)
        Frame.Size = size
        Frame.Parent = u17
        a1.root = Frame

        if u17 ~= searchBox then
            local u52 = v1.gap or 8
            local u54 = v1.widen or 0

            local function reposition()
                -- Line: 665
                -- upvalues: searchBox (val), u17 (val), Frame (val), u54 (val), u52 (val)
                local AbsolutePosition = searchBox.AbsolutePosition
                local AbsoluteSize = searchBox.AbsoluteSize
                local AbsolutePosition_2 = u17.AbsolutePosition
                Frame.Position = UDim2.fromOffset(math.round(AbsolutePosition.X - AbsolutePosition_2.X - u54), (math.round(AbsolutePosition.Y - AbsolutePosition_2.Y + AbsoluteSize.Y + u52)))
                Frame.Size = UDim2.fromOffset(math.round(AbsoluteSize.X + u54), (math.round(AbsoluteSize.Y)))
            end

            ;(searchBox:GetPropertyChangedSignal("AbsolutePosition")):Connect(reposition)
            ;(searchBox:GetPropertyChangedSignal("AbsoluteSize")):Connect(reposition)
            ;(u17:GetPropertyChangedSignal("AbsolutePosition")):Connect(reposition)
            reposition()
        end

        local TextButton = Instance.new("TextButton")
        TextButton.Name = "NationEraFilterBackdrop"
        TextButton.Text = ""
        TextButton.AutoButtonColor = false
        TextButton.BackgroundTransparency = 1
        TextButton.BorderSizePixel = 0
        TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
        TextButton.Position = UDim2.fromScale(0.5, 0.5)
        TextButton.Size = UDim2.fromScale(2, 2)
        TextButton.ZIndex = v3
        TextButton.Visible = false
        TextButton.Parent = popupHost or v2
        a1.backdrop = TextButton

        TextButton.MouseButton1Click:Connect(function() -- Line: 693; upvalues: a1 (val)
            a1:setOpen(nil)
        end)

        a1.popupHost = popupHost
        a1.zBase = v3

        for i, v in ipairs(a1.fields) do
            a1:buildField(v, 0, popupHost, v3)
        end

        a1:layoutHeaders()

        ;(Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 704; upvalues: a1 (val)
            a1:applyMetrics()
        end)

        a1:applyMetrics()
        a1:refreshHeaders()
    end

    if v1.panel and not a1.panel then
        a1.panel = v1.panel
        local equipFrames = v1.equipFrames or {}
        a1.equipFrames = equipFrames

        local function refreshVisible() -- Line: 714; upvalues: a1 (val)
            local v1 = #a1.equipFrames == 0

            for i, v in ipairs(a1.equipFrames) do
                if v.Visible then
                    v1 = true
                    break
                end
            end

            local v2 = v1 and a1.panel.Position.Y.Scale <= 0.25
            a1.root.Visible = v2

            if not v2 and a1.openField then
                a1:setOpen(nil)
            end
        end

        ;(a1.panel:GetPropertyChangedSignal("Position")):Connect(refreshVisible)

        for i2, i3 in ipairs(a1.equipFrames) do
            (i3:GetPropertyChangedSignal("Visible")):Connect(refreshVisible)
        end

        refreshVisible()
    end
end

function u37.setFields(a1, a2) -- Line: 737
    local v1
    local v2 = #a2 == #a1.fields

    for i, v in ipairs(a2) do
        if a1.fields[i] ~= v then
            v2 = false
        end
    end

    if v2 then
        return
    end

    v2 = {}

    for i2, i3 in ipairs(a2) do
        v2[i3] = true
    end

    if a1.root then
        a1:setOpen(nil)
    end

    local v3, v4 = a2, a1

    for i4, j in ipairs(a1.fields) do
        if not v2[j] then
            v1 = v4.widgets[j]

            if v1 then
                v1.header:Destroy()
                v1.popup:Destroy()

                v4.widgets[j] = nil
            end

            table.clear(v4.picked[j])
        end
    end

    v4.fields = table.clone(v3)

    if v4.root then
        local popupHost, zBase

        for i5, k in ipairs(v4.fields) do
            if not v4.widgets[k] then
                popupHost = v4.popupHost
                zBase = v4.zBase

                v4:buildField(k, 0, popupHost, zBase or 28)
            end
        end

        v4:layoutHeaders()
        v4:applyMetrics()
    end

    v4:recompute()
    v4:fire()
end

u11.DEFAULT_FIELDS = u12

return u11