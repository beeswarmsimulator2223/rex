-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.PartCard
-- Decompile time: 30.04 ms

local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Theme)
local Skin = require(script.Parent.Skin)
local u20 = {}
u20.__index = u20
local u32 = ColorSequence.new(Color3.fromRGB(98, 130, 170), Color3.fromRGB(255, 255, 255))
local u47 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.742105),
    NumberSequenceKeypoint.new(0.322222, 0.968421),
    (NumberSequenceKeypoint.new(1, 1)),
})

local function round(a1) -- Line: 27
    return (math.floor(a1 + 0.5))
end

local function plain(a1) -- Line: 31
    return (((a1:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", ""))
end

local function measure(a1, a2, a3) -- Line: 35; upvalues: TextService (val)
    local success, err = pcall(TextService.GetTextSize, TextService, ((a1:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", ""), a2, Enum.Font.GothamBold, (Vector2.new(a3 or 10000, 10000)))

    if success then
        return err
    end

    return Vector2.new(#a1 * a2 * 0.6, a2)
end

function u20.new(a1, a2, a3, a4, a5) -- Line: 43; upvalues: u20 (val)
    local v1 = setmetatable(
        {},
        u20
    )
    v1.skin = a1
    v1.host = a2
    v1.anchor = a3
    v1.list = a4
    v1.floor = a5
    v1.pools = {section = {}, row = {}, mat = {}, desc = {}}
    v1.item = nil
    v1.itemConn = nil

    v1:build()

    return v1
end

function u20:text(a2) -- Line: 57
    a2.BackgroundTransparency = 1
    a2.BorderSizePixel = 0
    a2.RichText = true
    a2.TextStrokeTransparency = 1
    a2.ZIndex = a2.ZIndex or 7

    return self.skin:make("TextLabel", a2)
end

function u20:build() -- Line: 66; upvalues: Theme (val), u32 (val), u47 (val)
    local skin = self.skin
    local v1 = skin:make(
        "Frame",
        {
            Name = "SkinPartCard",
            Active = true,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 5,
            BackgroundColor3 = Theme.panel,
            Parent = self.host,
        }
    )

    skin:panel(v1, Theme.panel, Theme.glass)

    skin:connect(
        v1.MouseEnter,
        function() -- Line: 78; upvalues: self (val)
            self.overCard = true
            self.pending = nil
        end
    )

    skin:connect(
        v1.MouseLeave,
        function() -- Line: 82; upvalues: self (val)
            self.overCard = false
            self:settle()
        end
    )

    local v2 = skin:make(
        "ImageLabel",
        {
            Name = "BG",
            BackgroundTransparency = 1,
            ImageTransparency = 0.84,
            ZIndex = 6,
            Image = Theme.dots,
            ScaleType = Enum.ScaleType.Tile,
            TileSize = UDim2.fromOffset(200, 200),
            Size = UDim2.fromScale(1, 1),
            Parent = v1,
        }
    )
    skin:make(
        "UIGradient",
        {Rotation = -90, Color = u32, Transparency = u47, Parent = v2}
    )

    skin:dots(v2)

    self.card = v1
    self.title = self:text({
        Name = "Title",
        TextWrapped = true,
        FontFace = Theme.italic,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = v1,
    })
    self.rarity = self:text({
        Name = "Rarity",
        FontFace = Theme.bold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = v1,
    })
    self.extra = self:text({
        Name = "Extra",
        FontFace = Theme.medium,
        TextColor3 = Theme.text2,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Parent = v1,
    })
    self.line = skin:make(
        "Frame",
        {
            Name = "Line",
            BorderSizePixel = 0,
            ZIndex = 7,
            BackgroundColor3 = Theme.line,
            Parent = v1,
        }
    )
    self.body = skin:make(
        "ScrollingFrame",
        {
            Name = "Body",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ZIndex = 7,
            ScrollBarImageColor3 = Theme.hint,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            CanvasSize = UDim2.new(),
            ElasticBehavior = Enum.ElasticBehavior.Never,
            Parent = v1,
        }
    )

    skin:make(
        "UIListLayout",
        {SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.body}
    )

    self.focus = skin:make(
        "Frame",
        {
            Name = "SkinFocus",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            Parent = v1,
        }
    )
    local u128 = skin:make(
        "UIStroke",
        {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = Theme.accent,
            Parent = self.focus,
        }
    )

    pcall(function() -- Line: 158; upvalues: u128 (val)
        u128.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        u128.LineJoinMode = Enum.LineJoinMode.Miter
    end)
end

function u20:take(a2) -- Line: 164; upvalues: Theme (val)
    local v1
    local v2 = self.pools[a2]
    local v3 = (self.used[a2] or 0) + 1
    self.used[a2] = v3
    local v4 = v2[v3]

    if v4 then
        v4.frame.Visible = true
        return v4
    end

    local skin = self.skin

    if a2 ~= "desc" then
        v1 = skin:make(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 7,
                Name = a2,
                Parent = self.body,
            }
        )
        v4 = {frame = v1}
        local v5 = {Name = "Label"}
        local bold = not (a2 ~= "section") and Theme.bold or Theme.medium
        v5.FontFace = bold
        local accent = not (a2 ~= "section") and Theme.accent or Theme.text2
        v5.TextColor3 = accent
        v5.TextXAlignment = Enum.TextXAlignment.Left
        v5.TextTruncate = Enum.TextTruncate.AtEnd
        v5.Parent = v1
        v4.label = self:text(v5)

        if a2 ~= "section" then
            v4.value = self:text({
                Name = "Value",
                FontFace = Theme.bold,
                TextColor3 = Theme.text,
                TextXAlignment = Enum.TextXAlignment.Right,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Parent = v1,
            })
        else
            v4.line = skin:make(
                "Frame",
                {
                    Name = "Line",
                    BorderSizePixel = 0,
                    ZIndex = 7,
                    BackgroundColor3 = Theme.line,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                    Parent = v1,
                }
            )
        end

        if a2 == "mat" then
            v4.icon = skin:make(
                "ImageLabel",
                {
                    Name = "Icon",
                    BackgroundTransparency = 1,
                    ZIndex = 7,
                    ScaleType = Enum.ScaleType.Fit,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Parent = v1,
                }
            )
        end
    else
        v1 = self:text({
            Name = "Desc",
            TextWrapped = true,
            FontFace = Theme.medium,
            TextColor3 = Theme.text2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            Parent = self.body,
        })
        v4 = {frame = v1, label = v1}
    end

    v2[v3] = v4

    return v4
end

local function entriesOf(a1) -- Line: 240
    local Icon, Value, v1
    local v2 = {}
    local Frame = a1:FindFirstChild("Frame")
    local Frame_2 = Frame and Frame:FindFirstChild("Frame")
    local v3 = Frame_2 and Frame_2:FindFirstChild("Container")

    if not v3 then
        return v2
    end

    local v4 = {}

    for i, j in v3:GetChildren() do
        if j:IsA("GuiObject") and j.Visible then
            table.insert(v4, j)
        end
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 254
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    local v5 = nil
    local v6 = nil

    for k, n in v4, v5, v6 do
        v3 = n:FindFirstChild("Label")
        Value = n:FindFirstChild("Value")

        if n.Name ~= "T_Header" then
            if n.Name == "T_MatRow" then
                Icon = n:FindFirstChild("Icon")
                v1 = {
                    kind = "mat",
                    icon = Icon and Icon:IsA("ImageLabel") and Icon.Image or "",
                }
                v1.label = v3 and v3.Text or ""
                v1.value = Value and Value.Text or ""

                table.insert(v2, v1)
            elseif not v3 or not Value or not v3:IsA("TextLabel") then
                if n:IsA("TextLabel")
                    and ((n.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "") ~= "" then
                    table.insert(
                        v2,
                        {kind = "desc", text = n.Text}
                    )
                end
            elseif Value:IsA("TextLabel") then
                table.insert(
                    v2,
                    {kind = "row", label = v3.Text, value = Value.Text}
                )
            elseif n:IsA("TextLabel")
                and ((n.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "") ~= "" then
                table.insert(
                    v2,
                    {kind = "desc", text = n.Text}
                )
            end
        elseif n:IsA("TextLabel") then
            table.insert(
                v2,
                {kind = "section", text = n.Text}
            )
        elseif n.Name == "T_MatRow" then
            Icon = n:FindFirstChild("Icon")
            v1 = {
                kind = "mat",
                icon = Icon and Icon:IsA("ImageLabel") and Icon.Image or "",
            }
            v1.label = v3 and v3.Text or ""
            v1.value = Value and Value.Text or ""

            table.insert(v2, v1)
        elseif not v3 or not Value or not v3:IsA("TextLabel") then
            if n:IsA("TextLabel")
                and ((n.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "") ~= "" then
                table.insert(
                    v2,
                    {kind = "desc", text = n.Text}
                )
            end
        elseif Value:IsA("TextLabel") then
            table.insert(
                v2,
                {kind = "row", label = v3.Text, value = Value.Text}
            )
        elseif n:IsA("TextLabel") and ((n.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "") ~= "" then
            table.insert(
                v2,
                {kind = "desc", text = n.Text}
            )
        end
    end

    return v2
end

local function textOf(a1, a2) -- Line: 279
    local v1 = a1 and a1:FindFirstChild(a2)
    return v1 and v1:IsA("TextLabel") and v1 or nil
end

function u20.has(a1) -- Line: 284
    local Frame = a1:FindFirstChild("Frame")
    local ModuleName = Frame and Frame:FindFirstChild("ModuleName")

    return (ModuleName and ModuleName:IsA("TextLabel") and ModuleName or nil) ~= nil
end

function u20:metrics() -- Line: 289; upvalues: Skin (val), Theme (val)
    local host = self.host
    local anchor = self.anchor
    local v1 = Skin.scaleOf(host)
    local v2 = math.floor(anchor.AbsoluteSize.X / v1 * 0.5 + 0.5)
    local v3 = host:FindFirstAncestorWhichIsA("LayerCollector")

    if v3 and Skin.phone() then
        v2 = math.max(v2, (math.floor(v3.AbsoluteSize.X / v1 * 0.3 + 0.5)))
    end

    if v3 then
        v2 = math.min(v2, (math.floor((v3.AbsolutePosition.X + v3.AbsoluteSize.X - anchor.AbsolutePosition.X - anchor.AbsoluteSize.X) / v1 - Theme.margin * 2)))
    end

    v2 = math.max(v2, 160)
    v3 = Skin.resolution()
    local v4 = math.ceil(11 * v3 / v1)
    local v5 = math.ceil(10 * v3 / v1)
    v3 = math.max(14, math.floor(v2 * 0.075 + 0.5), (math.ceil(v4 / 0.68)))
    local v6 = math.floor(anchor.AbsoluteSize.Y / v1)

    if self.floor then
        local v7 = anchor.AbsolutePosition.X + anchor.AbsoluteSize.X
            + Theme.margin * v1
        local v8 = self.floor(v7, v7 + v2 * v1)

        if v8 then
            v6 = math.min(v6, (math.floor((v8 - Theme.margin * v1 - anchor.AbsolutePosition.Y) / v1)))
        end
    end

    return {
        k = v1,
        width = v2,
        row = v3,
        pad = math.max(8, (math.floor(v2 * 0.04 + 0.5))),
        text = math.max(9, math.floor(v3 * 0.68 + 0.5), v4),
        head = math.max(9, math.floor(v3 * 0.66 + 0.5), v5),
        title = math.max(12, math.floor(v3 * 1 + 0.5), v4 + 2),
        maxHeight = v6,
    }
end

function u20:render() -- Line: 326; upvalues: measure (val), Skin (val), Theme (val), entriesOf (val)
    local row, v1, v2, v3, v4, v5, v6, v7
    local item = self.item
    local Frame = item and item:FindFirstChild("Frame")

    if not Frame then
        return
    end

    local v8 = self:metrics()
    self.m = v8
    local v9 = v8.width - v8.pad * 2
    local ModuleName = Frame and Frame:FindFirstChild("ModuleName")
    local v10 = ModuleName and ModuleName:IsA("TextLabel") and ModuleName or nil
    local Rarity = Frame and Frame:FindFirstChild("Rarity")
    local v11 = Rarity and Rarity:IsA("TextLabel") and Rarity or nil
    local Tier = Frame and Frame:FindFirstChild("Tier")
    local v12 = Tier and Tier:IsA("TextLabel") and Tier or nil

    if not v12 then
        local Price = Frame and Frame:FindFirstChild("Price")
        v12 = Price and Price:IsA("TextLabel") and Price or nil
    end

    local Name = v10 and ((v10.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "")
        or item.Name
    v10 = math.ceil((measure(Name, v8.title, v9)).Y) + 2
    self.title.Text = Name
    self.title.TextSize = v8.title
    self.title.Position = UDim2.fromOffset(v8.pad, v8.pad)
    self.title.Size = UDim2.fromOffset(v9, v10)
    local v13 = v8.pad + v10 + math.floor(v8.pad * 0.4 + 0.5)
    v10 = v12
        and Skin.thousands((((v12.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "")))
        or ""
    v12 = v10 ~= "" and math.ceil((measure(v10, v8.text)).X) + 2 or 0
    self.extra.Text = v10
    self.extra.TextSize = v8.text
    self.extra.Position = UDim2.fromOffset(v8.pad + v9, v13)
    self.extra.Size = UDim2.fromOffset(v12, v8.row)
    self.rarity.Text = v11 and ((v11.Text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "") or ""
    local rarity_2 = self.rarity
    local TextColor3 = v11 and v11.TextColor3 or Theme.text2
    rarity_2.TextColor3 = TextColor3
    self.rarity.TextSize = v8.text
    self.rarity.Position = UDim2.fromOffset(v8.pad, v13)
    self.rarity.Size = UDim2.fromOffset(math.max(0, v9 - v12 - Theme.margin), v8.row)
    v13 = v13 + v8.row
    v12 = v13
    v13 = v13 + math.floor(v8.pad * 0.5 + 0.5)
    self.line.Position = UDim2.fromOffset(v8.pad, v13)
    self.line.Size = UDim2.fromOffset(v9, 1)
    v13 = v13 + (1 + math.floor(v8.pad * 0.5 + 0.5))
    self.used = {}
    v11 = entriesOf(item)
    v10 = 0
    local v14 = nil
    local v15 = nil
    local v16 = self

    for i, j in v11, v14, v15 do
        v1 = v16:take(j.kind)
        v1.frame.LayoutOrder = i
        row = v8.row

        if j.kind == "section" then
            v3 = i > 1 and math.floor(v8.row * 0.5 + 0.5) or 0
            row = v8.row + v3
            v1.label.Text = string.upper((((j.text:gsub("<[^>]->", "")):gsub("^%s+", "")):gsub("%s+$", "")))
            v1.label.TextSize = v8.head
            v1.label.Position = UDim2.fromOffset(0, v3)
            v1.label.Size = UDim2.new(1, 0, 0, v8.row - 1)
        elseif j.kind ~= "desc" then
            v3 = Skin.thousands(j.value)
            v4 = v3 ~= "" and math.ceil((measure(v3, v8.text)).X) + 2 or 0
            v5 = 0
            v6 = math.floor(v8.row * 0.8 + 0.5)

            if j.kind == "mat" then
                v1.icon.Image = j.icon
                v1.icon.Size = UDim2.fromOffset(v6, v6)
                v5 = v6 + math.floor(v8.pad * 0.5 + 0.5)
            end

            v7 = v9
                < v5 + (math.ceil((measure(j.label, v8.text)).X) + 2)
                    + Theme.margin
                    + v4
            v1.label.Text = j.label
            v1.label.TextSize = v8.text
            v1.label.Position = UDim2.fromOffset(v5, 0)
            v1.value.Text = v3
            v1.value.TextSize = v8.text

            if not v7 then
                v1.label.Size = UDim2.new(1, -(v5 + v4 + Theme.margin), 1, 0)
                v1.value.Position = UDim2.fromScale(1, 0)
                v1.value.Size = UDim2.new(0, v4, 1, 0)
            else
                row = v8.row * 2
                v1.label.Size = UDim2.new(1, -v5, 0, v8.row)
                v1.value.Position = UDim2.new(1, 0, 0, v8.row)
                v1.value.Size = UDim2.new(1, 0, 0, v8.row)
            end

            if j.kind == "mat" then
                v1.icon.Position = UDim2.new(0, 0, 0, (math.floor(v8.row / 2 + 0.5)))
            end
        else
            v1.label.Text = j.text
            v1.label.TextSize = v8.text
            row = (math.ceil((measure(j.text, v8.text, v9)).Y))
                + math.floor(v8.row * 0.4 + 0.5)
        end

        v1.frame.Size = UDim2.new(1, -6, 0, row)
        v10 = v10 + row
    end

    v14 = nil
    v15 = nil

    for k, n in v16.pools, v14, v15 do
        v4 = (v16.used[k] or 0) + 1
        v2 = #n

        for m = v4, v2 do
            n[m].frame.Visible = false
        end
    end

    local v17 = v8.maxHeight - v13 - v8.pad
    v14 = math.max(0, (math.min(v10, v17)))
    v16.body.Position = UDim2.fromOffset(v8.pad, v13)
    v16.body.Size = UDim2.fromOffset(v9 + 6, v14)
    v16.body.CanvasSize = UDim2.fromOffset(0, v10)
    v16.body.CanvasPosition = Vector2.zero
    v16.body.ScrollingEnabled = v17 < v10
    v16.line.Visible = #v11 > 0
    v16.body.Visible = #v11 > 0
    v15 = #v11 > 0 and v13 + v14 + v8.pad or v12 + v8.pad
    v16.height = v15
end

function u20:place() -- Line: 432; upvalues: Skin (val), Theme (val)
    local m = self.m

    if m and self.card.Parent and self.anchor.Parent then
        local host = self.host
        local anchor = self.anchor
        local v1 = Skin.scaleOf(host)
        local v2 = (anchor.AbsolutePosition.X + anchor.AbsoluteSize.X
            - host.AbsolutePosition.X)
            / v1
            + Theme.margin
        local v3 = (anchor.AbsolutePosition.Y - host.AbsolutePosition.Y) / v1
        self.card.Position = UDim2.fromOffset(math.floor(v2 + 0.5), (math.floor(v3 + 0.5)))
        self.card.Size = UDim2.fromOffset(m.width, self.height or 0)
    end
end

function u20:show(a2, a3) -- Line: 445
    self.pending = nil
    self.switching = nil
    self.sticky = a3 == true

    if self.item ~= a2 then
        if self.itemConn then
            self.itemConn:Disconnect()
        end

        self.item = a2
        self.itemConn = a2.AncestryChanged:Connect(function() -- Line: 454; upvalues: self (val), a2 (val)
            if self.item == a2 then
                if not a2.Parent or not a2:IsDescendantOf(self.list) then
                    self:hide()
                end
            end
        end)
    end

    self:render()
    self:place()

    self.focus.ZIndex = a2.ZIndex + 20
    self.focus.Parent = a2
    self.focus.Visible = true
    self.card.Visible = true
end

function u20.hover(a1, a2) -- Line: 468
    a1.target = a2
    a1.pending = nil

    if a1.sticky and a1.card.Visible then
        return
    end

    if a1.item and a1.card.Visible then
        if a1.item == a2 then
            a1.switching = nil
            return
        end

        local u13 = {}
        a1.switching = u13

        task.delay(
            0.12,
            function() -- Line: 484; upvalues: a1 (val), u13 (val), a2 (val)
                if a1.switching == u13 and a1.target == a2 and not a1.overCard then
                    a1:show(a2)
                end
            end
        )

        return
    end

    a1:show(a2)
end

function u20.unhover(a1, a2) -- Line: 491
    if a1.target == a2 then
        a1.target = nil
    end

    a1:settle()
end

function u20.tap(a1, a2) -- Line: 498
    a1.target = a2

    if a1.sticky and a1.item == a2 and a1.card.Visible then
        a1:hide()
        return
    end

    a1:show(a2, true)
end

function u20:settle() -- Line: 507; upvalues: UserInputService (val)
    if not self.sticky and self.card.Visible then
        if (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
            return
        end

        local u9 = {}
        self.pending = u9

        task.delay(
            0.15,
            function() -- Line: 516; upvalues: self (val), u9 (val)
                if self.pending == u9 and not self.overCard and self.target == nil then
                    self:hide()
                end
            end
        )
    end
end

function u20:hide() -- Line: 523
    self.pending = nil
    self.switching = nil
    self.sticky = false
    self.overCard = false
    self.item = nil

    if self.itemConn then
        self.itemConn:Disconnect()

        self.itemConn = nil
    end

    if self.card.Parent then
        self.card.Visible = false
        self.focus.Visible = false
        self.focus.Parent = self.card
    end
end

function u20.refresh(a1) -- Line: 540
    if a1.item and a1.card.Visible then
        a1:render()
        a1:place()
    end
end

function u20.destroy(a1) -- Line: 547
    a1:hide()
end

return u20