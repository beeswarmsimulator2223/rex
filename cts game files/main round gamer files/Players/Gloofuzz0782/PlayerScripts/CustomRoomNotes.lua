-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.CustomRoomNotes
-- Decompile time: 26.29 ms

local fit
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ModuleBans = require(ReplicatedStorage:WaitForChild("ModuleBans"))
local ModuleBanPicker = require(ReplicatedStorage:WaitForChild("ModuleBanPicker"))
local LocalPlayer = Players.LocalPlayer
local u27 = LocalPlayer:WaitForChild("PlayerGui")
local u32 = Color3.fromRGB(15, 15, 15)
local u37 = Color3.fromRGB(255, 255, 255)
local u42 = Color3.fromRGB(190, 190, 190)
local u47 = Color3.fromRGB(189, 203, 255)
local u52 = Color3.new(0, 0, 0)
local u56 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u60 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u61 = {{nil, "Saves are not updated in custom servers!"}, {"!ct", "Change teams. Subject to room settings."}}
local u68 = {
    {"!ct <i>player</i>", "Change another player's team"},
    {"!c", "Opens the admin console"},
    {"Alt + P", "Enables freecam. Only works when not spawned in! Press B to disable nametags."},
    {"!changehost <i>player</i>", "Changes custom room owner"},
}
local u81 = {picker = false, fetching = false, collapsed = false, conns = {}}

local function custom() -- Line: 51
    return workspace:GetAttribute("custom") == true
end

local function host() -- Line: 55; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("adminpanel") == true
end

local function themeColour() -- Line: 59; upvalues: ReplicatedStorage (val), u47 (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value or u47
end

local function scale() -- Line: 64
    local CurrentCamera = workspace.CurrentCamera
    return math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1) / 1080
end

local function textSize(a1, a2, a3) -- Line: 70
    return (math.max(a2, (math.round(a1 * a3))))
end

local function make(a1, a2, a3) -- Line: 74
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function label(a1, a2, a3, a4, a5, a6) -- Line: 83
    local v1 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        FontFace = a3,
        TextSize = a4,
        TextColor3 = a5,
        Text = a2,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = a6,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function row(a1, a2, a3, a4, a5) -- Line: 100; upvalues: label (val), u56 (val), u37 (val), u60 (val), u42 (val)
    local v1 = {
        Name = "row",
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a4,
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, (math.round((math.max(a5, 1)) * 2))),
    }
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = v2

    if a2 then
        label(v2, a2, u56, math.max(11, (math.round(16 * a5))), u37, 1)
    end

    label(v2, a3, u60, math.max(11, (math.round(14 * a5))), u42, 2)

    return v2
end

local function bansRow(a1, a2, a3)
    -- Line: 120
    -- upvalues: label (val), u56 (val), u37 (val), u60 (val), u42 (val), ReplicatedStorage (val), u47 (val)
    local v1 = {
        Name = "bans",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a2,
    }
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, (math.round((math.max(a3, 1)) * 2))),
    }
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = v2
    local u70 = label(v2, "Banned Modules", u56, math.max(11, (math.round(16 * a3))), u37, 1)
    local v3 = label(v2, "None", u60, math.max(11, (math.round(14 * a3))), u42, 2)

    v2.MouseEnter:Connect(function() -- Line: 137; upvalues: u70 (val), ReplicatedStorage (upval), u47 (upval)
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        u70.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u47
    end)

    v2.MouseLeave:Connect(function() -- Line: 140; upvalues: u70 (val), u37 (upval)
        u70.TextColor3 = u37
    end)

    return v2, v3
end

local function currentBans() -- Line: 146; upvalues: ModuleBans (val)
    return ModuleBans.decode(workspace:GetAttribute(ModuleBans.ATTR))
end

