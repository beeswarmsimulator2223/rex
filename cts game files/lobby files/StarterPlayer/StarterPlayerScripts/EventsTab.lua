-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.EventsTab
-- Decompile time: 45.47 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Events = ReplicatedStorage:WaitForChild("Events", 60)

if not Events then
    return
end

local function list() -- Line: 19; upvalues: Events (val)
    local success, err = pcall(Events.InvokeServer, Events, "list")
    return success and not (type(err) ~= "table") and err or nil
end

local success, err = pcall(Events.InvokeServer, Events, "list")
local v2 = success and not (type(err) ~= "table") and err or nil

if not v2 then
    return
end

local u36 = v2.dev == true
local Garage = v1:WaitForChild("Garage", 60)
local u51 = Garage

if u51 then
    u51 = Garage:WaitForChild("play", 30)
end

if not u51 then
    return
end

Color3.fromRGB(232, 163, 61)

local u62 = Color3.fromRGB(28, 31, 40)
local u67 = Color3.fromRGB(25, 25, 25)
local u72 = Color3.fromRGB(63, 138, 79)
local u77 = Color3.fromRGB(195, 50, 55)
local u82 = Color3.fromRGB(138, 138, 138)
local u87 = Color3.fromRGB(200, 200, 200)
local u92 = Color3.fromRGB(44, 44, 44)
local u96 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular)
local u97 = {"devs", "testers", "everyone"}
local u101 = {devs = "Devs", testers = "Testers", everyone = "Everyone"}
local u102 = {devs = "DEVS", testers = "TESTERS", everyone = "OPEN"}
local u103 = {devs = "#e8a33d", testers = "#bdcbff", everyone = "#9fd49a"}
local u104 = {600, 1200, 1800, 3600, 7200}
local u110 = {
    [600] = "10m",
    [1200] = "20m",
    [1800] = "30m",
    [3600] = "1h",
    [7200] = "2h",
}
local u121 = {"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"}
local u134 = {}

pcall(function() -- Line: 54; upvalues: u134 (ref), ReplicatedStorage (val)
    u134 = require(ReplicatedStorage:WaitForChild("map_imgs", 10))
end)

local u142 = {}

local function loadMaps(a1) -- Line: 61; upvalues: u142 (val), ReplicatedStorage (val)
    if #u142 > 0 then
        return
    end

    pcall(function() -- Line: 65; upvalues: a1 (val), ReplicatedStorage (upval), u142 (upval)
        local play_handler = a1:FindFirstChild("play_handler")
        local UI = ReplicatedStorage:FindFirstChild("UI")
        local Garage = UI and UI:FindFirstChild("Garage")
        local v1 = Garage and Garage:FindFirstChild("play")
        v1 = v1 and v1:FindFirstChild("play_handler")
        local v2 = play_handler and play_handler:FindFirstChild("Maps")
            or v1 and v1:FindFirstChild("Maps")

        if not v2 then
            return
        end

        for i, j in require(v2) do
            if type(i) == "string" and type(j) == "table" and j.id then
                if game:GetService("RunService"):IsStudio() or not string.find(i, "^TEST_") then
                    table.insert(u142, i)
                end
            end
        end

        table.sort(
            u142,
            function(a1, a2) -- Line: 80
                return (a1:lower()) < a2:lower()
            end
        )
    end)
end

local options = u51:WaitForChild("options")
local servers = u51:WaitForChild("servers")
local pages = servers:WaitForChild("pages")
local buttons = servers:WaitForChild("buttons")
local u164 = pages:WaitForChild("custom")
local create = u51:WaitForChild("create")
local focus = u51:WaitForChild("focus")
local code = u51:WaitForChild("code")

local function rank(a1) -- Line: 95; upvalues: u97 (val)
    return table.find(u97, a1) or 1
end

local function endsText(a1) -- Line: 99; upvalues: u121 (val)
    if type(a1) ~= "number" then
        return ""
    end

    local v1 = os.date("!*t", a1)

    return (("Ends %* %*"):format(v1.day, u121[v1.month]))
end

local u185 = options:WaitForChild("custom"):Clone()
u185.Name = "events"
u185.Text = "Events"
u185.BackgroundColor3 = u67
u185.LayoutOrder = 4
u185.Visible = u36
u185.Parent = options

