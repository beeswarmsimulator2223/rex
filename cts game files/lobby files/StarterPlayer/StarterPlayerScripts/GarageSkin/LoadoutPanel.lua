-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.LoadoutPanel
-- Decompile time: 43.08 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local u25 = {"stats", "xray", "xray_show_all", "xray_hide_all", "xray_src", "ammoheader", "SliderContainer"}
local u33 = {"xray", "xray_show_all", "xray_hide_all", "xray_src"}
local u38 = {
    stats = "overview",
    xray = "xray",
    xray_show_all = "xray",
    xray_hide_all = "xray",
    xray_src = "xray",
}
local u39 = {}
u39.__index = u39

local function make(a1, a2) -- Line: 27
    local v1 = Instance.new(a1)

    for i, j in a2 do
        if i ~= "Parent" then
            v1[i] = j
        end
    end

    if a2.Parent then
        v1.Parent = a2.Parent
    end

    return v1
end

local function round(a1) -- Line: 40
    return (math.floor(a1 + 0.5))
end

local function api() -- Line: 44
    local loadoutpresets = shared.loadoutpresets
    return type(loadoutpresets) == "table"
        and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
        or nil
end

local function within(a1, a2) -- Line: 49
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function shown(a1) -- Line: 54
    local Parent = a1

    while Parent do
        if Parent:IsA("LayerCollector") then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    local Enabled = false

    if Parent ~= nil then
        Enabled = Parent.Enabled
    end

    return Enabled
end

function u39.new(a1) -- Line: 65; upvalues: u39 (val), Skin (val)
    local v1 = setmetatable(
        {},
        u39
    )
    v1.card = a1
    v1.skin = Skin.new()
    v1.heads = {}
    v1.rows = {}
    v1.hovered = {}
    v1.conns = {}
    v1.sig = ""
    v1.gate = false
    v1.active = false
    v1.alive = true
    v1.inset = 0
    v1.chipSize = 30

    v1:build()
    v1:bind()

    return v1
end

function u39.label(a1, a2) -- Line: 84
    a2.BackgroundTransparency = 1
    a2.BorderSizePixel = 0
    a2.TextStrokeTransparency = 1
    local TextTruncate = a2.TextTruncate or Enum.TextTruncate.AtEnd
    a2.TextTruncate = TextTruncate
    a2.ZIndex = a2.ZIndex or 6
    local TextLabel = Instance.new("TextLabel")

    for i, j in a2 do
        if i ~= "Parent" then
            TextLabel[i] = j
        end
    end

    if a2.Parent then
        TextLabel.Parent = a2.Parent
    end

    return TextLabel
end