local function bansText(a1) -- Line: 150; upvalues: ModuleBanPicker (val)
    if #a1 == 0 then
        return "None"
    end

    local v1 = {}

    for i = 1, (math.min(3, #a1)) do
        table.insert(v1, (ModuleBanPicker.label(a1[i])))
    end

    local v2 = table.concat(v1, ", ")

    if #a1 > 3 then
        v2 = v2 .. (" and %* more"):format(#a1 - 3)
    end

    return v2
end

local function openBans()
    -- Line: 165
    -- upvalues: LocalPlayer (val), u81 (val), ModuleBanPicker (val), ModuleBans (val), ReplicatedStorage (val)
    local u6 = LocalPlayer:GetAttribute("adminpanel") == true
    u81.picker = true

    ModuleBanPicker.open({
        selected = ModuleBans.decode(workspace:GetAttribute(ModuleBans.ATTR)),
        editable = u6,
        onClose = function(a1)
            -- Line: 171
            -- upvalues: u81 (upval), u6 (val), LocalPlayer (upval), ReplicatedStorage (upval), ModuleBans (upval)
            u81.picker = false

            if u6 then
                local v1 = LocalPlayer:GetAttribute("adminpanel") == true

                if v1 then
                    v1 = ReplicatedStorage:FindFirstChild(ModuleBans.SET)

                    if v1 then
                        v1:FireServer(a1)
                    end
                end
            end
        end,
    })
end

local function build(a1)
    -- Line: 183
    -- upvalues: u32 (val), make (val), u52 (val), u56 (val), ReplicatedStorage (val), u47 (val), u42 (val), u37 (val)
    -- upvalues: u61 (val), row (val), bansRow (val), openBans (val), label (val), u68 (val)
    local v1, v2
    local CurrentCamera = workspace.CurrentCamera
    local v3 = math.max(CurrentCamera and CurrentCamera.ViewportSize.Y or 1080, 1) / 1080
    local v4 = {
        Name = "CustomRoomNotes",
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Visible = false,
        ZIndex = 2,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = u32,
    }
    local v5 = Instance.new("Frame")

    for i, j in v4 do
        v5[i] = j
    end

    v5.Parent = nil
    pcall(
        make,
        "UIShadow",
        {Transparency = 0.725, Color = u52, BlurRadius = UDim.new(0, 10)},
        v5
    )

    v4 = {
        PaddingLeft = UDim.new(0, 5),
        PaddingRight = UDim.new(0, 5),
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
    }
    local UIPadding = Instance.new("UIPadding")

    for k, n in v4 do
        UIPadding[k] = n
    end

    UIPadding.Parent = v5
    v4 = math.max(14, (math.round(22 * v3))) + 6
    local v6 = {
        Name = "header",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        Size = UDim2.new(1, 0, 0, v4),
    }
    local v7 = Instance.new("TextButton")

    for m, i5 in v6 do
        v7[m] = i5
    end

    v7.Parent = v5
    local v8 = {
        Name = "title",
        BackgroundTransparency = 1,
        Text = "Custom Room",
        Size = UDim2.new(1, -v4, 1, 0),
        FontFace = u56,
    }
    v8.TextSize = math.max(14, (math.round(22 * v3)))
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    v8.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u47
    v8.TextXAlignment = Enum.TextXAlignment.Left
    v8.TextTruncate = Enum.TextTruncate.AtEnd
    v6 = Instance.new("TextLabel")

    for i6, i7 in v8 do
        v6[i6] = i7
    end

    v6.Parent = v7
    v8 = {PaddingLeft = UDim.new(0, 8)}
    local UIPadding_2 = Instance.new("UIPadding")

    for i8, i9 in v8 do
        UIPadding_2[i8] = i9
    end

    UIPadding_2.Parent = v6
    local v9 = {
        Name = "toggle",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, v4, 1, 0),
    }
    v8 = Instance.new("Frame")

    for i10, i11 in v9 do
        v8[i10] = i11
    end

    v8.Parent = v7
    v9 = math.round((math.max(14, (math.round(22 * v3)))) * 0.6)
    local v10 = math.max(2, (math.round(2 * v3)))
    local u539 = {}
    local v11 = {Vector2.new(v9, v10), (Vector2.new(v10, v9))}
    local v12 = nil
    local v13 = nil

    for i12, i13 in v11, v12, v13 do
        v2 = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(i13.X, i13.Y),
            BackgroundColor3 = u42,
        }
        v1 = Instance.new("Frame")

        for i14, i15 in v2 do
            v1[i14] = i15
        end

        v1.Parent = v8
        table.insert(u539, v1)
    end

    v7.MouseEnter:Connect(function() -- Line: 245; upvalues: u539 (val), u37 (upval)
        for i, j in u539 do
            j.BackgroundColor3 = u37
        end
    end)

    v7.MouseLeave:Connect(function() -- Line: 250; upvalues: u539 (val), u42 (upval)
        for i, j in u539 do
            j.BackgroundColor3 = u42
        end
    end)

    v11 = {
        Name = "list",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.4,
        Position = UDim2.fromOffset(0, v4),
        Size = UDim2.new(1, 0, 1, -v4),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageColor3 = u42,
    }
    v10 = Instance.new("ScrollingFrame")

    for i16, i17 in v11 do
        v10[i16] = i17
    end

    v10.Parent = v5
    v11 = {
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 8),
    }
    v9 = Instance.new("UIPadding")

    for i18, i19 in v11 do
        v9[i18] = i19
    end

    v9.Parent = v10
    v11 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, (math.round((math.max(v3, 1)) * 6))),
    }
    v8 = Instance.new("UIListLayout")

    for i20, i21 in v11 do
        v8[i20] = i21
    end

    v8.Parent = v10
    v4 = 0

    for i22, i23 in u61 do
        v4 = v4 + 1
        row(v10, i23[1], i23[2], v4, v3)
    end

    v4 = v4 + 1
    v11, v12 = bansRow(v10, v4, v3)

    v11.Activated:Connect(openBans)

    v13 = {}
    v4 = v4 + 1
    v1 = math.max(11, (math.round(15 * v3)))
    local THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
    local v14 = label(v10, "Host commands", u56, v1, THEME_2 and THEME_2:IsA("Color3Value") and THEME_2.Value or u47, v4)
    v14.Name = "head"

    table.insert(v13, v14)

    for i24, i25 in u68 do
        v4 = v4 + 1
        table.insert(v13, (row(v10, i25[1], i25[2], v4, v3)))
    end

    return {
        root = v5,
        header = v7,
        title = v6,
        plus = u539[2],
        list = v10,
        layout = v8,
        head = v14,
        hostRows = v13,
        bans = v11,
        bansBody = v12,
    }