local function sizeTabs() -- Line: 118; upvalues: options (val), u185 (val)
    local v1

    for i, j in options:GetChildren() do
        if j:IsA("GuiButton") then
            v1 = u185.Visible and UDim2.new(0.2, -4, 1, 0) or UDim2.fromScale(0.25, 1)
            j.Size = v1

            if j.Name == "friends" then
                j.LayoutOrder = 5
            end
        end
    end
end

sizeTabs()

local u196 = u164:Clone()
u196.Name = "events"
u196.Visible = false

for i, j in u196:GetChildren() do
    if j:IsA("GuiObject") and j.Name ~= "template" then
        j:Destroy()
    end
end

u196.Parent = pages
local template = u196:WaitForChild("template")
local extra = u196:FindFirstChild("extra")
local create_2 = extra and extra:FindFirstChild("create")

if create_2 then
    create_2.Text = "+ START EVENT"
    create_2.Visible = u36
end

local empty = extra

if empty then
    empty = extra:FindFirstChild("empty")
end

if empty then
    empty.Text = "No event rooms"
end

local function showPage(a1)
    -- Line: 152
    -- upvalues: u196 (val), u185 (val), u62 (val), u67 (val), pages (val), options (val), buttons (val)
    u196.Visible = a1
    u185.BackgroundColor3 = a1 and u62 or u67

    if a1 then
        for i, j in pages:GetChildren() do
            if j:IsA("GuiObject") and j ~= u196 then
                j.Visible = false
            end
        end

        for k, n in options:GetChildren() do
            if n:IsA("GuiButton") and n ~= u185 then
                n.BackgroundColor3 = u67
            end
        end

        buttons.Visible = false
    end
end

u185.MouseButton1Click:Connect(function() -- Line: 170; upvalues: showPage (val)
    showPage(true)
end)

for k, n in options:GetChildren() do
    if n:IsA("GuiButton") and n ~= u185 then
        n.MouseButton1Click:Connect(function() -- Line: 175; upvalues: u196 (val), u185 (val), u67 (val)
            u196.Visible = false
            u185.BackgroundColor3 = u67
        end)
    end
end

local function join(a1) -- Line: 183; upvalues: focus (val), code (val), ReplicatedStorage (val)
    if not a1.locked then
        local JoinServer = ReplicatedStorage:FindFirstChild("JoinServer")

        if JoinServer then
            JoinServer:FireServer(a1.serverid, true, "")
        end

        return
    end

    focus.Visible = true
    code.Visible = true
    local entry = code:FindFirstChild("entry")

    if entry then
        entry.Text = ""
    end

    code:SetAttribute("targetServer", a1.serverid)
end