function u39:build() -- Line: 93; upvalues: Theme (val), u25 (val), u38 (val), u33 (val)
    local v1, v2
    local card = self.card
    local basic_p = card:FindFirstChild("basic_p")
    local v3 = {
        Name = "SkinLoadoutTab",
        Text = "LOADOUT",
        TextScaled = true,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Visible = false,
        FontFace = Theme.bold,
        TextColor3 = Theme.hint,
        BackgroundColor3 = Theme.tile,
        ZIndex = basic_p and basic_p.ZIndex or 2,
        Parent = card,
    }
    local v4 = Instance.new("TextButton")

    for i, j in v3 do
        if i ~= "Parent" then
            v4[i] = j
        end
    end

    if v3.Parent then
        v4.Parent = v3.Parent
    end

    self.tab = v4
    self.skin:fit(self.tab, 0.5)

    local UICorner = basic_p and basic_p:FindFirstChildOfClass("UICorner")

    if UICorner then
        v4 = UICorner:Clone()
        v4.Parent = self.tab
    end

    self.line = self.skin:underline(self.tab, false)
    v3 = {
        Name = "SkinLoadoutPage",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        Visible = false,
        ZIndex = 3,
        ScrollBarImageColor3 = Theme.hint,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        ElasticBehavior = Enum.ElasticBehavior.Never,
        Parent = card,
    }
    v4 = Instance.new("ScrollingFrame")

    for k, n in v3 do
        if k ~= "Parent" then
            v4[k] = n
        end
    end

    if v3.Parent then
        v4.Parent = v3.Parent
    end

    self.page = v4
    v3 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
        Parent = self.page,
    }
    v4 = Instance.new("UIListLayout")

    for m, i5 in v3 do
        if m ~= "Parent" then
            v4[m] = i5
        end
    end

    if v3.Parent then
        v4.Parent = v3.Parent
    end

    self.flow = v4
    v3 = {
        Name = "create",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 4,
        BackgroundColor3 = Theme.second,
        Parent = self.page,
    }
    v4 = Instance.new("TextButton")

    for i6, i7 in v3 do
        if i6 ~= "Parent" then
            v4[i6] = i7
        end
    end

    if v3.Parent then
        v4.Parent = v3.Parent
    end

    self.create = v4
    self.glyph = self:label({
        Name = "glyph",
        Text = "+",
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromScale(1, 1),
        Parent = self.create,
    })

    for i8, i9 in u25 do
        v2 = card:FindFirstChild(i9)

        if v2 then
            self.skin:map(
                v2,
                "Visible",
                function(a1) -- Line: 160; upvalues: self (val), u38 (upval), i9 (val), card (val)
                    if self.active then
                        return false
                    end

                    local Attribute = u38[i9] and card:GetAttribute("skin_page")

                    if Attribute then
                        return Attribute == u38[i9]
                    end

                    return a1
                end
            )
        end
    end

    for i10, i11 in u33 do
        v1 = card:FindFirstChild(i11)

        if v1 then
            self.skin:offset(
                v1,
                "Position",
                function() -- Line: 175; upvalues: self (val)
                    return 0 < self.inset and UDim2.fromOffset(0, self.inset) or nil
                end
            )
        end
    end

    local stats = card:FindFirstChild("stats")

    if stats then
        self.skin:offset(
            stats,
            "Position",
            function() -- Line: 182; upvalues: self (val), stats (val)
                return 0 < self.inset
                    and UDim2.fromOffset(0, self.inset * (1 - stats.AnchorPoint.Y))
                    or nil
            end
        )

        self.skin:offset(
            stats,
            "Size",
            function() -- Line: 185; upvalues: self (val)
                return 0 < self.inset and UDim2.fromOffset(0, -self.inset) or nil
            end
        )
    end

    local xray = card:FindFirstChild("xray")

    if xray then
        self.skin:offset(
            xray,
            "Size",
            function() -- Line: 191; upvalues: self (val)
                return 0 < self.inset and UDim2.fromOffset(0, -self.inset) or nil
            end
        )
    end
end

function u39:hover(a2, a3) -- Line: 197; upvalues: Theme (val)
    table.insert(
        self.conns,
        (a2.MouseEnter:Connect(function() -- Line: 198; upvalues: a3 (val), a2 (val), Theme (upval), self (val)
            if a3() then
                a2.BackgroundColor3 = Theme.raised
                self.hovered[a2] = a3
            end
        end))
    )

    table.insert(
        self.conns,
        (a2.MouseLeave:Connect(function() -- Line: 204; upvalues: self (val), a2 (val), a3 (val), Theme (upval)
            self.hovered[a2] = nil

            if a3() then
                a2.BackgroundColor3 = Theme.tile
            end
        end))
    )
end

function u39:unhover() -- Line: 212; upvalues: UserInputService (val), GuiService (val), shown (val), Theme (val)
    local AbsolutePosition_2, AbsoluteSize, v1

    if next(self.hovered) == nil then
        return
    end

    local v2 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
    local v3 = shown(self.page)

    if v3 then
        local page = self.page
        local AbsolutePosition = page.AbsolutePosition
        local AbsoluteSize_2 = page.AbsoluteSize
        v3 = false

        if AbsolutePosition.X <= v2.X then
            v3 = false

            if v2.X <= AbsolutePosition.X + AbsoluteSize_2.X then
                v3 = false

                if AbsolutePosition.Y <= v2.Y then
                    v3 = v2.Y <= AbsolutePosition.Y + AbsoluteSize_2.Y
                end
            end
        end
    end

    local v4 = nil
    local v5 = nil
    local v6 = self

    for i, j in self.hovered, v4, v5 do
        if not v3 or not shown(i) then
            v6.hovered[i] = nil

            if j() then
                i.BackgroundColor3 = Theme.tile
            end
        else
            AbsolutePosition_2 = i.AbsolutePosition
            AbsoluteSize = i.AbsoluteSize
            v1 = false

            if AbsolutePosition_2.X <= v2.X then
                v1 = false

                if v2.X <= AbsolutePosition_2.X + AbsoluteSize.X then
                    v1 = false

                    if AbsolutePosition_2.Y <= v2.Y then
                        v1 = v2.Y <= AbsolutePosition_2.Y + AbsoluteSize.Y
                    end
                end
            end

            if not v1 then
                v6.hovered[i] = nil

                if j() then
                    i.BackgroundColor3 = Theme.tile
                end
            end
        end
    end