end

local function columnOf(a1) -- Line: 311
    local side = a1:FindFirstChild("side")
    local mapcard = side and side:FindFirstChild("mapcard")

    if mapcard and side.Visible and mapcard.Visible then
        local v1

        for i, j in {"minimap", "mappreview"} do
            v1 = mapcard:FindFirstChild(j)

            if v1 and v1.Visible then
                return side
            end
        end

        return nil
    end

    return nil
end

local function visualBottom(a1) -- Line: 326
    local Y = a1.AbsolutePosition.Y

    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") and j.Visible and 0 < j.AbsoluteSize.Y then
            Y = math.max(Y, j.AbsolutePosition.Y + j.AbsoluteSize.Y)
        end
    end

    return Y
end

local function hideLegacy() -- Line: 336; upvalues: u27 (val), u81 (val)
    local SpawnGui = u27:FindFirstChild("SpawnGui")
    local Commands = SpawnGui

    if Commands then
        Commands = SpawnGui:FindFirstChild("Commands")
    end

    if Commands == u81.legacy then
        if Commands and Commands.Visible then
            Commands.Visible = false
        end

        return
    end

    if u81.legacyConn then
        u81.legacyConn:Disconnect()

        u81.legacyConn = nil
    end

    u81.legacy = Commands

    if Commands and Commands:IsA("GuiObject") then
        Commands.Visible = false
        u81.legacyConn = (Commands:GetPropertyChangedSignal("Visible")):Connect(function()
            -- Line: 352
            -- upvalues: Commands (val)
            if Commands.Visible then
                Commands.Visible = false
            end
        end)
    end
end

function fit()
    -- Line: 360
    -- upvalues: u81 (val), columnOf (val), LocalPlayer (val), ModuleBans (val), bansText (val), ModuleBanPicker (val)
    -- upvalues: fit (val), visualBottom (val)
    local panel = u81.panel
    local gui = u81.gui

    if panel and gui and panel.root.Parent == gui then
        local v1 = columnOf(gui)
        local Enabled = workspace:GetAttribute("custom") == true

        if Enabled then
            Enabled = gui.Enabled

            if Enabled then
                Enabled = false

                if gui:GetAttribute("customise") ~= true then
                    Enabled = v1 ~= nil
                end
            end
        end

        if Enabled then
            local sel = gui:FindFirstChild("sel")
            local v2 = v1.AbsolutePosition.X + v1.AbsoluteSize.X
            local X = v1.AbsoluteSize.X
            local Y = sel and sel.AbsolutePosition.Y
                or gui.AbsolutePosition.Y + gui.AbsoluteSize.Y
            local v3 = Y - 8
            local v4 = LocalPlayer:GetAttribute("adminpanel") == true
            local v5 = nil

            for i, j in panel.hostRows, nil, v5 do
                j.Visible = v4
            end

            local v6 = workspace:GetAttribute(ModuleBans.ATTR) or ""
            local v7 = v6 .. (if not v4 then "\000" else "\001")

            if v7 ~= u81.bansKey then
                u81.bansKey = v7
                v5 = ModuleBans.decode(v6)
                panel.bans.Visible = v4 or #v5 > 0
                panel.bansBody.Text = bansText(v5)

                if #v5 > 0
                    and not ModuleBanPicker.entry(v5[1])
                    and not u81.fetching
                    and u81.fetchedFor ~= v6 then
                    u81.fetching = true
                    u81.fetchedFor = v6

                    task.spawn(function() -- Line: 389; upvalues: ModuleBanPicker (upval), u81 (upval), fit (upval)
                        ModuleBanPicker.fetch()

                        u81.fetching = false
                        u81.bansKey = nil

                        fit()
                    end)
                end
            end

            panel.plus.Visible = u81.collapsed
            panel.list.Visible = not u81.collapsed
            local Offset = panel.header.Size.Y.Offset
            v6 = u81.collapsed and Offset + 10
                or Offset + panel.layout.AbsoluteContentSize.Y + 4 + 8 + 10
            v7 = visualBottom(v1) + 8
            v4 = v3 - v7

            if not (v4 < math.min(v6, 70)) then
                v3 = math.min(v6, v4)
                panel.root.Position = UDim2.fromOffset(v2 - gui.AbsolutePosition.X, v7 - gui.AbsolutePosition.Y)
                panel.root.Size = UDim2.fromOffset(X, (math.round(v3)))
            else
                Enabled = false
            end
        end

        panel.root.Visible = Enabled

        if not Enabled and u81.picker then
            u81.picker = false
            ModuleBanPicker.close()
        end
    end
