-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.CustomiseRoom.Panel
-- Decompile time: 262.54 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Theme = require(script.Parent.Style).Theme
local Skin = require(script.Parent.Style).Skin
local Vehicle = require(script.Parent.Vehicle)
local u37 = {}
local u42 = Color3.fromRGB(15, 15, 15)
local u47 = Color3.fromRGB(25, 25, 25)
local u52 = Color3.fromRGB(15, 15, 15)
local u53 = {{id = "colour", text = "Colour"}, {id = "camo", text = "Camo"}, {id = "decor", text = "Decor"}}
local u57 = {{id = "owned", text = "Owned"}, {id = "shop", text = "Shop"}, {id = "unlock", text = "Unlockables"}}
local u61 = {"colour", "camo", "decor", "shop", "unlock"}
local u67 = {colour = "Search colours", camo = "Search camos", decor = "Search decors"}
local u72 = Color3.fromRGB(117, 172, 35)
local u77 = Color3.fromRGB(209, 67, 54)
local u81 = TweenInfo.new(0.1, Enum.EasingStyle.Linear)
local LocalPlayer = Players.LocalPlayer
local u83 = {
    built = false,
    tab = "colour",
    sub = "owned",
    query = "",
    cards = {
        colour = {},
        camo = {},
        decor = {},
        shop = {},
        unlock = {},
    },
    cells = {},
    tabs = {},
    subs = {},
    size = {},
    views = {},
}
local u95 = {}

local function themeColor() -- Line: 55; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
end

local function altColor() -- Line: 60; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    return THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.text2
end

local function round(a1) -- Line: 65
    return (math.floor(a1 + 0.5))
end