end

function u39:head(a2) -- Line: 228; upvalues: Theme (val)
    local v1 = self.heads[a2]

    if v1 then
        return v1
    end

    local v2 = {
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 4,
        Name = "loadout" .. a2,
        BackgroundColor3 = Theme.tile,
        Parent = self.page,
    }
    local v3 = Instance.new("TextButton")

    for i, j in v2 do
        if i ~= "Parent" then
            v3[i] = j
        end
    end

    if v2.Parent then
        v3.Parent = v2.Parent
    end

    v2 = self:label({
        Name = "id",
        BackgroundTransparency = 0,
        ZIndex = 5,
        Text = tostring(a2),
        FontFace = Theme.bold,
        TextTruncate = Enum.TextTruncate.None,
        Parent = v3,
    })
    v2.BorderSizePixel = 0
    local v4 = {
        Name = "preview",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 5,
        Parent = v3,
    }
    local v5 = Instance.new("Frame")

    for k, n in v4 do
        if k ~= "Parent" then
            v5[k] = n
        end
    end

    if v4.Parent then
        v5.Parent = v4.Parent
    end

    v4 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
        Parent = v5,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for m, i5 in v4 do
        if m ~= "Parent" then
            UIListLayout[m] = i5
        end
    end

    if v4.Parent then
        UIListLayout.Parent = v4.Parent
    end

    local v6 = {
        Name = "remove",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 6,
        BackgroundColor3 = Theme.danger,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Parent = v3,
    }
    v4 = Instance.new("TextButton")

    for i6, i7 in v6 do
        if i6 ~= "Parent" then
            v4[i6] = i7
        end
    end

    if v6.Parent then
        v4.Parent = v6.Parent
    end

    v6 = {
        Name = "icon",
        BackgroundTransparency = 1,
        Image = "rbxassetid://4483361337",
        ZIndex = 7,
        ImageColor3 = Theme.text,
        ScaleType = Enum.ScaleType.Fit,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.55),
        Parent = v4,
    }
    local ImageLabel = Instance.new("ImageLabel")

    for i8, i9 in v6 do
        if i8 ~= "Parent" then
            ImageLabel[i8] = i9
        end
    end

    if v6.Parent then
        ImageLabel.Parent = v6.Parent
    end

    v1 = {
        button = v3,
        badge = v2,
        strip = v5,
        remove = v4,
        icons = {},
    }
    table.insert(
        self.conns,
        (v3.Activated:Connect(function() -- Line: 291; upvalues: self (val), a2 (val)
            local loadoutpresets = shared.loadoutpresets
            local v1 = type(loadoutpresets) == "table"
                and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                or nil

            if v1 and self.selected ~= a2 then
                v1.select(a2)
            end
        end))
    )

    table.insert(
        self.conns,
        (v4.Activated:Connect(function() -- Line: 297
            local loadoutpresets = shared.loadoutpresets
            local v1 = type(loadoutpresets) == "table"
                and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                or nil

            if v1 then
                v1.remove()
            end
        end))
    )

    self:hover(
        v3,
        function() -- Line: 303; upvalues: self (val), a2 (val)
            return self.selected ~= a2
        end
    )

    self.heads[a2] = v1

    return v1
end