end

local function watch(a1, a2) -- Line: 419; upvalues: u81 (val), fit (val)
    for i, j in a2 do
        table.insert(u81.conns, ((a1:GetPropertyChangedSignal(j)):Connect(fit)))
    end
end

local function attach(a1) -- Line: 425; upvalues: u81 (val), build (val), fit (val), watch (val)
    for i, j in u81.conns do
        j:Disconnect()
    end

    table.clear(u81.conns)

    if u81.panel then
        u81.panel.root:Destroy()

        u81.panel = nil
    end

    u81.bansKey = nil
    u81.gui = a1

    if not a1 then
        return
    end

    local v1 = build(a1)
    u81.panel = v1
    v1.root.Parent = a1

    v1.header.Activated:Connect(function() -- Line: 442; upvalues: u81 (upval), fit (upval)
        u81.collapsed = not u81.collapsed
        fit()
    end)

    watch(
        a1,
        {"Enabled", "AbsoluteSize"}
    )

    table.insert(u81.conns, ((a1:GetAttributeChangedSignal("customise")):Connect(fit)))

    watch(
        v1.layout,
        {"AbsoluteContentSize"}
    )

    local sel = a1:FindFirstChild("sel")

    if sel then
        watch(
            sel,
            {"AbsolutePosition", "AbsoluteSize"}
        )
    end

    local side = a1:FindFirstChild("side")

    if side then
        watch(
            side,
            {"Visible", "AbsolutePosition", "AbsoluteSize"}
        )

        for k, n in side:GetDescendants() do
            if n:IsA("GuiObject") then
                if n.Parent == side or n.Parent.Name == "mapcard" then
                    watch(
                        n,
                        {"Visible", "AbsolutePosition", "AbsoluteSize"}
                    )
                end
            end
        end
    end

    fit()
end

local function ensure() -- Line: 465; upvalues: hideLegacy (val), u27 (val), u81 (val), attach (val), fit (val)
    hideLegacy()

    local spawn = u27:FindFirstChild("spawn")

    if spawn ~= u81.gui then
        attach(spawn)
        return
    end

    if u81.panel and u81.panel.root.Parent ~= spawn then
        attach(spawn)
        return
    end

    fit()
end

;(workspace:GetAttributeChangedSignal("custom")):Connect(ensure)
;(workspace:GetAttributeChangedSignal(ModuleBans.ATTR)):Connect(ensure)
;(LocalPlayer:GetAttributeChangedSignal("adminpanel")):Connect(ensure)

local THEME = ReplicatedStorage:FindFirstChild("THEME")

if THEME and THEME:IsA("Color3Value") then
    THEME.Changed:Connect(function() -- Line: 481; upvalues: u81 (val), ReplicatedStorage (val), u47 (val)
        local panel = u81.panel

        if panel then
            local title = panel.title
            local THEME = ReplicatedStorage:FindFirstChild("THEME")
            title.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u47
            local head = panel.head
            local THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
            head.TextColor3 = THEME_2 and THEME_2:IsA("Color3Value") and THEME_2.Value or u47
        end
    end)
end

u27.ChildAdded:Connect(function(a1) -- Line: 490; upvalues: ensure (val)
    if a1.Name == "spawn" or a1.Name == "SpawnGui" then
        task.defer(ensure)
    end
end)

task.spawn(function() -- Line: 496; upvalues: ensure (val)
    local err, success

    while true do
        success, err = pcall(ensure)

        if not success then
            warn("[CustomRoomNotes] " .. tostring(err))
        end

        task.wait(0.5)
    end
end)