local function render(a1)
    -- Line: 200
    -- upvalues: u36 (val), u185 (val), sizeTabs (val), u196 (val), u67 (val), u164 (val), template (val), extra (val)
    -- upvalues: empty (val), u103 (val), u102 (val), u121 (val), u134 (ref), join (val)
    local creator, desc, ends, icon, play, plrs, set, tier, v1, v2, v3, v4, v5, v6

    if not u36 then
        local v7 = #a1 > 0

        if u185.Visible ~= v7 then
            u185.Visible = v7
            sizeTabs()

            if not v7 and u196.Visible then
                u196.Visible = false
                u185.BackgroundColor3 = u67
                u164.Visible = true
            end
        end
    end

    for i, j in u196:GetChildren() do
        if j:IsA("GuiObject") and j ~= template and j ~= extra then
            j:Destroy()
        end
    end

    if empty then
        empty.Visible = #a1 == 0
    end

    local v8 = nil
    local v9 = nil

    for k, n in a1, v8, v9 do
        if k > 6 then
            break
        end

        v5 = template:Clone()
        v5.Name = tostring(n.serverid)
        v5.LayoutOrder = k
        v5.Visible = true
        local frame = v5:FindFirstChild("frame")

        if frame then
            v6 = u103[n.audience] or "#e8a33d"

            function set(a1, a2) -- Line: 232; upvalues: frame (val)
                local v1 = frame:FindFirstChild(a1)

                if v1 then
                    v1.RichText = true
                    v1.Text = a2
                end
            end

            v1 = ("%*/%*"):format(n.numplayers or 0, n.maxPlayers or 32)
            plrs = frame:FindFirstChild("plrs")

            if plrs then
                plrs.RichText = true
                plrs.Text = v1
            end

            v2 = u102[n.audience] or "DEVS"
            ends = n.ends

            if type(ends) == "number" then
                v4 = os.date("!*t", ends)
                v3 = ("Ends %* %*"):format(v4.day, u121[v4.month])
            else
                v3 = ""
            end

            v1 = ("<font color=\"#e8a33d\">EVENT</font>  <font color=\"%*\">%*</font>  %*"):format(v6, v2, v3)
            tier = frame:FindFirstChild("tier")

            if tier then
                tier.RichText = true
                tier.Text = v1
            end

            v1 = tostring(n.name or n.event)
            v6 = frame:FindFirstChild("map")

            if v6 then
                v6.RichText = true
                v6.Text = v1
            end

            v1 = ("%*  %*"):format(tostring(n.map or ""), (tostring(n.gamemode or "")))
            creator = frame:FindFirstChild("creator")

            if creator then
                creator.RichText = true
                creator.Text = v1
            end

            v1 = if n.on ~= false then "" else "Closing"
            desc = frame:FindFirstChild("desc")

            if desc then
                desc.RichText = true
                desc.Text = v1
            end

            icon = frame:FindFirstChild("icon")
            v1 = u134[n.map]

            if icon and v1 then
                icon.Image = v1
            end
        end

        play = v5:FindFirstChild("play")

        if play then
            play.MouseButton1Click:Connect(function() -- Line: 252; upvalues: join (upval), n (val)
                join(n)
            end)
        end

        v5.Parent = u196
    end
end

local ServerMemory = ReplicatedStorage:FindFirstChild("ServerMemory")

if ServerMemory then
    ServerMemory.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6) -- Line: 262; upvalues: render (val)
        if type(a6) == "table" then
            render(a6)
        end
    end)
end

render(
    v2.rooms or {}
)

if not u36 then
    return
end

local u333 = create:Clone()
u333.Name = "eventstart"
u333.Visible = false
u333.Parent = u51

for m, i5 in u333:GetDescendants() do
    if i5:IsA("LuaSourceContainer") then
        i5:Destroy()
    end
end

local v3 = u333:FindFirstChild("title")

if v3 then
    v3.Text = "Start Event"
end

local u363 = u333:WaitForChild("settings")
local u371 = u363:WaitForChild("Pass"):Clone()
local u378 = u363:WaitForChild("Damage"):Clone()
local u389 = (u363:WaitForChild("Map")):WaitForChild("Drop"):Clone()

for i6, i7 in u363:GetChildren() do
    if i7:IsA("GuiObject") then
        i7:Destroy()
    end
end

for i8, i9 in u378:WaitForChild("TextButton"):GetChildren() do
    if not i9:IsA("UICorner") then
        i9:Destroy()
    end
end

local mapimg = u333:FindFirstChild("mapimg")
local check = u333:FindFirstChild("check")

if check then
    check.Text = "Start"
end

local u429 = {}
local u430 = {index = 1, audience = "devs", password = ""}
local u431 = {}
local u432 = 0

local function lock(a1) -- Line: 317; upvalues: u92 (val), u82 (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "lock"
    Frame.AnchorPoint = Vector2.new(1, 0)
    Frame.Position = UDim2.fromScale(1, 0)
    Frame.Size = UDim2.fromScale(0.1, 1)
    Frame.BackgroundColor3 = u92
    Frame.BorderSizePixel = 0
    Frame.Parent = a1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0.1, 0)
    UICorner.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.AnchorPoint = Vector2.new(0.5, 0)
    Frame_2.Position = UDim2.fromScale(0.5, 0.45)
    Frame_2.Size = UDim2.fromScale(0.26, 0.38)
    Frame_2.BackgroundColor3 = u82
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.AnchorPoint = Vector2.new(0.5, 1)
    Frame_3.Position = UDim2.fromScale(0.5, 0.5)
    Frame_3.Size = UDim2.fromScale(0.18, 0.3)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Parent = Frame
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0.5, 0)
    UICorner_2.Parent = Frame_3
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = u82
    UIStroke.Thickness = 2
    UIStroke.Parent = Frame_3

    return Frame