function u39:row(a2) -- Line: 310; upvalues: Theme (val)
    local v1 = self.rows[a2]

    if v1 then
        return v1
    end

    local v2 = {
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 4,
        Name = "slot" .. a2,
        BackgroundColor3 = Theme.tile,
        Parent = self.page,
    }
    local v3 = Instance.new("TextButton")

    for i, j in v2 do
        if i ~= "Parent" then
            v3[i] = j
        end
    end

    if v2.Parent then
        v3.Parent = v2.Parent
    end

    local v4 = {
        Name = "well",
        BorderSizePixel = 0,
        ZIndex = 5,
        BackgroundColor3 = Theme.panel,
        Parent = v3,
    }
    v2 = Instance.new("Frame")

    for k, n in v4 do
        if k ~= "Parent" then
            v2[k] = n
        end
    end

    if v4.Parent then
        v2.Parent = v4.Parent
    end

    local v5 = {
        Name = "icon",
        BackgroundTransparency = 1,
        ZIndex = 6,
        ScaleType = Enum.ScaleType.Fit,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.7, 0.7),
        Parent = v2,
    }
    v4 = Instance.new("ImageLabel")

    for m, i5 in v5 do
        if m ~= "Parent" then
            v4[m] = i5
        end
    end

    if v5.Parent then
        v4.Parent = v5.Parent
    end

    v5 = self:label({
        Name = "slot",
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v3,
    })
    local v6 = self:label({
        Name = "item",
        FontFace = Theme.medium,
        TextColor3 = Theme.text2,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Parent = v3,
    })
    local v7 = {
        Name = "mark",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 7,
        BackgroundColor3 = Theme.accent,
        Size = UDim2.new(0, 2, 1, 0),
        Parent = v3,
    }
    local v8 = Instance.new("Frame")

    for i6, i7 in v7 do
        if i6 ~= "Parent" then
            v8[i6] = i7
        end
    end

    if v7.Parent then
        v8.Parent = v7.Parent
    end

    local u149 = {
        button = v3,
        well = v2,
        icon = v4,
        name = v5,
        item = v6,
        mark = v8,
    }
    table.insert(
        self.conns,
        (v3.Activated:Connect(function() -- Line: 366; upvalues: u149 (ref)
            local loadoutpresets = shared.loadoutpresets
            local v1 = type(loadoutpresets) == "table"
                and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                or nil

            if v1 and u149.key and type(v1.edit) == "function" then
                v1.edit(u149.key)
            end
        end))
    )

    self:hover(
        v3,
        function() -- Line: 372; upvalues: u149 (ref)
            return not u149.editing
        end
    )

    self.rows[a2] = u149

    return u149
end

