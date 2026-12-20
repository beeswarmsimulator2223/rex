-- Script path: game:GetService("ReplicatedStorage").ModuleBanPicker
-- Decompile time: 109.01 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local ModuleBans = require(script.Parent:WaitForChild("ModuleBans"))
local u33 = {}
local u38 = Color3.fromRGB(10, 10, 10)
local u43 = Color3.fromRGB(25, 25, 25)
local u48 = Color3.fromRGB(36, 36, 36)
local u53 = Color3.fromRGB(35, 35, 35)
local u58 = Color3.fromRGB(18, 18, 18)
local u63 = Color3.fromRGB(255, 255, 255)
local u68 = Color3.fromRGB(190, 190, 190)
local u73 = Color3.fromRGB(125, 125, 125)
local u78 = Color3.fromRGB(255, 82, 47)
local u83 = Color3.fromRGB(189, 203, 255)
local u88 = Color3.new(0, 0, 0)
local u93 = Color3.fromRGB(10, 10, 10)
local u97 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u101 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u102 = {
    {key = "h", label = "Hulls"},
    {key = "t", label = "Turrets"},
    {key = "g", label = "Guns"},
    {key = "s", label = "Support"},
    {key = "b", label = "Banned"},
}
local LocalPlayer = Players.LocalPlayer
local u109 = nil
local u110 = nil
local u111 = false
local u112 = nil
local u126 = {}
local u118 = ReplicatedStorage:FindFirstChild("rarity_colors")
local success, err = pcall(function() -- Line: 70; upvalues: u118 (val)
    return u118 and require(u118)
end)

if success and type(err) == "table" then
    u126 = err
end