end

local function row(a1, a2)
    -- Line: 355
    -- upvalues: u432 (ref), u371 (val), u363 (val), u389 (val), u378 (val), u96 (val), lock (val), u431 (val)
    u432 = u432 + 1
    local v1 = u371:Clone()
    v1.Name = a1
    v1.LayoutOrder = u432
    v1.Parent = u363
    local TextLabel = v1:FindFirstChild("TextLabel")

    if TextLabel then
        TextLabel.Text = a2
        TextLabel.Size = UDim2.fromScale(0.45, 1)
    end

    local TextBox = v1:FindFirstChild("TextBox")
    local v2 = u389:Clone()
    v2.Parent = v1
    local v3 = u378.TextButton:Clone()
    v3.FontFace = u96
    v3.TextScaled = true
    v3.TextColor3 = Color3.new(1, 1, 1)
    v3.AutoButtonColor = false
    v3.Active = false
    v3.Parent = v1
    local v4 = lock(v1)
    local v5 = (TextBox and TextBox.ZIndex or 59) + 1
    v4.ZIndex = v5

    for i, j in v4:GetDescendants() do
        if j:IsA("GuiObject") then
            j.ZIndex = v5 + 1
        end
    end

    u431[a1] = {
        frame = v1,
        label = TextLabel,
        box = TextBox,
        drop = v2,
        toggle = v3,
        lock = v4,
    }

    return u431[a1]
end

local function setRow(a1, a2, a3, a4) -- Line: 388; upvalues: u431 (val), u82 (val), u87 (val), u72 (val), u77 (val)
    local v1 = u431[a1]

    if not v1 then
        return
    end

    v1.drop.Visible = a2 == "drop"
    v1.lock.Visible = a2 == "locked"
    v1.toggle.Visible = a2 == "toggle"
    v1.box.Visible = a2 ~= "toggle"
    v1.box.TextEditable = a2 == "box"
    v1.box.ClearTextOnFocus = false
    v1.box.Size = UDim2.fromScale(if a2 == "drop" then 0.42 else if a2 ~= "locked" then 0.52 else 0.42, 1)
    v1.box.Position = UDim2.fromScale(if a2 == "drop" then 0.88 else if a2 ~= "locked" then 0.98 else 0.88, 0)
    v1.box.TextColor3 = not (a2 ~= "locked") and u82 or u87
    local label = v1.label
    local v2 = not (a2 ~= "locked") and u82 or u87
    label.TextColor3 = v2

    if a2 ~= "box" then
        v1.box.Text = a3 or ""
    elseif v1.box.Text == "" or v1.box:GetAttribute("filled") ~= true then
        v1.box.Text = a3 or ""
        v1.box:SetAttribute("filled", true)
    end

    if a2 == "toggle" then
        v2 = if not a4 then "Off" else "On"
        v1.toggle.Text = v2
        v2 = a4 and u72 or u77
        v1.toggle.BackgroundColor3 = v2
    end
end

row("event", "Event:")
row("audience", "Audience:")
row("map", "Map:")
row("mode", "Gamemode:")
row("timer", "Match Timer:")
row("tickets", "Tickets:")
row("maxplayers", "Max Players:")
row("lent", "Event Vehicles:")
row("own", "Own Vehicles:")
row("password", "Password:")
row("stats", "Stats:")
row("rewards", "Rewards:")
row("missions", "Missions:")
row("playtime", "Playtime:")

local v4 = u432
local UIListLayout = u363:FindFirstChildOfClass("UIListLayout")

if UIListLayout then
    UIListLayout.Padding = UDim.new(0.008, 0)
end

for i10, i11 in u431 do
    i11.frame.Size = UDim2.new(1, 0, math.min(0.0645, 0.96 / v4 - 0.008), 0)
end

local function current() -- Line: 443; upvalues: u429 (ref), u430 (val)
    return u429[u430.index]
end