function u39:draw(a2, a3) -- Line: 379; upvalues: Skin (val), Theme (val)
    local accent, badge, badge_3, button, button_2, item, new, raised, raised_2, strip, text2, text2_2, v1, v2, v3,
        v4, v5, v6, v7, v8, v9, v10
    local loadoutpresets = shared.loadoutpresets
    local v11 = type(loadoutpresets) == "table"
        and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
        or nil
    self.selected = a3
    local chipSize = self.chipSize
    local v12 = Skin.faded(0)
    local v13 = math.max(9, (math.floor(chipSize * 0.4 + 0.5)))
    local v14 = math.max(8, (math.floor(chipSize * 0.36 + 0.5)))
    local v15 = v11 and not (type(v11.editing) ~= "function") and v11.editing() or nil
    local v16 = 0
    local v17 = 0

    for i = 1, a2 do
        v1 = self:head(i)
        v2 = i == a3
        v16 = v16 + 1
        v1.button.LayoutOrder = v16
        v1.button.Visible = true
        v1.button.Size = UDim2.new(1, -4, 0, chipSize)
        button = v1.button
        raised = v2 and Theme.raised or Theme.tile
        button.BackgroundColor3 = raised
        v1.button.BackgroundTransparency = v12
        v1.badge.Size = UDim2.fromOffset(chipSize, chipSize)
        v1.badge.TextSize = v13
        badge = v1.badge
        accent = v2 and Theme.accent or Theme.line
        badge.BackgroundColor3 = accent
        v4 = if not v2 then v12 else 0
        v1.badge.BackgroundTransparency = v4
        badge_3 = v1.badge
        text2 = v2 and Skin.inkFor(Skin.themeColor()) or Theme.text2
        badge_3.TextColor3 = text2
        v1.remove.Visible = v2
        v1.remove.Size = UDim2.fromOffset(chipSize, chipSize)
        v1.strip.Position = UDim2.fromOffset(chipSize + 8, 0)
        strip = v1.strip
        new = UDim2.new
        v7 = -(chipSize + 8)
        v8 = v2 and chipSize + 4 or 4
        strip.Size = new(1, v7 - v8, 1, 0)
        v3 = v11 and not (type(v11.slots) ~= "function") and v11.slots(i) or {}
        v4 = 0

        if not v2 then
            v6 = nil
            v7 = nil

            for j, k in v3, v6, v7 do
                if k.depth == 0 then
                    v4 = v4 + 1
                    v9 = v1.icons[v4]

                    if not v9 then
                        v10 = {
                            Name = "icon",
                            BackgroundTransparency = 1,
                            ZIndex = 6,
                            ScaleType = Enum.ScaleType.Fit,
                            Parent = v1.strip,
                        }
                        v9 = Instance.new("ImageLabel")

                        for n, m in v10 do
                            if n ~= "Parent" then
                                v9[n] = m
                            end
                        end

                        if v10.Parent then
                            v9.Parent = v10.Parent
                        end

                        v1.icons[v4] = v9
                    end

                    v9.LayoutOrder = v4
                    v9.Image = k.icon
                    v9.ImageTransparency = if not k.assigned then 0.5 else 0
                    v9.Size = UDim2.fromOffset(math.floor(chipSize * 0.62 + 0.5), (math.floor(chipSize * 0.62 + 0.5)))
                    v9.Visible = true
                end
            end
        end

        v7 = v4 + 1
        v5 = #v1.icons

        for i5 = v7, v5 do
            v8 = v1.icons[i5]
            v8.Visible = false
        end

        if v2 then
            v6 = nil
            v7 = nil

            for i6, i7 in v3, v6, v7 do
                v17 = v17 + 1
                v16 = v16 + 1
                v4 = self:row(v17)
                v4.key = i7.key
                v4.editing = v15 == i7.key
                v1 = i7.depth * 12
                v4.button.LayoutOrder = v16
                v4.button.Visible = true
                v4.button.Size = UDim2.new(1, -4, 0, chipSize)
                button_2 = v4.button
                raised_2 = v4.editing and Theme.raised or Theme.tile
                button_2.BackgroundColor3 = raised_2
                v4.button.BackgroundTransparency = v12
                v4.mark.Visible = v4.editing
                v4.well.Position = UDim2.fromOffset(v1, 0)
                v4.well.Size = UDim2.fromOffset(chipSize, chipSize)
                v4.well.BackgroundTransparency = v12
                v4.icon.Image = i7.icon
                v4.icon.ImageTransparency = if not i7.assigned then 0.5 else 0
                v9 = v1 + chipSize + 8
                v4.name.Text = i7.label
                v4.name.TextSize = v13
                v4.name.Position = UDim2.fromOffset(v9, 0)
                v4.name.Size = UDim2.new(0.5, -v9, 1, 0)
                v4.item.Text = i7.assigned or "Empty"
                v4.item.TextSize = v14
                item = v4.item
                text2_2 = i7.assigned and Theme.text2 or Theme.hint
                item.TextColor3 = text2_2
                v4.item.Position = UDim2.new(1, -8, 0, 0)
                v4.item.Size = UDim2.new(0.5, -8, 1, 0)
            end
        end
    end

    local v18 = a2 + 1
    local v19 = #self.heads

    for i8 = v18, v19 do
        self.heads[i8].button.Visible = false
    end

    v18 = v17 + 1
    v19 = #self.rows

    for i9 = v18, v19 do
        self.rows[i9].button.Visible = false
        v1 = self.rows[i9]
        v1.key = nil
    end

    v16 = v16 + 1
    self.create.LayoutOrder = v16
    self.create.Size = UDim2.new(1, -4, 0, chipSize)
    self.glyph.TextSize = math.floor(chipSize * 0.6 + 0.5)