local function theme() -- Line: 78; upvalues: ReplicatedStorage (val), u83 (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or u83
end

local function inkFor(a1) -- Line: 83; upvalues: u93 (val), u63 (val)
    local function lin(a1) -- Line: 84
        return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
    end

    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4
    v4 = 0.18 < v4 + 0.0722 * v1 and u93 or u63

    return v4
end

local function make(a1, a2, a3) -- Line: 91
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function notify(a1) -- Line: 100; upvalues: ReplicatedStorage (val)
    local Prompt = ReplicatedStorage:FindFirstChild("Prompt")
    local success, err = pcall(function() -- Line: 102; upvalues: Prompt (val)
        return Prompt and require(Prompt)
    end)

    if success and type(err) == "table" and err.Send then
        err.Send({Title = "Banned Modules", Text = a1})
    end
end

function u33.fetch()
    -- Line: 110
    -- upvalues: u109 (ref), u111 (ref), ReplicatedStorage (val), ModuleBans (val), u110 (ref)
    if u109 then
        return u109
    end

    if u111 then
        while u111 do
            task.wait(0.1)
        end

        return u109
    end

    u111 = true
    local v1 = ReplicatedStorage:WaitForChild(ModuleBans.CATALOGUE, 10)

    if v1 and v1:IsA("RemoteFunction") then
        local err, success

        for i = 1, 3 do
            success, err = pcall(v1.InvokeServer, v1)

            if success and type(err) == "table" then
                u109 = err
                u110 = {}

                for j, k2 in err do
                    if type(k2) == "table" and type(k2.k) == "string" then
                        u110[k2.k] = k2
                    end
                end

                break
            end

            if i < 3 then
                task.wait(3.2)
            end
        end
    end

    u111 = false

    return u109
end

function u33.entry(a1) -- Line: 144; upvalues: u110 (ref)
    return u110 and u110[a1] or nil
end

function u33.label(a1) -- Line: 148; upvalues: u33 (val), ModuleBans (val)
    local v1
    local v2 = u33.entry(a1)

    if v2 then
        return v2.d
    end

    _, v1 = ModuleBans.split(a1)

    return v1 or tostring(a1)
end

local function selectedList() -- Line: 157; upvalues: u112 (ref)
    local v1 = {}

    for i in u112.selected do
        table.insert(v1, i)
    end

    table.sort(v1)

    return v1
end

local function count() -- Line: 166; upvalues: u112 (ref)
    local v1 = 0

    for i in u112.selected do
        v1 = v1 + 1
    end

    return v1
end

local function matches(a1, a2) -- Line: 174
    if a2 == "" then
        return true
    end

    for i, j in {a1.d, a1.n, a1.na, a1.e} do
        if type(j) == "string" and string.find(string.lower(j), a2, 1, true) then
            return true
        end
    end

    return false
end

local function stub(a1) -- Line: 186; upvalues: ModuleBans (val)
    local v1, v2 = ModuleBans.split(a1)
    return {
        t = 0,
        na = "",
        e = "",
        i = "",
        r = "",
        k = a1,
        c = v1 or "h",
        n = v2 or a1,
        d = v2 or a1,
    }
end

local function filter() -- Line: 191; upvalues: u112 (ref), u109 (ref), matches (val), ModuleBans (val)
    local v1
    local v2 = string.lower(u112.query or "")
    local v3 = {}

    if u112.tab ~= "b" then
        local v4
        v1 = nil
        local v5 = nil

        for i, j in u109 or {}, v1, v5 do
            if u112.tab == "s" then
                v4 = j.s == true
            elseif u112.tab ~= "h" then
                v4 = j.c == u112.tab
            else
                v4 = false

                if j.c == "h" then
                    v4 = not j.s
                end
            end

            if v4 and matches(j, v2) then
                table.insert(v3, j)
            end
        end
    else
        local v6, v7
        local v8 = {}

        for k, n in u109 or {} do
            if u112.selected[n.k] then
                v8[n.k] = true

                if matches(n, v2) then
                    table.insert(v3, n)
                end
            end
        end

        v1 = {}
        local v9 = nil

        for m in u112.selected, nil, v9 do
            table.insert(v1, m)
        end

        table.sort(v1)

        for i5, i6 in v1 do
            if not v8[i6] then
                v7, v6 = ModuleBans.split(i6)
                v9 = {
                    t = 0,
                    na = "",
                    e = "",
                    i = "",
                    r = "",
                    k = i6,
                    c = v7 or "h",
                    n = v6 or i6,
                    d = v6 or i6,
                }

                if matches(v9, v2) then
                    table.insert(v3, v9)
                end
            end
        end
    end

    u112.items = v3
end

local function metrics() -- Line: 223; upvalues: u112 (ref)
    local AbsoluteSize = u112.gui.AbsoluteSize
    local v1 = true

    if not (AbsoluteSize.Y < 560) then
        v1 = AbsoluteSize.X < 700
    end

    return {
        compact = v1,
        w = math.max(0, (math.min(AbsoluteSize.X - 16, 1040))),
        h = math.max(0, (math.min(AbsoluteSize.Y - 16, 700))),
        header = if not v1 then 40 else 30,
        bar = if not v1 then 34 else 30,
        title = if not v1 then 20 else 16,
        body = if not v1 then 14 else 12,
        small = if not v1 then 12 else 11,
        cardW = if not v1 then 150 else 112,
    }
end

local function paintTabs()
    -- Line: 239
    -- upvalues: ReplicatedStorage (val), u83 (val), inkFor (val), u112 (ref), u43 (val), u68 (val)
    local v1, v2
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or u83
    local v3 = inkFor(Value)
    local v4 = nil
    local v5 = nil

    for i, j in u112.tabs, v4, v5 do
        v2 = j.key == u112.tab and Value or u43
        j.button.BackgroundColor3 = v2
        v2 = v1 and v3 or u68
        j.button.TextColor3 = v2

        if j.key == "b" then
            v1 = 0

            for k in u112.selected do
                v1 = v1 + 1
            end

            j.button.Text = v1 > 0 and ("Banned %*"):format(v1) or "Banned"
        end
    end
end

local function bindCard(a1, a2, a3, a4)
    -- Line: 253
    -- upvalues: u112 (ref), u126 (ref), ModuleBans (val), u48 (val), u43 (val)
    local m = u112.m
    a1.item = a2
    a1.root.Position = UDim2.fromOffset(a3, a4)
    a1.root.Size = UDim2.fromOffset(m.cardW, m.cardH)
    a1.root.Visible = true
    local imgH = m.imgH
    a1.image.Position = UDim2.fromOffset(5, 5)
    a1.image.Size = UDim2.fromOffset(m.cardW - 10, imgH)
    local i = if a2.i == "" then
        ""
    else
        string.find(a2.i, "://", 1, true) and a2.i
            or ("https://www.roblox.com/asset-thumbnail/image?assetId=%s&width=420&height=420&format=png"):format(a2.i)
                or ""

    if a1.image.Image ~= i then
        a1.image.Image = i
    end

    a1.name.Position = UDim2.fromOffset(7, 5 + imgH + 4)
    a1.name.Size = UDim2.fromOffset(m.cardW - 10 - 4, m.nameH)
    a1.name.TextSize = m.body
    a1.name.Text = a2.d
    local v1 = u126[a2.r]
    local gradient = a1.gradient
    local v2 = false

    if v1 ~= nil then
        v2 = v1.gradient ~= nil
    end

    gradient.Enabled = v2

    if v1 and v1.gradient then
        a1.gradient.Color = v1.gradient
    end

    a1.sub.Position = UDim2.fromOffset(7, 5 + imgH + 4 + m.nameH)
    a1.sub.Size = UDim2.fromOffset(m.cardW - 10 - 4, m.subH)
    a1.sub.TextSize = m.small
    v1 = a2.t and 0 < a2.t and ("Tier %*"):format(a2.t) or ""

    if u112.tab ~= "b" then
        a1.sub.Text = v1
    else
        local v3 = ModuleBans.label(a2)
        a1.sub.Text = not (v1 == "") and ("%*, %*"):format(v3, v1) or v3
    end

    v1 = u112.selected[a2.k] == true
    a1.dim.Visible = v1
    a1.dim.Size = UDim2.fromOffset(m.cardW - 10, imgH)
    a1.dim.Position = UDim2.fromOffset(5, 5)
    a1.flag.TextSize = m.body
    a1.stroke.Enabled = v1
    a1.root.BackgroundColor3 = a1.hover and u112.editable and u48 or u43
end

local u156 = nil

local function toggle(a1)
    -- Line: 296
    -- upvalues: u112 (ref), ModuleBans (val), notify (val), paintTabs (val), filter (val), u156 (ref)
    if u112 and u112.editable and a1 then
        local onChange, spawn, v1

        if u112.selected[a1.k] then
            u112.selected[a1.k] = nil
            paintTabs()

            if u112.tab == "b" then
                filter()
            end

            u156()

            if u112.opts.onChange then
                spawn = task.spawn
                onChange = u112.opts.onChange
                v1 = {}

                for k in u112.selected do
                    table.insert(v1, k)
                end

                table.sort(v1)
                spawn(onChange, v1)
            end

            return
        end

        local v2 = 0
        v1 = nil

        for i in u112.selected, v1 do
            v2 = v2 + 1
        end

        if ModuleBans.MAX <= v2 then
            notify((("Up to %* modules can be banned."):format(ModuleBans.MAX)))
            return
        end

        u112.selected[a1.k] = true
        paintTabs()

        if u112.tab == "b" then
            filter()
        end

        u156()

        if u112.opts.onChange then
            spawn = task.spawn
            onChange = u112.opts.onChange
            v1 = {}

            for j in u112.selected do
                table.insert(v1, j)
            end

            table.sort(v1)
            spawn(onChange, v1)
        end
    end
end

local function newCard()
    -- Line: 319
    -- upvalues: u43 (val), u112 (ref), u97 (val), u63 (val), u101 (val), u68 (val), u88 (val), u78 (val), toggle (val)
    -- upvalues: u48 (val)
    local v1 = {
        Name = "Card",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Selectable = true,
        Visible = false,
        BackgroundColor3 = u43,
        Active = u112.editable,
    }
    local grid = u112.grid
    local u9 = Instance.new("TextButton")

    for i, j in v1 do
        u9[i] = j
    end

    u9.Parent = grid
    local v2 = {
        Name = "Image",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 2,
        ScaleType = Enum.ScaleType.Fit,
    }
    v1 = Instance.new("ImageLabel")

    for k, n in v2 do
        v1[k] = n
    end

    v1.Parent = u9
    local v3 = {
        Name = "ModuleName",
        BackgroundTransparency = 1,
        ZIndex = 2,
        FontFace = u97,
        TextColor3 = u63,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    v2 = Instance.new("TextLabel")

    for m, i5 in v3 do
        v2[m] = i5
    end

    v2.Parent = u9
    v3 = Instance.new("UIGradient")

    for i6, i7 in {Rotation = 0} do
        v3[i6] = i7
    end

    v3.Parent = v2
    local v4 = {
        Name = "Tier",
        BackgroundTransparency = 1,
        ZIndex = 2,
        FontFace = u101,
        TextColor3 = u68,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    local v5 = Instance.new("TextLabel")

    for i8, i9 in v4 do
        v5[i8] = i9
    end

    v5.Parent = u9
    v4 = Instance.new("Frame")

    for i10, i11 in {
        Name = "Dim",
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
        BackgroundColor3 = u88,
    } do
        v4[i10] = i11
    end

    v4.Parent = u9
    local v6 = {
        Name = "Banned",
        BackgroundTransparency = 1,
        Text = "Banned",
        ZIndex = 4,
        Size = UDim2.fromScale(1, 1),
        FontFace = u97,
        TextColor3 = u78,
    }
    local v7 = Instance.new("TextLabel")

    for i12, i13 in v6 do
        v7[i12] = i13
    end

    v7.Parent = v4
    local v8 = {
        Thickness = 2,
        Enabled = false,
        Color = u78,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Miter,
    }
    local u147 = Instance.new("UIStroke")

    for i14, i15 in v8 do
        u147[i14] = i15
    end

    u147.Parent = u9
    pcall(function() -- Line: 380; upvalues: u147 (val)
        u147.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    end)

    pcall(function() -- Line: 383; upvalues: u147 (val)
        u147.ZIndex = 5
    end)

    local u166 = {
        hover = false,
        root = u9,
        image = v1,
        name = v2,
        gradient = v3,
        sub = v5,
        dim = v4,
        flag = v7,
        stroke = u147,
    }
    u9.Activated:Connect(function() -- Line: 387; upvalues: toggle (upval), u166 (val)
        toggle(u166.item)
    end)

    u9.MouseEnter:Connect(function() -- Line: 390; upvalues: u166 (val), u112 (upval), u9 (val), u48 (upval)
        u166.hover = true

        if u112 and u112.editable then
            u9.BackgroundColor3 = u48
        end
    end)

    u9.MouseLeave:Connect(function() -- Line: 396; upvalues: u166 (val), u9 (val), u43 (upval)
        u166.hover = false
        u9.BackgroundColor3 = u43
    end)

    table.insert(u112.cards, u166)

    return u166
end

function u156() -- Line: 404; upvalues: u112 (ref), u109 (ref), newCard (val), bindCard (val)
    if u112 and u112.grid then
        local v1, v2, v3
        local m = u112.m
        local items = u112.items or {}
        local v4 = m.cardH + 6
        local v5 = math.ceil(#items / m.cols)
        u112.grid.CanvasSize = UDim2.fromOffset(0, (math.max(0, v5 * v4 - 6)))
        local empty = u112.empty
        local v6 = false

        if #items == 0 then
            v6 = u109 ~= nil
        end

        empty.Visible = v6
        u112.loading.Visible = u109 == nil
        local Y = u112.grid.CanvasPosition.Y
        v6 = 0

        for i = (math.max(0, (math.floor(Y / v4)) - 1)), (math.min(v5 - 1, (math.floor((Y + u112.grid.AbsoluteWindowSize.Y) / v4)) + 1)) do
            v1 = m.cols - 1

            for j = 0, v1 do
                v2 = items[i * m.cols + j + 1]

                if not v2 then
                    break
                end

                v6 = v6 + 1
                bindCard(u112.cards[v6] or newCard(), v2, j * (m.cardW + 6), i * v4)
            end
        end

        local v7 = v6 + 1
        local v8 = #u112.cards

        for k = v7, v8 do
            v3 = u112.cards[k]
            v3.root.Visible = false
            v3.item = nil
        end
    end
end

local function layout()
    -- Line: 438
    -- upvalues: u112 (ref), metrics (val), ModuleBans (val), TextService (val), u156 (ref)
    local label, v1

    if not u112 then
        return
    end

    local v2 = metrics()
    u112.m = v2
    u112.panel.Size = UDim2.fromOffset(v2.w, v2.h)
    local v3 = v2.w - 16
    u112.title.Position = UDim2.fromOffset(8, 8)
    u112.title.Size = UDim2.fromOffset(math.max(0, v3 - v2.header - 6), v2.header)
    u112.title.TextSize = v2.title
    u112.close.Position = UDim2.fromOffset(v2.w - 8 - v2.header, 8)
    u112.close.Size = UDim2.fromOffset(v2.header, v2.header)
    u112.close.TextSize = v2.title
    local v4 = 8 + v2.header + 6
    u112.bar.Position = UDim2.fromOffset(8, v4)
    u112.bar.Size = UDim2.fromOffset(v3, v2.bar)
    local v5 = 0
    local v6 = nil
    local v7 = nil

    for i, j in u112.tabs, v6, v7 do
        j.button.TextSize = v2.body
        label = j.key == "b" and ("Banned %*"):format(ModuleBans.MAX) or j.label
        v1 = TextService:GetTextSize(label, v2.body, Enum.Font.GothamBold, (Vector2.new(1000, v2.bar))).X
            + 24
        j.button.Size = UDim2.fromOffset(math.ceil(v1), v2.bar)

        if j.button.Visible then
            v5 = v5 + (math.ceil(v1) + 4)
        end
    end

    local v8 = math.clamp(v3 - v5 - 6, 120, 320)
    u112.search.Size = UDim2.fromOffset(v8, v2.bar)
    u112.search.TextSize = v2.body
    v8 = v4 + v2.bar + 6
    u112.grid.Position = UDim2.fromOffset(8, v8)
    u112.grid.Size = UDim2.fromOffset(v3, (math.max(0, v2.h - v8 - 8)))

    for k, n in {u112.empty, u112.loading} do
        n.Position = u112.grid.Position
        n.Size = u112.grid.Size
        n.TextSize = v2.body
    end

    v8 = v3 - 4 - 6
    v5 = math.max(1, (math.floor((v8 + 6) / (v2.cardW + 6))))
    v4 = math.floor((v8 - (v5 - 1) * 6) / v5)
    v2.cols = v5
    v2.cardW = v4
    v2.imgH = math.floor(v4 * 0.62)
    v2.nameH = v2.body + 4
    v2.subH = v2.small + 4
    v2.cardH = 5 + v2.imgH + 4 + v2.nameH + v2.subH + 5

    u156()
end

local function setTab(a1) -- Line: 493; upvalues: u112 (ref), paintTabs (val), filter (val), u156 (ref)
    if not u112 then
        return
    end

    u112.tab = a1
    paintTabs()
    filter()

    u112.grid.CanvasPosition = Vector2.zero
    u156()
end

function u33.isOpen() -- Line: 504; upvalues: u112 (ref)
    return u112 ~= nil
end

function u33.close() -- Line: 508; upvalues: u112 (ref), GuiService (val)
    local v1 = u112

    if not v1 then
        return
    end

    u112 = nil

    for i, j in v1.conns do
        j:Disconnect()
    end

    if GuiService.SelectedObject
        and v1.gui
        and GuiService.SelectedObject:IsDescendantOf(v1.gui) then
        GuiService.SelectedObject = nil
    end

    v1.gui:Destroy()
    v1.shade:Destroy()

    local v2 = {}

    for k in v1.selected do
        table.insert(v2, k)
    end

    table.sort(v2)

    if v1.opts.onClose then
        task.spawn(v1.opts.onClose, v2)
    end
end

function u33.open(a1)
    -- Line: 532
    -- upvalues: u112 (ref), u33 (val), LocalPlayer (val), ModuleBans (val), u88 (val), u38 (val), make (val), u97 (val)
    -- upvalues: ReplicatedStorage (val), u83 (val), u63 (val), u53 (val), u102 (val), u43 (val), u73 (val), u101 (val)
    -- upvalues: u58 (val), u68 (val), paintTabs (val), filter (val), u156 (ref), layout (val), UserInputService (val)
    -- upvalues: GuiService (val), u109 (ref)
    local v1, v2

    if u112 then
        u33.close()
    end

    local v3 = a1 or {}
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v4 = {}
    local sanitize = ModuleBans.sanitize
    local selected = v3.selected or {}

    for i, j in sanitize(selected) do
        v4[j] = true
    end

    local v5 = v3.editable == true
    local v6 = {
        Name = "ModuleBansShade",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 6000,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v7 = Instance.new("ScreenGui")

    for k, n in v6 do
        v7[k] = n
    end

    v7.Parent = nil
    local v8 = {
        Name = "Backdrop",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        Selectable = false,
        Modal = true,
        BackgroundColor3 = u88,
        Size = UDim2.fromScale(1, 1),
    }
    v6 = Instance.new("TextButton")

    for m, i5 in v8 do
        v6[m] = i5
    end

    v6.Parent = v7
    local v9 = {
        Name = "ModuleBans",
        ResetOnSpawn = false,
        DisplayOrder = 6001,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    v8 = Instance.new("ScreenGui")

    for i6, i7 in v9 do
        v8[i6] = i7
    end

    v8.Parent = nil
    local v10 = {
        Name = "Panel",
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = u38,
    }
    v9 = Instance.new("Frame")

    for i8, i9 in v10 do
        v9[i8] = i9
    end

    v9.Parent = v8
    pcall(
        make,
        "UIShadow",
        {Transparency = 0.5, Color = u88, BlurRadius = UDim.new(0, 20)},
        v9
    )

    local v11 = {
        Name = "Title",
        BackgroundTransparency = 1,
        FontFace = u97,
        Text = v3.title or "Banned Modules",
    }
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    v11.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u83
    v11.TextXAlignment = Enum.TextXAlignment.Left
    v11.TextTruncate = Enum.TextTruncate.AtEnd
    local u682 = Instance.new("TextLabel")

    for i10, i11 in v11 do
        u682[i10] = i11
    end

    u682.Parent = v9
    v11 = Instance.new("TextButton")

    for i12, i13 in {
        Name = "Close",
        Text = "X",
        AutoButtonColor = true,
        BorderSizePixel = 0,
        FontFace = u97,
        TextColor3 = u63,
        BackgroundColor3 = u53,
    } do
        v11[i12] = i13
    end

    v11.Parent = v9
    local v12 = Instance.new("Frame")

    for i14, i15 in {Name = "Bar", BackgroundTransparency = 1} do
        v12[i14] = i15
    end

    v12.Parent = v9
    local v13 = {Name = "Tabs", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v14 = Instance.new("Frame")

    for i16, i17 in v13 do
        v14[i16] = i17
    end

    v14.Parent = v12
    v13 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
    }
    local UIListLayout = Instance.new("UIListLayout")

    for i18, i19 in v13 do
        UIListLayout[i18] = i19
    end

    UIListLayout.Parent = v14
    v13 = {}
    local v15 = nil
    local v16 = nil

    for i20, i21 in u102, v15, v16 do
        v2 = {
            AutoButtonColor = true,
            BorderSizePixel = 0,
            Name = i21.label,
            Text = i21.label,
            FontFace = u97,
            BackgroundColor3 = u43,
            LayoutOrder = i20,
            Visible = v5 or i21.key == "b",
        }
        v1 = Instance.new("TextButton")

        for i22, i23 in v2 do
            v1[i22] = i23
        end

        v1.Parent = v14
        table.insert(
            v13,
            {key = i21.key, label = i21.label, button = v1}
        )
    end

    local v17 = {
        Name = "Search",
        Text = "",
        PlaceholderText = "Search",
        ClearTextOnFocus = false,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        PlaceholderColor3 = u73,
        FontFace = u101,
        TextColor3 = u63,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        BackgroundColor3 = u58,
    }
    local u279 = Instance.new("TextBox")

    for i24, i25 in v17 do
        u279[i24] = i25
    end

    u279.Parent = v12
    v17 = {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}
    local UIPadding = Instance.new("UIPadding")

    for i26, i27 in v17 do
        UIPadding[i26] = i27
    end

    UIPadding.Parent = u279
    v15 = {
        Name = "Grid",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.4,
        Selectable = false,
        CanvasSize = UDim2.new(),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageColor3 = u68,
        VerticalScrollBarInset = Enum.ScrollBarInset.None,
    }
    local u325 = Instance.new("ScrollingFrame")

    for i28, i29 in v15 do
        u325[i28] = i29
    end

    u325.Parent = v9
    v15 = Instance.new("TextLabel")

    for i30, i31 in {
        Name = "Empty",
        BackgroundTransparency = 1,
        Text = "None",
        Visible = false,
        FontFace = u101,
        TextColor3 = u68,
    } do
        v15[i30] = i31
    end

    v15.Parent = v9
    v16 = Instance.new("TextLabel")

    for i32, i33 in {
        Name = "Loading",
        BackgroundTransparency = 1,
        Text = "Loading",
        Visible = false,
        FontFace = u101,
        TextColor3 = u68,
    } do
        v16[i32] = i33
    end

    v16.Parent = v9
    u112 = {
        query = "",
        opts = v3,
        editable = v5,
        selected = v4,
        tab = if not v5 then "b" else v3.tab or "h",
        items = {},
        cards = {},
        conns = {},
        gui = v8,
        shade = v7,
        panel = v9,
        title = u682,
        close = v11,
        bar = v12,
        tabs = v13,
        search = u279,
        grid = u325,
        empty = v15,
        loading = v16,
    }
    local u408 = u112

    for i34, i35 in v13 do
        table.insert(
            u408.conns,
            (i35.button.Activated:Connect(function()
                -- Line: 692
                -- upvalues: i35 (val), u112 (upval), paintTabs (upval), filter (upval), u156 (upval)
                local key = i35.key

                if not u112 then
                    return
                end

                u112.tab = key
                paintTabs()
                filter()

                u112.grid.CanvasPosition = Vector2.zero
                u156()
            end))
        )
    end

    table.insert(u408.conns, (v11.Activated:Connect(u33.close)))
    table.insert(u408.conns, (v6.Activated:Connect(u33.close)))

    table.insert(
        u408.conns,
        ((u279:GetPropertyChangedSignal("Text")):Connect(function()
            -- Line: 698
            -- upvalues: u112 (upval), u408 (val), u279 (val), filter (upval), u325 (val), u156 (upval)
            if u112 ~= u408 then
                return
            end

            u408.query = u279.Text
            filter()

            u325.CanvasPosition = Vector2.zero
            u156()
        end))
    )

    table.insert(
        u408.conns,
        ((u325:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
            -- Line: 707
            -- upvalues: u112 (upval), u408 (val), u156 (upval)
            if u112 == u408 then
                u156()
            end
        end))
    )

    table.insert(
        u408.conns,
        ((v8:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 712
            -- upvalues: u112 (upval), u408 (val), layout (upval)
            if u112 == u408 then
                layout()
            end
        end))
    )

    table.insert(
        u408.conns,
        ((u325:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
            -- Line: 717
            -- upvalues: u112 (upval), u408 (val), u156 (upval)
            if u112 == u408 then
                u156()
            end
        end))
    )

    v15 = ReplicatedStorage:FindFirstChild("THEME")

    if v15 and v15:IsA("Color3Value") then
        table.insert(
            u408.conns,
            (v15.Changed:Connect(function()
                -- Line: 724
                -- upvalues: u112 (upval), u408 (val), u682 (val), ReplicatedStorage (upval), u83 (upval)
                -- upvalues: paintTabs (upval)
                if u112 == u408 then
                    local THEME = ReplicatedStorage:FindFirstChild("THEME")
                    u682.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u83

                    paintTabs()
                end
            end))
        )
    end

    table.insert(
        u408.conns,
        (UserInputService.InputBegan:Connect(function(a1) -- Line: 731; upvalues: u112 (upval), u408 (val), u33 (upval)
            if u112 == u408 and a1.KeyCode == Enum.KeyCode.ButtonB then
                u33.close()
            end
        end))
    )

    v7.Parent = PlayerGui
    v8.Parent = PlayerGui

    paintTabs()
    layout()
    filter()
    u156()

    if UserInputService.GamepadEnabled and not UserInputService.TouchEnabled then
        GuiService.SelectedObject = v11
    end

    if not u109 then
        task.spawn(function()
            -- Line: 749
            -- upvalues: u33 (upval), u112 (upval), u408 (val), filter (upval), u156 (upval)
            u33.fetch()

            if u112 == u408 then
                filter()
                u156()
            end
        end)
    end

    return true
end

function u33.selected() -- Line: 760; upvalues: u112 (ref)
    local v1

    if not u112 then
        v1 = nil
    else
        v1 = {}

        for i in u112.selected do
            table.insert(v1, i)
        end

        table.sort(v1)

        if not v1 then
            v1 = nil
        end
    end

    return v1
end

local _shared = shared
local equipListWheelZones = shared.equipListWheelZones or {}
_shared.equipListWheelZones = equipListWheelZones

table.insert(
    shared.equipListWheelZones,
    function() -- Line: 765; upvalues: u112 (ref)
        return u112 ~= nil
    end
)

return u33