local function refreshDialog()
    -- Line: 447
    -- upvalues: u429 (ref), u430 (val), u431 (val), u87 (val), u101 (val), u51 (val), u142 (val)
    -- upvalues: ReplicatedStorage (val), setRow (val), u110 (val), u72 (val), u77 (val), mapimg (val), u134 (ref)
    local lend, v1
    local v2 = u429[u430.index]

    if not v2 then
        return
    end

    local v3 = {}

    for i, j in v2.locked or {} do
        v3[j] = true
    end

    local room = v2.room or {}
    local name = v2.name
    local event = u431.event

    if event then
        event.drop.Visible = true
        event.lock.Visible = false
        event.toggle.Visible = false
        event.box.Visible = true
        event.box.TextEditable = false
        event.box.ClearTextOnFocus = false
        event.box.Size = UDim2.fromScale(0.42, 1)
        event.box.Position = UDim2.fromScale(0.88, 0)
        event.box.TextColor3 = u87
        event.label.TextColor3 = u87
        event.box.Text = name or ""
    end

    local v4 = u101[u430.audience]
    local audience = u431.audience

    if audience then
        audience.drop.Visible = true
        audience.lock.Visible = false
        audience.toggle.Visible = false
        audience.box.Visible = true
        audience.box.TextEditable = false
        audience.box.ClearTextOnFocus = false
        audience.box.Size = UDim2.fromScale(0.42, 1)
        audience.box.Position = UDim2.fromScale(0.88, 0)
        audience.box.TextColor3 = u87
        audience.label.TextColor3 = u87
        audience.box.Text = v4 or ""
    end

    local u86 = u51

    if not (#u142 > 0) then
        pcall(function() -- Line: 65; upvalues: u86 (val), ReplicatedStorage (upval), u142 (upval)
            local play_handler = u86:FindFirstChild("play_handler")
            local UI = ReplicatedStorage:FindFirstChild("UI")
            local Garage = UI and UI:FindFirstChild("Garage")
            local v1 = Garage and Garage:FindFirstChild("play")
            v1 = v1 and v1:FindFirstChild("play_handler")
            local v2 = play_handler and play_handler:FindFirstChild("Maps")
                or v1 and v1:FindFirstChild("Maps")

            if not v2 then
                return
            end

            for i, j in require(v2) do
                if type(i) == "string" and type(j) == "table" and j.id then
                    if game:GetService("RunService"):IsStudio() or not string.find(i, "^TEST_") then
                        table.insert(u142, i)
                    end
                end
            end

            table.sort(
                u142,
                function(a1, a2) -- Line: 80
                    return (a1:lower()) < a2:lower()
                end
            )
        end)
    end

    local map = u430.map or room.map
    setRow("map", if v3.map then "locked" else if #u142 ~= 0 then "drop" else "locked", (tostring(map)))
    setRow("mode", if not v3.mode then "text" else "locked", (tostring(room.mode)))

    local timer = u430.timer or room.timer
    setRow("timer", if not v3.timer then "drop" else "locked", u110[timer] or ("%*m"):format((math.floor((timer or 0) / 60))))

    local v5 = if not v3.tickets then "text" else "locked"
    local v6 = room.respawns and ("%* respawns"):format(room.respawns)
        or tostring(room.tickets)

    setRow("tickets", v5, v6)
    setRow("maxplayers", if not v3.maxplayers then "box" else "locked", (tostring(u430.maxplayers or room.maxplayers)))

    local v7 = {}

    for k = 1, 5 do
        lend = v2.lend and v2.lend["slot" .. k]

        if lend then
            table.insert(v7, lend)
        end
    end

    local v8 = #v7 > 0 and table.concat(v7, "  ") or "None"
    local lent = u431.lent

    if lent then
        lent.drop.Visible = false
        lent.lock.Visible = false
        lent.toggle.Visible = false
        lent.box.Visible = true
        lent.box.TextEditable = false
        lent.box.ClearTextOnFocus = false
        lent.box.Size = UDim2.fromScale(0.52, 1)
        lent.box.Position = UDim2.fromScale(0.98, 0)
        lent.box.TextColor3 = u87
        lent.label.TextColor3 = u87
        lent.box.Text = v8 or ""
    end

    v8 = if not v2.only then "Yes" else "No"
    local own = u431.own

    if own then
        own.drop.Visible = false
        own.lock.Visible = false
        own.toggle.Visible = false
        own.box.Visible = true
        own.box.TextEditable = false
        own.box.ClearTextOnFocus = false
        own.box.Size = UDim2.fromScale(0.52, 1)
        own.box.Position = UDim2.fromScale(0.98, 0)
        own.box.TextColor3 = u87
        own.label.TextColor3 = u87
        own.box.Text = v8 or ""
    end

    setRow("password", "box", u430.password)

    u431.password.box.PlaceholderText = "Optional"
    local saves = v2.saves or {}
    local v9 = saves.stats == true
    local stats = u431.stats

    if stats then
        stats.drop.Visible = false
        stats.lock.Visible = false
        stats.toggle.Visible = true
        stats.box.Visible = false
        stats.box.TextEditable = false
        stats.box.ClearTextOnFocus = false
        stats.box.Size = UDim2.fromScale(0.52, 1)
        stats.box.Position = UDim2.fromScale(0.98, 0)
        stats.box.TextColor3 = u87
        stats.label.TextColor3 = u87
        stats.box.Text = ""
        v6 = if not v9 then "Off" else "On"
        stats.toggle.Text = v6
        v6 = v9 and u72 or u77
        stats.toggle.BackgroundColor3 = v6
    end

    v9 = false

    if saves.rewards == true then
        v9 = u430.audience == "everyone"
    end

    local rewards = u431.rewards

    if rewards then
        rewards.drop.Visible = false
        rewards.lock.Visible = false
        rewards.toggle.Visible = true
        rewards.box.Visible = false
        rewards.box.TextEditable = false
        rewards.box.ClearTextOnFocus = false
        rewards.box.Size = UDim2.fromScale(0.52, 1)
        rewards.box.Position = UDim2.fromScale(0.98, 0)
        rewards.box.TextColor3 = u87
        rewards.label.TextColor3 = u87
        rewards.box.Text = ""
        v1 = if not v9 then "Off" else "On"
        rewards.toggle.Text = v1
        v1 = v9 and u72 or u77
        rewards.toggle.BackgroundColor3 = v1
    end

    v9 = saves.missions == true
    local missions = u431.missions

    if missions then
        missions.drop.Visible = false
        missions.lock.Visible = false
        missions.toggle.Visible = true
        missions.box.Visible = false
        missions.box.TextEditable = false
        missions.box.ClearTextOnFocus = false
        missions.box.Size = UDim2.fromScale(0.52, 1)
        missions.box.Position = UDim2.fromScale(0.98, 0)
        missions.box.TextColor3 = u87
        missions.label.TextColor3 = u87
        missions.box.Text = ""
        v1 = if not v9 then "Off" else "On"
        missions.toggle.Text = v1
        v1 = v9 and u72 or u77
        missions.toggle.BackgroundColor3 = v1
    end

    v9 = saves.playtime == true
    local playtime = u431.playtime

    if playtime then
        playtime.drop.Visible = false
        playtime.lock.Visible = false
        playtime.toggle.Visible = true
        playtime.box.Visible = false
        playtime.box.TextEditable = false
        playtime.box.ClearTextOnFocus = false
        playtime.box.Size = UDim2.fromScale(0.52, 1)
        playtime.box.Position = UDim2.fromScale(0.98, 0)
        playtime.box.TextColor3 = u87
        playtime.label.TextColor3 = u87
        playtime.box.Text = ""
        v1 = if not v9 then "Off" else "On"
        playtime.toggle.Text = v1
        v1 = v9 and u72 or u77
        playtime.toggle.BackgroundColor3 = v1
    end

    if mapimg then
        local Image = u134[map] or mapimg.Image
        mapimg.Image = Image
    end
end

u431.event.drop.MouseButton1Click:Connect(function()
    -- Line: 493
    -- upvalues: u429 (ref), u430 (val), u431 (val), refreshDialog (val)
    if #u429 == 0 then
        return
    end

    u430.index = u430.index % #u429 + 1
    u430.map = nil
    u430.timer = nil
    u430.maxplayers = nil
    u430.audience = u429[u430.index].audience

    u431.maxplayers.box:SetAttribute("filled", nil)
    refreshDialog()
end)

u431.audience.drop.MouseButton1Click:Connect(function()
    -- Line: 504
    -- upvalues: u429 (ref), u430 (val), u97 (val), refreshDialog (val)
    if not u429[u430.index] then
        return
    end

    u430.audience = u97[(table.find(u97, u430.audience) or 1) % #u97 + 1]
    refreshDialog()
end)

u431.map.drop.MouseButton1Click:Connect(function()
    -- Line: 515
    -- upvalues: u429 (ref), u430 (val), u142 (val), refreshDialog (val)
    local v1 = u429[u430.index]

    if v1 and #u142 ~= 0 then
        local find = table.find
        local map = u430.map or v1.room and v1.room.map
        u430.map = u142[(find(u142, map) or 0) % #u142 + 1]

        refreshDialog()
    end
end)

u431.timer.drop.MouseButton1Click:Connect(function()
    -- Line: 525
    -- upvalues: u429 (ref), u430 (val), u104 (val), refreshDialog (val)
    local v1 = u429[u430.index]

    if not v1 then
        return
    end

    local timer = u430.timer or v1.room and v1.room.timer or 1800
    u430.timer = u104[(table.find(u104, timer) or 0) % #u104 + 1]

    refreshDialog()
end)

u431.maxplayers.box.FocusLost:Connect(function() -- Line: 536; upvalues: u431 (val), u430 (val), refreshDialog (val)
    local v1 = tonumber(u431.maxplayers.box.Text)
    local v2 = v1 and math.clamp(math.floor(v1), 2, 50) or nil
    u430.maxplayers = v2

    refreshDialog()
end)

u431.password.box.FocusLost:Connect(function() -- Line: 542; upvalues: u430 (val), u431 (val)
    u430.password = string.sub(u431.password.box.Text, 1, 32)
end)

local function openDialog()
    -- Line: 546
    -- upvalues: Events (val), u429 (ref), u430 (val), u431 (val), refreshDialog (val), focus (val), u333 (val)
    local success, err = pcall(Events.InvokeServer, Events, "list")
    local v1 = success and not (type(err) ~= "table") and err or nil

    if v1 and v1.dev then
        u429 = {}

        for i, j in v1.events or {} do
            if j.on then
                table.insert(u429, j)
            end
        end

        if #u429 == 0 then
            return
        end

        u430.index = math.clamp(u430.index, 1, #u429)
        u430.audience = u429[u430.index].audience
        u430.map = nil
        u430.timer = nil
        u430.maxplayers = nil
        u430.password = ""

        u431.maxplayers.box:SetAttribute("filled", nil)

        u431.password.box.Text = ""
        refreshDialog()

        focus.Visible = true
        u333.Visible = true
    end
end

local _shared = shared

function _shared.openEventStart(a1)
    -- Line: 576
    -- upvalues: u51 (val), showPage (val), openDialog (val), u429 (ref), u430 (val), u431 (val), refreshDialog (val)
    u51.Visible = true
    showPage(true)
    openDialog()

    for i, j in u429 do
        if j.id == a1 then
            u430.index = i
            u430.audience = j.audience
            u430.map = nil
            u430.timer = nil
            u430.maxplayers = nil

            u431.maxplayers.box:SetAttribute("filled", nil)
            refreshDialog()

            return
        end
    end
end

local close = u333:FindFirstChild("close")

if close then
    close.MouseButton1Click:Connect(function() -- Line: 570; upvalues: u333 (val), focus (val)
        u333.Visible = false
        focus.Visible = false
    end)
end

if create_2 then
    create_2.MouseButton1Click:Connect(openDialog)
end

;(u51:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 599; upvalues: u51 (val), u333 (val)
    if not u51.Visible then
        u333.Visible = false
    end
end)

local u629 = false

if check then
    check.MouseButton1Click:Connect(function()
        -- Line: 607
        -- upvalues: u429 (ref), u430 (val), u629 (ref), check (val), Events (val)
        local v1 = u429[u430.index]

        if v1 and not u629 then
            u629 = true
            check.Text = "Starting"
            local success, err = pcall(
                Events.InvokeServer,
                Events,
                "start",
                v1.id,
                {
                    audience = u430.audience,
                    map = u430.map,
                    timer = u430.timer,
                    maxplayers = u430.maxplayers,
                    password = u430.password,
                }
            )

            if not success or type(err) ~= "table" or not err.ok then
                check.Text = success and not (type(err) ~= "table") and err.why or "Start"
                task.delay(
                    2,
                    function() -- Line: 623; upvalues: check (upval)
                        check.Text = "Start"
                    end
                )
            end

            u629 = false
        end
    end)
end