end

function u39:scale() -- Line: 480; upvalues: Skin (val)
    return Skin.scaleOf(self.card)
end

function u39:place() -- Line: 484; upvalues: Skin (val)
    local card = self.card
    local v1 = card:FindFirstChild("basic_p")
    local xray_p = card:FindFirstChild("xray_p")

    if v1 and xray_p and card.Parent then
        local v2, v3
        local v4 = self:scale()
        v2, _, v3 = Skin.padInset(card)
        local v5 = card.AbsolutePosition + Vector2.new(v2, v3)
        v3 = math.min(v1.AbsolutePosition.X, xray_p.AbsolutePosition.X)
        v2 = math.max(v1.AbsolutePosition.X + v1.AbsoluteSize.X, xray_p.AbsolutePosition.X + xray_p.AbsoluteSize.X)
        local v6 = math.max(v1.AbsolutePosition.Y + v1.AbsoluteSize.Y, xray_p.AbsolutePosition.Y + xray_p.AbsoluteSize.Y)
        local Y_3 = v1.AbsoluteSize.Y
        v1 = math.max(30, (math.floor(Y_3 / v4 * 1.6 + 0.5)))

        if v1 ~= self.chipSize then
            self.chipSize = v1
            self.sig = ""
        end

        v1 = v6 + 4 * v4
        self.tab.Position = UDim2.fromOffset(math.floor((v3 - v5.X) / v4 + 0.5), (math.floor((v1 - v5.Y) / v4 + 0.5)))
        self.tab.Size = UDim2.fromOffset(math.floor((v2 - v3) / v4 + 0.5), (math.floor(Y_3 / v4 + 0.5)))
        v6 = v1 + Y_3 + 8 * v4
        v1 = card.AbsolutePosition.Y + card.AbsoluteSize.Y - 8 * v4
        self.page.Position = UDim2.fromOffset(math.floor((v3 - v5.X) / v4 + 0.5), (math.floor((v6 - v5.Y) / v4 + 0.5)))
        self.page.Size = UDim2.fromOffset(math.floor((v2 - v3) / v4 + 0.5), (math.max(0, (math.floor((v1 - v6) / v4 + 0.5)))))
        self.rowHeight = math.floor(Y_3 / v4 + 4 + 0.5)

        self:applyInset()
    end
end

function u39:applyInset() -- Line: 513; upvalues: u33 (val)
    local rowHeight = self.gate and self.rowHeight or 0

    if rowHeight ~= self.inset then
        local v1
        self.inset = rowHeight

        for i, j in u33 do
            v1 = self.card:FindFirstChild(j)

            if v1 then
                self.skin:refresh(v1, "Position")
            end
        end

        local stats = self.card:FindFirstChild("stats")

        if stats then
            self.skin:refresh(stats, "Position")
            self.skin:refresh(stats, "Size")
        end

        local xray = self.card:FindFirstChild("xray")

        if xray then
            self.skin:refresh(xray, "Size")
        end
    end
end

function u39:style() -- Line: 535; upvalues: Theme (val), Skin (val)
    local active = self.active
    local tab = self.tab
    local raised = active and Theme.raised or Theme.tile
    tab.BackgroundColor3 = raised
    self.tab.BackgroundTransparency = Skin.faded(0)
    local tab_2 = self.tab
    local text = active and Theme.text or Theme.hint
    tab_2.TextColor3 = text

    if self.line then
        self.line.Visible = active
    end
end

function u39:refreshHidden() -- Line: 545; upvalues: u25 (val)
    local v1

    for i, j in u25 do
        v1 = self.card:FindFirstChild(j)

        if v1 then
            self.skin:refresh(v1, "Visible")
        end
    end
end

function u39:setActive(a2) -- Line: 554
    local gate = false

    if a2 == true then
        gate = self.gate
    end

    local v1 = gate

    if self.active == v1 then
        return
    end

    self.active = v1
    self.card:SetAttribute("skin_tab", if not v1 then nil else "loadout")
    self:refreshHidden()

    self.page.Visible = v1
    self:style()
end