local function comma(a1) -- Line: 69
    local v1, v2
    local v3 = tostring((math.floor((tonumber(a1)) or 0)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function listOf(a1) -- Line: 78; upvalues: u83 (val)
    if a1 ~= "decor" then
        return a1
    end

    if u83.sub == "owned" then
        return "decor"
    end

    return u83.sub
end

local function hit(a1) -- Line: 85; upvalues: u83 (val)
    local v1 = true

    if u83.query ~= "" then
        v1 = string.find(string.lower(a1), u83.query, 1, true) ~= nil
    end

    return v1
end

local function make(a1, a2) -- Line: 89; upvalues: u83 (val)
    return u83.skin:make(a1, a2)
end

local function ring(a1) -- Line: 93; upvalues: Theme (val), u83 (val)
    local u12 = u83.skin:make(
        "UIStroke",
        {
            Name = "Ring",
            Transparency = 0.55,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = Theme.black,
            Parent = a1,
        }
    )
    u12:SetAttribute("tone", "keep")

    pcall(function() -- Line: 103; upvalues: u12 (val)
        u12.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        u12.LineJoinMode = Enum.LineJoinMode.Miter
        u12.ZIndex = 10
    end)

    return u12
end

local function mark(a1, a2) -- Line: 111; upvalues: ReplicatedStorage (val), Theme (val)
    local Value

    if not a2 then
        Value = Theme.black
    else
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
            or Theme.black
    end

    a1.Color = Value
    a1.Thickness = if not a2 then 1 else 2
    a1.Transparency = if not a2 then 0.55 else 0
end

local function label(a1) -- Line: 117; upvalues: Theme (val), make (val)
    a1.BackgroundTransparency = 1
    a1.BorderSizePixel = 0
    local FontFace = a1.FontFace or Theme.bold
    a1.FontFace = FontFace
    local TextColor3 = a1.TextColor3 or Theme.text
    a1.TextColor3 = TextColor3
    local TextTruncate = a1.TextTruncate or Enum.TextTruncate.AtEnd
    a1.TextTruncate = TextTruncate

    return make("TextLabel", a1)
end

local function button(a1, a2) -- Line: 126; upvalues: Theme (val), u83 (val)
    a1.AutoButtonColor = false
    a1.BorderSizePixel = 0
    local BackgroundColor3 = a1.BackgroundColor3 or Theme.raised
    a1.BackgroundColor3 = BackgroundColor3
    local FontFace = a1.FontFace or Theme.bold
    a1.FontFace = FontFace
    local TextColor3 = a1.TextColor3 or Theme.text
    a1.TextColor3 = TextColor3
    a1.Text = a1.Text or ""
    local v1 = u83.skin:make("TextButton", a1)

    u83.skin:lift(v1, a2, true)

    return v1
end

local function closeButton(a1, a2) -- Line: 138; upvalues: u83 (val)
    local v1 = u83.skin:make(
        "TextButton",
        {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Name = a2,
            Parent = a1,
        }
    )
    u83.skin:closeX(v1)

    return v1
end

local function turnIcon(a1, a2, a3, a4, a5) -- Line: 151; upvalues: u83 (val), u95 (val)
    local v1 = u83.skin:make(
        "ImageButton",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Name = a2,
            Image = a3,
            ImageColor3 = a5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(a4, 0.5),
            Size = UDim2.fromScale(0.5, 0.7),
            ScaleType = Enum.ScaleType.Fit,
            Parent = a1,
        }
    )
    v1:SetAttribute("tone", "keep")

    u95.paint[v1] = a5

    return v1
end

local function fitCamera(a1, a2) -- Line: 169
    local Camera = a1:FindFirstChildOfClass("Camera") or Instance.new("Camera")
    Camera.FieldOfView = 20
    Camera.Parent = a1
    a1.CurrentCamera = Camera
    local BoundingBox, BoundingBox_2 = a2:GetBoundingBox()
    local v1 = BoundingBox_2.Magnitude * 0.5
        / math.sin((math.rad(Camera.FieldOfView * 0.5)))
        * 1.05
    Camera.CFrame = CFrame.lookAt(BoundingBox.Position + (BoundingBox.LookVector * -1 + BoundingBox.RightVector * 0.8 + Vector3.new(0, 0.6000000238418579, 0)).Unit * v1, BoundingBox.Position)
end

local function decorView(a1, a2) -- Line: 181; upvalues: u83 (val), Vehicle (val), fitCamera (val)
    local v1 = u83.skin:make(
        "ViewportFrame",
        {
            Name = "view",
            BackgroundTransparency = 1,
            LightDirection = Vector3.new(-1, -1, -0.5),
            Ambient = Color3.fromRGB(200, 200, 200),
            LightColor = Color3.fromRGB(255, 255, 255),
            Parent = a1,
        }
    )
    v1:SetAttribute("tone", "keep")

    local v2 = Vehicle.decorModel(a2, nil)

    if v2 then
        v2.Parent = v1
        fitCamera(v1, v2)
    end

    return v1
end

local function card(a1, a2)
    -- Line: 199
    -- upvalues: u83 (val), u47 (val), u95 (val), u52 (val), Theme (val), ring (val)
    local v1, v2, v3
    local v4 = u83.cards[a1][a2]

    if v4 then
        return v4
    end

    local v5 = {
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Name = a2,
        BackgroundColor3 = u47,
        Parent = u95.lists[a1],
    }
    local v6 = u83.skin:make("TextButton", v5)

    if a1 == "colour" then
        v1 = {Name = "face", BorderSizePixel = 0, Parent = v6}
        v5 = u83.skin:make("Frame", v1)
    elseif a1 ~= "camo" then
        v1 = {Name = "face", BorderSizePixel = 0, BackgroundColor3 = u52, Parent = v6}
        v5 = u83.skin:make("Frame", v1)
    else
        v1 = {
            Name = "face",
            BorderSizePixel = 0,
            BackgroundColor3 = u52,
            ScaleType = Enum.ScaleType.Crop,
            Parent = v6,
        }
        v5 = u83.skin:make("ImageLabel", v1)
    end

    v5:SetAttribute("tone", "keep")

    local v7 = {
        Name = "alt",
        Text = "",
        TextScaled = true,
        TextWrapped = true,
        Visible = false,
        TextColor3 = Theme.text2,
        TextTruncate = Enum.TextTruncate.None,
        Parent = v5,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace = v7.FontFace or Theme.bold
    v7.FontFace = FontFace
    local TextColor3 = v7.TextColor3 or Theme.text
    v7.TextColor3 = TextColor3
    local TextTruncate = v7.TextTruncate or Enum.TextTruncate.AtEnd
    v7.TextTruncate = TextTruncate
    v1 = u83.skin:make("TextLabel", v7)
    v7 = {MaxTextSize = 12, MinTextSize = 6, Parent = v1}

    u83.skin:make("UITextSizeConstraint", v7)

    v7 = nil

    if a1 == "colour" or a1 == "camo" then
        v2 = {
            Name = "lock",
            BorderSizePixel = 0,
            BackgroundTransparency = 0.45,
            ZIndex = 2,
            Visible = false,
            BackgroundColor3 = Theme.panel,
            Size = UDim2.fromScale(1, 1),
            Parent = v5,
        }
        v7 = u83.skin:make("Frame", v2)

        v7:SetAttribute("tone", "keep")

        v3 = {
            Name = "text",
            Text = "Locked",
            TextScaled = true,
            ZIndex = 3,
            TextTruncate = Enum.TextTruncate.None,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.3),
            Parent = v7,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }
        local FontFace_2 = v3.FontFace or Theme.bold
        v3.FontFace = FontFace_2
        local TextColor3_2 = v3.TextColor3 or Theme.text
        v3.TextColor3 = TextColor3_2
        local TextTruncate_2 = v3.TextTruncate or Enum.TextTruncate.AtEnd
        v3.TextTruncate = TextTruncate_2
        v3 = {MaxTextSize = 14, MinTextSize = 7}
        v3.Parent = u83.skin:make("TextLabel", v3)

        u83.skin:make("UITextSizeConstraint", v3)
    end

    v3 = {
        Name = "name",
        TextColor3 = Theme.text2,
        Parent = v6,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace_3 = v3.FontFace or Theme.bold
    v3.FontFace = FontFace_3
    local TextColor3_3 = v3.TextColor3 or Theme.text
    v3.TextColor3 = TextColor3_3
    local TextTruncate_3 = v3.TextTruncate or Enum.TextTruncate.AtEnd
    v3.TextTruncate = TextTruncate_3
    v2 = u83.skin:make("TextLabel", v3)

    if a1 == "shop" or a1 == "unlock" then
        local v8 = {
            Name = "info",
            TextScaled = true,
            TextWrapped = true,
            TextColor3 = Theme.text2,
            TextTruncate = Enum.TextTruncate.None,
            Parent = v6,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }
        local FontFace_4 = v8.FontFace or Theme.bold
        v8.FontFace = FontFace_4
        local TextColor3_4 = v8.TextColor3 or Theme.text
        v8.TextColor3 = TextColor3_4
        local TextTruncate_4 = v8.TextTruncate or Enum.TextTruncate.AtEnd
        v8.TextTruncate = TextTruncate_4
        v8 = {
            Name = "fit",
            MaxTextSize = 13,
            MinTextSize = 7,
            Parent = u83.skin:make("TextLabel", v8),
        }

        u83.skin:make("UITextSizeConstraint", v8)
    end

    local u320 = {
        button = v6,
        face = v5,
        name = v2,
        alt = v1,
        info = nil,
        lock = v7,
        ring = ring(v6),
        key = a2,
    }
    u83.cards[a1][a2] = u320

    u83.skin:connect(
        v6.Activated,
        function() -- Line: 272; upvalues: u83 (upval), u320 (ref)
            if u83.ctx and u320.pick then
                u320.pick()
            end
        end
    )

    return u320
end

local function cell(a1) -- Line: 280; upvalues: u83 (val), u47 (val), u95 (val), ring (val)
    local v1 = u83.cells[a1]

    if v1 then
        return v1
    end

    local v2 = {
        BorderSizePixel = 0,
        Active = true,
        Name = "placed" .. a1,
        BackgroundColor3 = u47,
        LayoutOrder = a1,
        Parent = u95.strip,
    }
    local v3 = u83.skin:make("Frame", v2)
    local v4 = {Name = "holder", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = v3}
    v2 = u83.skin:make("Frame", v4)
    local v5 = {
        Name = "rem",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Parent = v3,
    }
    local u40 = u83.skin:make("TextButton", v5)

    u83.skin:closeX(u40)

    u40.AnchorPoint = Vector2.new(1, 0)
    u40.Position = UDim2.fromScale(1, 0)
    u40.ZIndex = 5
    local u60 = {frame = v3, holder = v2, rem = u40, ring = ring(v3)}
    u83.cells[a1] = u60

    u83.skin:connect(
        v3.MouseEnter,
        function() -- Line: 300; upvalues: u60 (ref), u83 (upval), u40 (val)
            u60.hovered = true

            if not u83.model.touch then
                u40.Visible = true
            end

            if u60.entry and u83.ctx then
                u83.ctx.hover(u60.entry)
            end
        end
    )

    u83.skin:connect(
        v3.MouseLeave,
        function() -- Line: 309; upvalues: u60 (ref), u83 (upval), u40 (val)
            u60.hovered = false

            if not u83.model.touch then
                u40.Visible = false
            end

            if u83.ctx then
                u83.ctx.hover(nil)
            end
        end
    )

    u83.skin:connect(
        u40.Activated,
        function() -- Line: 318; upvalues: u60 (ref), u83 (upval)
            if u60.entry and u83.ctx then
                u83.ctx.remove(u60.entry)
            end
        end
    )

    return u60
end

local function tabFace(a1, a2) -- Line: 326; upvalues: u83 (val), ReplicatedStorage (val), Theme (val)
    return function(a1_2, a2_2)
        -- Line: 327
        -- upvalues: u83 (upval), a2 (val), a1 (val), ReplicatedStorage (upval), Theme (upval)
        if u83[a2 or "tab"] ~= a1 then
            if a1_2 == Enum.GuiState.Press then
                return Theme.raisedPress
            end

            if a1_2 == Enum.GuiState.Hover then
                return Theme.raisedHover
            end

            return Theme.raised
        end

        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent

        if a1_2 == Enum.GuiState.Press then
            return Value:Lerp(Theme.black, 0.2)
        end

        if a1_2 == Enum.GuiState.Hover then
            return Value:Lerp(Theme.text, 0.12)
        end

        return Value
    end
end

local function reset() -- Line: 346; upvalues: u83 (val), u95 (val)
    if u83.skin then
        u83.skin:revert()
    end

    if u83.gui then
        u83.gui:Destroy()
    end

    u83.built = false
    u83.gui = nil
    u83.skin = nil
    u83.cards = {
        colour = {},
        camo = {},
        decor = {},
        shop = {},
        unlock = {},
    }
    u83.cells = {}
    u83.tabs = {}
    u83.subs = {}
    u83.hover = nil
    u83.query = ""

    table.clear(u95)
end

local function clearSearch() -- Line: 365; upvalues: u83 (val), u95 (val)
    u83.query = ""

    if u95.search then
        u95.search:ReleaseFocus()

        u95.search.Text = ""
    end
end

function u37.build(a1)
    -- Line: 373
    -- upvalues: u83 (val), LocalPlayer (val), reset (val), Skin (val), u42 (val), u95 (val), Theme (val), u53 (val)
    -- upvalues: button (val), ReplicatedStorage (val), u37 (val), u57 (val), u67 (val), u47 (val), ring (val)
    -- upvalues: u61 (val), turnIcon (val), UserInputService (val)
    local v1, v2, v3

    if u83.built then
        if not u83.gui or not u83.gui:IsDescendantOf(LocalPlayer) then
            reset()
        end
    end

    if u83.built then
        u83.ctx = a1
        return u83.gui
    end

    u83.built = true
    u83.ctx = a1
    u83.skin = Skin.new()
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local spawn = PlayerGui:FindFirstChild("spawn")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "customise"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 0
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false

    if spawn then
        ScreenGui.IgnoreGuiInset = spawn.IgnoreGuiInset
        ScreenGui.ScreenInsets = spawn.ScreenInsets
    end

    ScreenGui.Parent = PlayerGui
    u83.gui = ScreenGui
    local v4 = {
        Name = "panel",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        Active = true,
        BackgroundColor3 = u42,
        Parent = ScreenGui,
    }
    local v5 = u83.skin:make("Frame", v4)

    u83.skin:shadow(v5, nil, true)

    u95.panel = v5
    v4 = u95
    local v6 = {
        Name = "title",
        Text = "Customise",
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v5,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace = v6.FontFace or Theme.bold
    v6.FontFace = FontFace
    local TextColor3 = v6.TextColor3 or Theme.text
    v6.TextColor3 = TextColor3
    local TextTruncate = v6.TextTruncate or Enum.TextTruncate.AtEnd
    v6.TextTruncate = TextTruncate
    v4.title = u83.skin:make("TextLabel", v6)
    v4 = u95
    v6 = {
        Name = "close",
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Parent = v5,
    }
    local v7 = u83.skin:make("TextButton", v6)

    u83.skin:closeX(v7)

    v4.close = v7
    u83.skin:connect(
        u95.close.Activated,
        function() -- Line: 412; upvalues: u83 (upval)
            if u83.ctx then
                u83.ctx.close()
            end
        end
    )

    for i, j in u53 do
        v2 = {Name = j.id, Text = j.text, LayoutOrder = i, Parent = v5}
        local id_2 = j.id
        local u835 = nil
        v1 = button(
            v2,
            function(a1, a2)
                -- Line: 327
                -- upvalues: u83 (upval), u835 (val), id_2 (val), ReplicatedStorage (upval), Theme (upval)
                if u83[u835 or "tab"] ~= id_2 then
                    if a1 == Enum.GuiState.Press then
                        return Theme.raisedPress
                    end

                    if a1 == Enum.GuiState.Hover then
                        return Theme.raisedHover
                    end

                    return Theme.raised
                end

                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
                    or Theme.accent

                if a1 == Enum.GuiState.Press then
                    return Value:Lerp(Theme.black, 0.2)
                end

                if a1 == Enum.GuiState.Hover then
                    return Value:Lerp(Theme.text, 0.12)
                end

                return Value
            end
        )
        u83.tabs[j.id] = v1

        u83.skin:connect(
            v1.Activated,
            function() -- Line: 421; upvalues: u37 (upval), j (val)
                u37.setTab(j.id)
            end
        )
    end

    for k, n in u57 do
        v2 = {
            Visible = false,
            Name = n.id,
            Text = n.text,
            LayoutOrder = k,
            Parent = v5,
        }
        local id = n.id
        local u815 = "sub"
        v3 = button(
            v2,
            function(a1, a2)
                -- Line: 327
                -- upvalues: u83 (upval), u815 (val), id (val), ReplicatedStorage (upval), Theme (upval)
                if u83[u815 or "tab"] ~= id then
                    if a1 == Enum.GuiState.Press then
                        return Theme.raisedPress
                    end

                    if a1 == Enum.GuiState.Hover then
                        return Theme.raisedHover
                    end

                    return Theme.raised
                end

                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
                    or Theme.accent

                if a1 == Enum.GuiState.Press then
                    return Value:Lerp(Theme.black, 0.2)
                end

                if a1 == Enum.GuiState.Hover then
                    return Value:Lerp(Theme.text, 0.12)
                end

                return Value
            end
        )
        u83.subs[n.id] = v3

        u83.skin:connect(
            v3.Activated,
            function() -- Line: 429; upvalues: u37 (upval), n (val)
                u37.setSub(n.id)
            end
        )
    end

    v4 = u95
    v6 = {
        Name = "search",
        Text = "",
        ClearTextOnFocus = false,
        BorderSizePixel = 0,
        PlaceholderText = u67[u83.tab],
        PlaceholderColor3 = Theme.hint,
        BackgroundColor3 = u47,
        FontFace = Theme.medium,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = v5,
    }
    v4.search = u83.skin:make("TextBox", v6)
    v4 = u95
    v6 = {Parent = u95.search}
    v4.searchPad = u83.skin:make("UIPadding", v6)
    u95.searchRing = ring(u95.search)

    u83.skin:connect(
        u95.search.Focused,
        function() -- Line: 450; upvalues: u95 (upval), ReplicatedStorage (upval), Theme (upval)
            local searchRing = u95.searchRing
            local THEME = ReplicatedStorage:FindFirstChild("THEME")
            local Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
            searchRing.Color = Value
            searchRing.Thickness = 2
            searchRing.Transparency = 0
        end
    )

    u83.skin:connect(
        u95.search.FocusLost,
        function() -- Line: 453; upvalues: u95 (upval), Theme (upval)
            local searchRing = u95.searchRing
            searchRing.Color = Theme.black
            searchRing.Thickness = 1
            searchRing.Transparency = 0.55
        end
    )

    u83.skin:connect(
        u95.search:GetPropertyChangedSignal("Text"),
        function() -- Line: 456; upvalues: u95 (upval), u83 (upval), u37 (upval)
            local v1 = string.lower(string.match(u95.search.Text, "^%s*(.-)%s*$"))

            if v1 ~= u83.query then
                u83.query = v1
                u37.render()
            end
        end
    )

    v4 = u95
    v6 = {
        Name = "empty",
        Text = "No matches",
        Visible = false,
        TextColor3 = Theme.text2,
        Parent = v5,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace_2 = v6.FontFace or Theme.bold
    v6.FontFace = FontFace_2
    local TextColor3_2 = v6.TextColor3 or Theme.text
    v6.TextColor3 = TextColor3_2
    local TextTruncate_2 = v6.TextTruncate or Enum.TextTruncate.AtEnd
    v6.TextTruncate = TextTruncate_2
    v4.empty = u83.skin:make("TextLabel", v6)
    u95.lists = {}

    for m, i5 in u61 do
        v2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            Visible = false,
            Name = i5 .. "list",
            ScrollBarImageColor3 = Theme.hint,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            ElasticBehavior = Enum.ElasticBehavior.Never,
            Parent = v5,
        }
        v3 = u83.skin:make("ScrollingFrame", v2)
        v2 = {
            Name = "grid",
            SortOrder = Enum.SortOrder.LayoutOrder,
            CellPadding = UDim2.fromOffset(5, 5),
            Parent = v3,
        }

        u83.skin:make("UIGridLayout", v2)

        v2 = {PaddingRight = UDim.new(0, 4), Parent = v3}
        u83.skin:make("UIPadding", v2)

        u95.lists[i5] = v3
    end

    v6 = {
        Name = "foot",
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 2,
        Parent = v5,
    }
    u95.foot = u83.skin:make("Frame", v6)
    v4 = u95
    v6 = {
        Name = "limit",
        Text = "0/4",
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.None,
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(1, 0),
        Parent = u95.foot,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace_3 = v6.FontFace or Theme.bold
    v6.FontFace = FontFace_3
    local TextColor3_3 = v6.TextColor3 or Theme.text
    v6.TextColor3 = TextColor3_3
    local TextTruncate_3 = v6.TextTruncate or Enum.TextTruncate.AtEnd
    v6.TextTruncate = TextTruncate_3
    v4.limit = u83.skin:make("TextLabel", v6)
    v4 = u95
    v6 = {
        Name = "none",
        Text = "No decorations placed!",
        TextColor3 = Theme.text2,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = u95.foot,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }
    local FontFace_4 = v6.FontFace or Theme.bold
    v6.FontFace = FontFace_4
    local TextColor3_4 = v6.TextColor3 or Theme.text
    v6.TextColor3 = TextColor3_4
    local TextTruncate_4 = v6.TextTruncate or Enum.TextTruncate.AtEnd
    v6.TextTruncate = TextTruncate_4
    v4.none = u83.skin:make("TextLabel", v6)
    v4 = u95
    v6 = {Name = "rotation", BackgroundTransparency = 1, Visible = false, Parent = u95.foot}
    v4.turn = u83.skin:make("Frame", v6)
    v4 = {
        Name = "Rot",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.9, 0.9),
        Parent = u95.turn,
    }
    v5 = u83.skin:make("Frame", v4)
    u95.paint = {}
    v4 = u95
    local THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
    v4.circ = turnIcon(v5, "Circ", "rbxassetid://11704274115", 0.25, THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value or Theme.text2)
    v4 = u95
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    v4.hexag = turnIcon(v5, "Hexag", "rbxassetid://11704272004", 0.75, THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent)
    v4 = u95
    v6 = {
        Name = "tooltip",
        Text = "Decor Rotation Mode",
        BorderSizePixel = 0,
        TextScaled = true,
        ZIndex = 1000,
        Visible = false,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(1, -0.25),
        Size = UDim2.fromScale(2.5, 0.5),
        BackgroundColor3 = Theme.panel,
        FontFace = Theme.bold,
        TextColor3 = Theme.text,
        Parent = v5,
    }
    v4.tip = u83.skin:make("TextLabel", v6)
    v4 = {
        PaddingLeft = UDim.new(0.05, 0),
        PaddingRight = UDim.new(0.05, 0),
        PaddingTop = UDim.new(0.1, 0),
        PaddingBottom = UDim.new(0.1, 0),
        Parent = u95.tip,
    }

    u83.skin:make("UIPadding", v4)

    v4 = u95
    v6 = {
        Name = "strip",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.hint,
        ScrollingDirection = Enum.ScrollingDirection.X,
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        CanvasSize = UDim2.new(),
        ElasticBehavior = Enum.ElasticBehavior.Never,
        Parent = u95.foot,
    }
    v4.strip = u83.skin:make("ScrollingFrame", v6)
    v4 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 5),
        Parent = u95.strip,
    }

    u83.skin:make("UIListLayout", v4)

    v4 = u95
    v6 = {Name = "keys", BackgroundTransparency = 1, Visible = false, Parent = u95.foot}
    v4.keys = u83.skin:make("Frame", v6)
    u95.left = button({Name = "left", Text = "◀", Parent = u95.keys})
    u95.right = button({Name = "right", Text = "▶", Parent = u95.keys})
    u95.place = button(
        {Name = "place", Text = "Place", Parent = u95.keys},
        function(a1) -- Line: 563; upvalues: u83 (upval), ReplicatedStorage (upval), Theme (upval)
            if u83.model and u83.model.ready then
                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
                    or Theme.accent

                if a1 == Enum.GuiState.Press then
                    return Value:Lerp(Theme.black, 0.2)
                end

                return Value
            end

            return Theme.raised
        end
    )
    u95.stop = button(
        {Name = "stop", Text = "Stop Placing", Visible = false, Parent = u95.foot},
        function(a1) -- Line: 573; upvalues: Theme (upval)
            if a1 == Enum.GuiState.Press then
                return Theme.danger:Lerp(Theme.black, 0.2)
            end

            if a1 == Enum.GuiState.Hover then
                return Theme.danger:Lerp(Theme.text, 0.1)
            end

            return Theme.danger
        end
    )
    u95.see = button(
        {Name = "transparency", Text = "Transparency", Visible = false, Parent = u95.foot},
        function(a1) -- Line: 581; upvalues: u83 (upval), ReplicatedStorage (upval), Theme (upval)
            if u83.model and u83.model.see then
                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
                    or Theme.accent

                if a1 == Enum.GuiState.Press then
                    return Value:Lerp(Theme.black, 0.2)
                end

                if a1 == Enum.GuiState.Hover then
                    return Value:Lerp(Theme.text, 0.12)
                end

                return Value
            end

            if a1 == Enum.GuiState.Press then
                return Theme.raisedPress
            end

            if a1 == Enum.GuiState.Hover then
                return Theme.raisedHover
            end

            return Theme.raised
        end
    )

    for i6, i7 in {[u95.left] = -1, [u95.right] = 1} do
        u83.skin:connect(
            i6.InputBegan,
            function(a1) -- Line: 599; upvalues: u83 (upval), i7 (val), u95 (upval)
                local UserInputType = a1.UserInputType

                if UserInputType ~= Enum.UserInputType.Touch
                    and UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                u83.ctx.turn(i7)

                local u9 = {dir = i7, input = a1}
                u9.at = os.clock() + 0.35
                u83.hold = u9

                task.spawn(function() -- Line: 607; upvalues: u83 (upval), u9 (val), u95 (upval)
                    while u83.hold == u9 do
                        if not u95.keys.Visible then
                            break
                        end

                        if u9.at <= (os.clock()) then
                            u9.at = os.clock() + 0.2
                            u83.ctx.turn(u9.dir)
                        end

                        task.wait()
                    end

                    if u83.hold == u9 then
                        u83.hold = nil
                    end
                end)
            end
        )
    end

    u83.skin:connect(
        UserInputService.InputEnded,
        function(a1) -- Line: 621; upvalues: u83 (upval)
            if u83.hold and u83.hold.input == a1 then
                u83.hold = nil
            end
        end
    )

    u83.skin:connect(
        u95.place.Activated,
        function() -- Line: 626; upvalues: u83 (upval)
            u83.ctx.place()
        end
    )

    local u615 = {}

    for i8, i9 in {[u95.circ] = true, [u95.hexag] = false} do
        u83.skin:connect(
            i8.Activated,
            function() -- Line: 631; upvalues: u83 (upval), i9 (val)
                u83.ctx.smooth(i9)
            end
        )

        u83.skin:connect(
            i8.MouseEnter,
            function() -- Line: 634; upvalues: u615 (val), i8 (val), u95 (upval)
                u615[i8] = true
                u95.tip.Visible = true
            end
        )

        u83.skin:connect(
            i8.MouseLeave,
            function() -- Line: 638; upvalues: u615 (val), i8 (val), u95 (upval)
                u615[i8] = nil
                u95.tip.Visible = next(u615) ~= nil
            end
        )
    end

    u83.skin:connect(
        u95.stop.Activated,
        function() -- Line: 643; upvalues: u83 (upval)
            u83.ctx.stop()
        end
    )

    u83.skin:connect(
        u95.see.Activated,
        function() -- Line: 646; upvalues: u83 (upval)
            u83.ctx.see()
        end
    )

    u83.skin:connect(
        ScreenGui:GetPropertyChangedSignal("AbsoluteSize"),
        function() -- Line: 650; upvalues: u37 (upval)
            u37.layout()
        end
    )

    u83.skin:connect(
        u95.limit:GetPropertyChangedSignal("AbsoluteSize"),
        function() -- Line: 653; upvalues: u95 (upval), u83 (upval)
            u95.none.Size = UDim2.new(1, -(u95.limit.AbsoluteSize.X + 5 + (u83.size.turn or 0)), 0, u95.none.Size.Y.Offset)
        end
    )

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        u83.skin:connect(
            CurrentCamera:GetPropertyChangedSignal("ViewportSize"),
            function() -- Line: 658; upvalues: u37 (upval)
                u37.layout()
            end
        )
    end

    for i10, i11 in {"THEME", "THEME_ALT"} do
        v4 = ReplicatedStorage:FindFirstChild(i11)

        if v4 and v4:IsA("Color3Value") then
            u83.skin:connect(
                v4.Changed,
                function() -- Line: 665; upvalues: u37 (upval)
                    u37.render()
                end
            )
        end
    end

    return ScreenGui
end

local function screenTop() -- Line: 673; upvalues: LocalPlayer (val), u83 (val)
    local Attribute, v1, v2
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local spawn = PlayerGui and PlayerGui:FindFirstChild("spawn")
    local top = spawn and spawn:FindFirstChild("top")
    local v3 = 0

    if top and top:IsA("GuiObject") and top.Visible then
        v1 = top.AbsolutePosition.Y + top.AbsoluteSize.Y
        v3 = v1 - (u83.gui and u83.gui.AbsolutePosition.Y or 0)
    end

    local GameGui = PlayerGui and PlayerGui:FindFirstChild("GameGui")
    local AbsolutePosition = u83.gui.AbsolutePosition
    v1 = {}
    v1[1] = "progress"
    v1[2] = "extra"
    local v4 = nil
    local v5 = nil

    for i, j in v1, v4, v5 do
        v2 = GameGui and GameGui:FindFirstChild(j)

        if v2 and v2:IsA("GuiObject") and v2.Visible and 0 < v2.AbsoluteSize.X then
            Attribute = v2:GetAttribute("compactLeft")

            if (not (type(Attribute) ~= "number") and Attribute or v2.AbsolutePosition.X)
                - AbsolutePosition.X
                < (u83.size.x or 0) + (u83.size.w or 0) + 8 then
                v3 = math.max(v3, v2.AbsolutePosition.Y - AbsolutePosition.Y + v2.AbsoluteSize.Y)
            end
        end
    end

    return (math.max(v3, 0))
end

function u37.layout()
    -- Line: 696
    -- upvalues: u83 (val), LocalPlayer (val), screenTop (val), u95 (val), ReplicatedStorage (val), Theme (val)
    -- upvalues: u53 (val), u57 (val)
    if not u83.gui then
        return
    end

    local AbsoluteSize = u83.gui.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local fromOffset_7, sub, tab, v1, v2, v3, v4, v5, v6
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local spawn = PlayerGui and PlayerGui:FindFirstChild("spawn")
        local v7 = spawn and spawn:GetAttribute("safel") or 0
        local v8 = AbsoluteSize.Y < 520
        local v9 = math.clamp(math.floor(AbsoluteSize.Y * 0.04 + 0.5), 24, 40)
        local v10 = v8
            and math.clamp(math.floor(AbsoluteSize.X * 0.36 + 0.5), 220, 300)
            or math.clamp(math.floor(AbsoluteSize.X * 0.24 + 0.5), 300, 440)
        local v11 = v7 + 8
        local size = u83.size
        local size_2 = u83.size
        size.x = v11
        size_2.w = v10
        v7 = screenTop() + 8
        local v12 = AbsoluteSize.Y - v7 - 8
        u83.size.row = v9
        u83.size.phone = v8
        local panel = u95.panel
        panel.Position = UDim2.fromOffset(v11, v7)
        panel.Size = UDim2.fromOffset(v10, v12)
        v11 = v10 - 10
        v7 = math.max(11, (math.floor(v9 * 0.45 + 0.5)))
        u95.title.Position = UDim2.fromOffset(5, 5)
        u95.title.Size = UDim2.fromOffset(v11 - v9 - 5, v9)
        u95.title.TextSize = math.max(12, (math.floor(v9 * 0.55 + 0.5)))
        local title_3 = u95.title
        local v13 = ReplicatedStorage:FindFirstChild("THEME")
        local Value = v13 and v13:IsA("Color3Value") and v13.Value or Theme.accent
        title_3.TextColor3 = Value
        u95.close.Position = UDim2.fromOffset(v10 - 5 - v9, 5)
        u95.close.Size = UDim2.fromOffset(v9, v9)
        v10 = v9 + 5 + 5
        local v14 = math.floor((v11 - (#u53 - 1) * 5) / #u53)
        local v15 = v11 - (#u53 - 1) * 5 - v14 * #u53
        local v16 = 5
        local v17 = nil
        local v18 = nil

        for i, j in u53, v17, v18 do
            v1 = u83.tabs[j.id]
            v2 = v14 + (if not (i <= v15) then 0 else 1)
            v1.Position = UDim2.fromOffset(v16, v10)
            v1.Size = UDim2.fromOffset(v2, v9)
            v1.TextSize = v7
            v16 = v16 + (v2 + 5)
        end

        v16 = math.floor(v9 * 0.85 + 0.5)
        v15 = u83.tab == "decor"
        v14 = math.floor((v11 - (#u57 - 1) * 5) / #u57)
        local v19 = 5
        v18 = nil
        local v20 = nil

        for k, n in u57, v18, v20 do
            v2 = u83.subs[n.id]
            v6 = v11 - (#u57 - 1) * 5
            v3 = v14 + (if not (k <= v6 - v14 * #u57) then 0 else 1)
            v2.Visible = v15
            v2.Position = UDim2.fromOffset(v19, v10 + v9 + 5)
            v2.Size = UDim2.fromOffset(v3, v16)
            v2.TextSize = math.max(10, (math.floor(v16 * 0.45 + 0.5)))
            v19 = v19 + (v3 + 5)
        end

        v14 = math.floor((v11 - 4 - 5 * ((if not v8 then 4 else 3) - 1)) / v19)
        v19 = math.max(12, (math.floor(v14 * 0.2 + 0.5)))
        u83.size.cell = v14
        v18 = nil
        v20 = nil

        for m, i5 in u95.lists, v18, v20 do
            v8 = i5:FindFirstChild("grid")
            v2 = true

            if m ~= "shop" then
                v2 = m == "unlock"
            end

            v8.CellSize = UDim2.fromOffset(v14, v14 + v19 * (if not v2 then 1 else 2))
            v3 = u83.cards[m]
            v4 = nil
            v5 = nil

            for i6, i7 in v3, v4, v5 do
                i7.face.Position = UDim2.fromOffset(5, 5)
                i7.face.Size = UDim2.new(1, -10, 0, v14 - 10)
                i7.alt.Size = UDim2.new(1, -4, 1, -4)
                i7.alt.Position = UDim2.fromOffset(2, 2)
                i7.name.Position = UDim2.fromOffset(5, v14 - 5 + 2)
                i7.name.Size = UDim2.new(1, -10, 0, v19 - 2)
                i7.name.TextSize = math.clamp(math.floor(v19 * 0.7 + 0.5), 9, 13)

                if i7.info then
                    i7.info.Position = UDim2.fromOffset(5, v14 - 5 + v19)
                    i7.info.Size = UDim2.new(1, -10, 0, v19 - 2)
                    i7.info.fit.MaxTextSize = i7.name.TextSize
                end

                v2 = i7.face:FindFirstChild("view")

                if v2 then
                    v2.Size = UDim2.fromScale(1, 1)
                end
            end
        end

        v17 = v10 + v9 + 5
        v18 = v15 and v16 + 5 or 0
        v19 = v17 + v18
        u95.search.Position = UDim2.fromOffset(5, v19)
        u95.search.Size = UDim2.fromOffset(v11, v16)
        u95.search.TextSize = math.max(10, (math.floor(v16 * 0.45 + 0.5)))
        u95.searchPad.PaddingLeft = UDim.new(0, (math.floor(v16 * 0.35 + 0.5)))
        u95.searchPad.PaddingRight = u95.searchPad.PaddingLeft
        v19 = v19 + (v16 + 5)
        u95.empty.Position = UDim2.fromOffset(5, v19)
        u95.empty.Size = UDim2.fromOffset(v11, v9)
        u95.empty.TextSize = v7
        v16 = 0

        if u83.tab == "decor" and u95.foot.Visible then
            local model = u83.model and u83.model.placing
            local model_2 = u83.model and u83.model.touch
            v17 = math.clamp(math.floor(v14 * 0.8 + 0.5), 34, 64)
            v18 = math.max(14, (math.floor(v9 * 0.6 + 0.5)))
            v20 = if not model_2 then math.floor(v9 * 1.4 + 0.5) else 0
            local v21 = model_2 and v18 or v9
            u83.size.turn = if not model_2 then v20 + 5 else 0
            local model_3 = u83.model
                and u83.model.placed and #u83.model.placed > 0
            v2 = model_3 and v17 + 5 + 3 or 0
            v3 = v21 + v2

            if not model then
                v4 = 0
            else
                v5 = v9 + 5
                v4 = v5 * (if not model_2 then 1 else 2) or 0
            end

            v16 = v3 + v4
            u95.foot.Position = UDim2.fromOffset(5, v12 - 5 - v16)
            u95.foot.Size = UDim2.fromOffset(v11, v16)
            u95.none.TextSize = math.max(10, (math.floor(v18 * 0.75 + 0.5)))
            u95.limit.TextSize = u95.none.TextSize
            u95.limit.Position = UDim2.new(1, -u83.size.turn, 0, 0)
            u95.limit.Size = UDim2.fromOffset(0, v21)
            u95.none.Position = UDim2.fromOffset(0, 0)
            u95.none.Size = UDim2.new(1, -(u95.limit.AbsoluteSize.X + 5 + u83.size.turn), 0, v21)
            u95.turn.Visible = not model_2
            u95.turn.Position = UDim2.new(1, -v20, 0, 0)
            u95.turn.Size = UDim2.fromOffset(v20, v21)
            u95.strip.Visible = model_3 == true
            u95.strip.Position = UDim2.fromOffset(0, v21 + 5)
            u95.strip.Size = UDim2.new(1, 0, 0, v17 + 3)
            v4 = nil
            v5 = nil

            for i8, i9 in u83.cells, v4, v5 do
                i9.frame.Size = UDim2.fromOffset(model_2 and v17 * 2 or v17, v17)
                i9.rem.Size = UDim2.fromOffset(math.floor(v17 * 0.45 + 0.5), (math.floor(v17 * 0.45 + 0.5)))
            end

            v1 = v21 + v2 + 5

            if not model or not model_2 then
                u95.keys.Visible = false
            else
                local v22
                u95.keys.Visible = true
                u95.keys.Position = UDim2.fromOffset(0, v1)
                u95.keys.Size = UDim2.new(1, 0, 0, v9)
                u95.left.Position = UDim2.fromOffset(0, 0)
                u95.left.Size = UDim2.fromOffset(v9, v9)
                u95.right.Position = UDim2.fromOffset(v9 + 5, 0)
                u95.right.Size = UDim2.fromOffset(v9, v9)
                u95.place.Position = UDim2.fromOffset((v9 + 5) * 2, 0)
                u95.place.Size = UDim2.new(1, -(v9 + 5) * 2, 0, v9)
                u95.place.TextSize = v7

                for i10, i11 in {u95.left, u95.right} do
                    v22 = math.floor(v9 * 0.8 + 0.5)
                    i11.TextSize = math.max(16, v22)
                end

                v1 = v1 + (v9 + 5)
            end

            v2 = math.floor((v11 - 5) / 2)
            u95.stop.Visible = model ~= nil
            u95.stop.Position = UDim2.fromOffset(0, v1)
            u95.stop.Size = UDim2.fromOffset(v11 - 5 - v2, v9)
            u95.stop.TextSize = v7
            u95.see.Visible = model ~= nil
            u95.see.Position = UDim2.fromOffset(v11 - v2, v1)
            u95.see.Size = UDim2.fromOffset(v2, v9)
            u95.see.TextSize = v7
            v16 = v16 + 5
        end

        v18 = nil
        v20 = nil

        for i12, i13 in u95.lists, v18, v20 do
            i13.Position = UDim2.fromOffset(5, v19)
            fromOffset_7 = UDim2.fromOffset
            v6 = v12 - 5 - v19 - v16
            i13.Size = fromOffset_7(v11, (math.max(0, v6)))
            tab = u83.tab
            sub = if tab ~= "decor" then
                tab
            else
                if u83.sub ~= "owned" then u83.sub else "decor"
            v2 = i12 == sub
            i13.Visible = v2
        end
    end
end

function u37.setTab(a1) -- Line: 861; upvalues: u83 (val), u95 (val), u37 (val)
    if u83.tab == a1 then
        return
    end

    u83.tab = a1
    u83.query = ""

    if u95.search then
        u95.search:ReleaseFocus()

        u95.search.Text = ""
    end

    for i, j in u83.tabs do
        u83.skin:refresh(j, "BackgroundColor3")
    end

    if u83.ctx and u83.ctx.tab then
        u83.ctx.tab(a1)
    end

    u37.render()
end

function u37.tab() -- Line: 876; upvalues: u83 (val)
    return u83.tab
end

function u37.setSub(a1) -- Line: 880; upvalues: u83 (val), u37 (val)
    if u83.sub == a1 then
        return
    end

    u83.sub = a1

    if u83.ctx and u83.ctx.sub then
        u83.ctx.sub(a1)
    end

    u37.render()
end

local function fillColours(a1) -- Line: 891; upvalues: card (val), u83 (val), ReplicatedStorage (val), Theme (val)
    local THEME, Value, button, ring, v1, v2, v3
    local v4 = {}
    local v5 = 0
    local colours = a1.colours or {}
    local v6 = nil
    local v7 = nil

    for i, j in colours, v6, v7 do
        v3 = card("colour", j.name)
        v4[j.name] = true
        v3.button.LayoutOrder = i
        button = v3.button
        v2 = true

        if u83.query ~= "" then
            v2 = string.find(string.lower(j.name), u83.query, 1, true) ~= nil
        end

        button.Visible = v2
        v5 = v5 + (if not v3.button.Visible then 0 else 1)
        v3.face.BackgroundColor3 = Color3.new(j.rgb[1], j.rgb[2], j.rgb[3])
        v3.name.Text = j.name
        v3.lock.Visible = j.locked == true
        ring = v3.ring

        if not (j.name == v1.colourPick) then
            Value = Theme.black
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
        end

        ring.Color = Value
        ring.Thickness = if not v2 then 1 else 2
        ring.Transparency = if not v2 then 0.55 else 0

        function v3.pick() -- Line: 903; upvalues: j (val), u83 (upval)
            if j.locked then
                u83.ctx.unlock(j)
                return
            end

            u83.ctx.colour(j.name)
        end
    end

    for k, n in u83.cards.colour do
        if not v4[k] then
            n.button.Visible = false
        end
    end

    return v5
end

local function fillCamos(a1) -- Line: 919; upvalues: card (val), u83 (val), ReplicatedStorage (val), Theme (val)
    local THEME, Value, alt, button, label, label_2, label_3, name, ring, v1, v2, v3
    local v4 = {}
    local v5 = 0
    local camos = a1.camos or {}
    local v6 = nil
    local v7 = nil

    for i, j in camos, v6, v7 do
        v3 = card("camo", j.name)
        v4[j.name] = true
        v3.button.LayoutOrder = i
        button = v3.button
        label = j.label or j.name
        v2 = true

        if u83.query ~= "" then
            v2 = string.find(string.lower(label), u83.query, 1, true) ~= nil
        end

        button.Visible = v2
        v5 = v5 + (if not v3.button.Visible then 0 else 1)
        v3.face.Image = j.image or ""
        alt = v3.alt
        label_2 = j.label or j.name
        alt.Text = label_2
        v3.alt.Visible = (j.image or "") == ""
        name = v3.name
        label_3 = j.label or j.name
        name.Text = label_3
        v3.lock.Visible = j.locked == true
        ring = v3.ring

        if not (j.name == v1.camoPick) then
            Value = Theme.black
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
        end

        ring.Color = Value
        ring.Thickness = if not v2 then 1 else 2
        ring.Transparency = if not v2 then 0.55 else 0

        function v3.pick() -- Line: 933; upvalues: j (val), u83 (upval)
            if j.locked then
                u83.ctx.unlock(j)
                return
            end

            u83.ctx.camo(j.name)
        end
    end

    for k, n in u83.cards.camo do
        if not v4[k] then
            n.button.Visible = false
        end
    end

    return v5
end

local function fillDecors(a1)
    -- Line: 949
    -- upvalues: card (val), u83 (val), decorView (val), ReplicatedStorage (val), Theme (val), cell (val), u95 (val)
    -- upvalues: comma (val)
    local THEME, Value, button, rem, ring, touch, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = 0
    local owned = a1.owned or {}
    local v8 = nil
    local v9 = nil

    for i, j in owned, v8, v9 do
        v4 = card("decor", j.name)
        v6[j.name] = true
        v4.button.LayoutOrder = i
        button = v4.button
        v2 = true

        if u83.query ~= "" then
            v2 = string.find(string.lower(j.name), u83.query, 1, true) ~= nil
        end

        button.Visible = v2
        v7 = v7 + (if not v4.button.Visible then 0 else 1)
        v4.name.Text = j.name

        if not v4.face:FindFirstChild("view") then
            decorView(v4.face, j.name)
        end

        ring = v4.ring

        if not (j.name == v1.placing) then
            Value = Theme.black
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
        end

        ring.Color = Value
        ring.Thickness = if not v2 then 1 else 2
        ring.Transparency = if not v2 then 0.55 else 0

        function v4.pick() -- Line: 962; upvalues: u83 (upval), j (val)
            u83.ctx.decor(j.name)
        end
    end

    for k, n in u83.cards.decor do
        if not v6[k] then
            n.button.Visible = false
        end
    end

    local placed = v1.placed or {}
    v8 = nil
    v9 = nil

    for m, i5 in placed, v8, v9 do
        v4 = cell(m)
        v4.entry = i5
        v4.frame.Visible = true
        rem = v4.rem
        touch = v1.touch or v4.hovered == true
        rem.Visible = touch

        if v4.name ~= i5.name then
            v4.name = i5.name

            for i6, i7 in v4.holder:GetChildren() do
                i7:Destroy()
            end

            v5 = decorView(v4.holder, i5.name)
            v5.Size = UDim2.fromScale(1, 1)
        end
    end

    v9 = #placed + 1
    local v10 = #u83.cells

    for i8 = v9, v10 do
        u83.cells[i8].frame.Visible = false
        v3 = u83.cells[i8]
        v3.entry = nil
    end

    u95.none.Visible = #placed == 0
    u95.limit.Text = ("%*/%*"):format(v1.usageText or 0, (comma(v1.cap or 0)))

    return v7
end

local function progress(a1) -- Line: 994; upvalues: comma (val)
    if a1.stat == "SecondsPlayed" then
        return (("%*/%* hours"):format(comma(a1.have / 3600), (comma(a1.need / 3600))))
    end

    return (("%*/%* %*"):format(comma(a1.have), comma(a1.need), (string.lower(a1.stat or ""))))
end

local function fillStore(a1, a2, a3)
    -- Line: 1001
    -- upvalues: card (val), u83 (val), decorView (val), Theme (val), comma (val), u72 (val), u77 (val), progress (val)
    -- upvalues: ReplicatedStorage (val)
    local THEME, Value, button_2, ring, v1, v2
    local v3 = {}
    local v4 = 0
    local v5 = nil
    local v6 = nil
    local v7, v8, v9 = a2, a3, a1

    for i, j in a3 or {}, v5, v6 do
        v1 = card(v7, j.name)
        v3[j.name] = true
        v1.button.LayoutOrder = (if v7 ~= "shop" then 0 else if not j.owned then 0 else 100000) + i
        button_2 = v1.button
        v2 = true

        if u83.query ~= "" then
            v2 = string.find(string.lower(j.name), u83.query, 1, true) ~= nil
        end

        button_2.Visible = v2
        v4 = v4 + (if not v1.button.Visible then 0 else 1)
        v1.name.Text = j.name

        if not v1.face:FindFirstChild("view") then
            decorView(v1.face, j.name)
        end

        if j.owned then
            v1.info.Text = "Owned"
            v1.info.TextColor3 = Theme.text2
        elseif v7 ~= "shop" then
            v1.info.Text = progress(j)
            v1.info.TextColor3 = (j.need or 0) <= (j.have or 0) and u72 or u77
        else
            v1.info.Text = ("%* 💷"):format((comma(j.price)))
            v1.info.TextColor3 = (j.price or 0) <= (v9.quid or 0) and u72 or u77
        end

        ring = v1.ring

        if not (j.name == v9.placing) then
            Value = Theme.black
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent
                or Theme.black
        end

        ring.Color = Value
        ring.Thickness = if not v2 then 1 else 2
        ring.Transparency = if not v2 then 0.55 else 0

        function v1.pick() -- Line: 1024; upvalues: u83 (upval), j (val)
            u83.ctx.store(j)
        end
    end

    for k, n in u83.cards[v7] do
        if not v3[k] then
            n.button.Visible = false
        end
    end

    return v8 and v4
end

function u37.render(a1)
    -- Line: 1036
    -- upvalues: u83 (val), u95 (val), u67 (val), Theme (val), Skin (val), ReplicatedStorage (val), TweenService (val)
    -- upvalues: u81 (val), fillColours (val), fillCamos (val), fillDecors (val), fillStore (val), u37 (val)
    if a1 then
        u83.model = a1
    end

    local model = u83.model

    if model and u83.gui then
        local THEME_3, THEME_ALT, Value_4, text
        u83.tabs.decor.Visible = not model.air

        if model.air and u83.tab == "decor" then
            u83.tab = "colour"
            u83.query = ""

            if u95.search then
                u95.search:ReleaseFocus()

                u95.search.Text = ""
            end
        end

        u95.search.PlaceholderText = u67[u83.tab]

        for i, j in u83.tabs do
            u83.skin:refresh(j, "BackgroundColor3")

            j.TextColor3 = Theme.text
        end

        local v1 = u83.tabs[u83.tab]

        if v1 then
            local inkFor = Skin.inkFor
            local THEME = ReplicatedStorage:FindFirstChild("THEME")
            v1.TextColor3 = inkFor(THEME and THEME:IsA("Color3Value") and THEME.Value or Theme.accent)
        end

        for k, n in u83.subs do
            u83.skin:refresh(n, "BackgroundColor3")

            n.TextColor3 = Theme.text
        end

        v1 = u83.subs[u83.sub]

        if v1 then
            local inkFor_2 = Skin.inkFor
            local THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
            v1.TextColor3 = inkFor_2(THEME_2 and THEME_2:IsA("Color3Value") and THEME_2.Value or Theme.accent)
        end

        local v2 = {[u95.circ] = true, [u95.hexag] = false}
        local v3 = nil
        local v4 = nil

        for m, i5 in v2, v3, v4 do
            if model.smooth == true ~= i5 then
                THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
                Value_4 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
                    or Theme.text2
            else
                THEME_3 = ReplicatedStorage:FindFirstChild("THEME")
                Value_4 = THEME_3 and THEME_3:IsA("Color3Value") and THEME_3.Value
                    or Theme.accent

                if not Value_4 then
                    THEME_ALT = ReplicatedStorage:FindFirstChild("THEME_ALT")
                    Value_4 = THEME_ALT and THEME_ALT:IsA("Color3Value") and THEME_ALT.Value
                        or Theme.text2
                end
            end

            if u95.paint[m] ~= Value_4 then
                u95.paint[m] = Value_4
                TweenService:Create(
                    m,
                    u81,
                    {ImageColor3 = Value_4}
                ):Play()
            end
        end

        if u83.tab == "colour" then
            v2 = fillColours(model)
        elseif u83.tab ~= "camo" then
            v2 = fillDecors(model)

            if u83.sub == "shop" then
                v2 = fillStore(model, "shop", model.shop)
            elseif u83.sub == "unlock" then
                v2 = fillStore(model, "unlock", model.unlock)
            end
        else
            v2 = fillCamos(model)
        end

        local empty = u95.empty
        v4 = false

        if u83.query ~= "" then
            v4 = v2 == 0
        end

        empty.Visible = v4
        u95.foot.Visible = u83.tab == "decor"

        if u83.skin then
            u83.skin:refresh(u95.place, "BackgroundColor3")
            u83.skin:refresh(u95.see, "BackgroundColor3")
        end

        local see_2 = u95.see

        if not model.see then
            text = Theme.text
        else
            local inkFor_3 = Skin.inkFor
            v2 = ReplicatedStorage:FindFirstChild("THEME")
            local Value_3 = v2 and v2:IsA("Color3Value") and v2.Value or Theme.accent
            text = inkFor_3(Value_3) or Theme.text
        end

        see_2.TextColor3 = text
        u37.layout()
    end
end

function u37.show(a1) -- Line: 1097; upvalues: u83 (val), u37 (val)
    u83.gui.Enabled = true
    u37.render(a1)
end

function u37.hide() -- Line: 1102; upvalues: u83 (val), u95 (val)
    u83.query = ""

    if u95.search then
        u95.search:ReleaseFocus()

        u95.search.Text = ""
    end

    if u83.gui then
        u83.gui.Enabled = false
    end
end

function u37.gui() -- Line: 1109; upvalues: u83 (val)
    return u83.gui
end

function u37.blocked(a1) -- Line: 1113; upvalues: u95 (val), u83 (val)
    local panel = u95.panel

    if u83.gui and u83.gui.Enabled and panel then
        local AbsolutePosition = panel.AbsolutePosition
        local v1 = AbsolutePosition + panel.AbsoluteSize
        local v2 = false

        if AbsolutePosition.X <= a1.X then
            v2 = false

            if a1.X <= v1.X then
                v2 = false

                if AbsolutePosition.Y <= a1.Y then
                    v2 = a1.Y <= v1.Y
                end
            end
        end

        return v2
    end

    return false
end

function u37.free() -- Line: 1123; upvalues: u95 (val), u83 (val), LocalPlayer (val)
    local panel = u95.panel

    if u83.gui and panel then
        local CurrentCamera = workspace.CurrentCamera
        local X = CurrentCamera and CurrentCamera.ViewportSize.X
            or u83.gui.AbsoluteSize.X
        local v1 = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local spawn = v1 and v1:FindFirstChild("spawn")
        v1 = spawn and spawn:GetAttribute("safer") or 0
        local v2 = math.min(X, u83.gui.AbsolutePosition.X + u83.gui.AbsoluteSize.X - v1)

        return panel.AbsolutePosition.X + panel.AbsoluteSize.X + 8, v2 - 8, X
    end

    return nil
end

return u37