function u39:refresh() -- Line: 566; upvalues: Skin (val)
    local loadoutpresets = shared.loadoutpresets
    local v1 = type(loadoutpresets) == "table"
        and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
        or nil
    local v2 = false
    local v3 = 0
    local v4 = 0
    local v5 = 0

    if v1 then
        v1.docked = true
        local v6, v7, v8 = v1.state()
        v2 = v6
        v3 = v7
        v4 = v8

        if type(v1.revision) == "function" then
            v5 = v1.revision()
        end
    end

    v2 = v2 == true

    if v2 ~= self.gate then
        self.gate = v2
        self.tab.Visible = v2

        if not v2 then
            self:setActive(false)
        end

        self:applyInset()
    end

    v2 = v3 .. "|" .. v4 .. "|" .. v5 .. "|" .. Skin.themeColor():ToHex()

    if v2 ~= self.sig then
        self.sig = v2
        self:draw(v3, v4)
    end
end

function u39:bind() -- Line: 593; upvalues: RunService (val)
    local v1
    local card = self.card

    table.insert(
        self.conns,
        (self.tab.Activated:Connect(function() -- Line: 595; upvalues: self (val)
            self:setActive(true)
        end))
    )

    for i, j in {"basic_p", "xray_p"} do
        v1 = card:FindFirstChild(j)

        if v1 and v1:IsA("GuiButton") then
            table.insert(
                self.conns,
                (v1.Activated:Connect(function() -- Line: 601; upvalues: self (val)
                    self:setActive(false)
                end))
            )

            table.insert(
                self.conns,
                ((v1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 604; upvalues: self (val)
                    task.defer(function() -- Line: 605; upvalues: self (upval)
                        self:place()
                    end)
                end))
            )
        end
    end

    table.insert(
        self.conns,
        (self.create.Activated:Connect(function() -- Line: 611
            local loadoutpresets = shared.loadoutpresets
            local v1 = type(loadoutpresets) == "table"
                and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
                or nil

            if v1 then
                v1.create()
            end
        end))
    )

    table.insert(
        self.conns,
        ((card:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 617; upvalues: self (val)
            task.defer(function() -- Line: 618; upvalues: self (upval)
                self:place()
            end)
        end))
    )

    table.insert(
        self.conns,
        ((card:GetAttributeChangedSignal("skin_page")):Connect(function() -- Line: 622; upvalues: self (val)
            self:refreshHidden()
        end))
    )

    local u56 = 0
    table.insert(
        self.conns,
        (RunService.Heartbeat:Connect(function(a1) -- Line: 626; upvalues: u56 (ref), self (val)
            u56 = u56 + a1

            if u56 < 0.1 then
                return
            end

            u56 = 0
            self:unhover()
            self:refresh()
        end))
    )

    self:style()

    self.skin:onSettings(function() -- Line: 636; upvalues: self (val)
        if self.alive then
            self.sig = ""
            self:style()
            self:refresh()
        end
    end)

    task.defer(function() -- Line: 643; upvalues: self (val)
        if self.alive then
            self:place()
            self:refresh()
        end
    end)
end

function u39.destroy(a1) -- Line: 651; upvalues: u38 (val)
    local v1
    a1.alive = false
    local v2 = nil

    for i, j in a1.conns, nil, v2 do
        j:Disconnect()
    end

    a1.conns = {}
    local loadoutpresets = shared.loadoutpresets
    local v3 = type(loadoutpresets) == "table"
        and not (type(loadoutpresets.state) ~= "function") and loadoutpresets
        or nil

    if v3 then
        v3.docked = false
    end

    local Attribute = a1.card:GetAttribute("skin_page")

    if a1.card.Parent then
        a1.card:SetAttribute("skin_tab", nil)
    end

    a1.skin:revert()

    if not Attribute or not a1.card.Parent then
        v1 = a1
    else
        local v4
        v2 = nil
        local v5 = nil

        for k, n in u38, v2, v5 do
            v4 = a1.card:FindFirstChild(k)

            if v4 then
                v4.Visible = Attribute == n
            end
        end
    end

    v1.tab:Destroy()
    v1.page:Destroy()
end

return u39