-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["EventsTab.local 2"]
-- Decompile time: 47.31 ms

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

if v2 and v2.dev then
    local Garage = v1:WaitForChild("Garage", 60)
    local u48 = Garage

    if u48 then
        u48 = Garage:WaitForChild("play", 30)
    end

    if not u48 then
        return
    end

    Color3.fromRGB(232, 163, 61)

    local u59 = Color3.fromRGB(28, 31, 40)
    local u64 = Color3.fromRGB(25, 25, 25)
    local u69 = Color3.fromRGB(63, 138, 79)
    local u74 = Color3.fromRGB(195, 50, 55)
    local u79 = Color3.fromRGB(138, 138, 138)
    local u84 = Color3.fromRGB(200, 200, 200)
    local u89 = Color3.fromRGB(44, 44, 44)
    local u93 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular)
    local u94 = {"devs", "testers", "everyone"}
    local u98 = {devs = "Devs", testers = "Testers", everyone = "Everyone"}
    local u99 = {devs = "DEVS", testers = "TESTERS", everyone = "OPEN"}
    local u100 = {devs = "#e8a33d", testers = "#bdcbff", everyone = "#9fd49a"}
    local u101 = {600, 1200, 1800, 3600, 7200}
    local u107 = {
        [600] = "10m",
        [1200] = "20m",
        [1800] = "30m",
        [3600] = "1h",
        [7200] = "2h",
    }
    local u118 = {"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"}
    local u131 = {}

    pcall(function() -- Line: 53; upvalues: u131 (ref), ReplicatedStorage (val)
        u131 = require(ReplicatedStorage:WaitForChild("map_imgs", 10))
    end)

    local options = u48:WaitForChild("options")
    local servers = u48:WaitForChild("servers")
    local pages = servers:WaitForChild("pages")
    local buttons = servers:WaitForChild("buttons")
    local v3 = pages:WaitForChild("custom")
    local create = u48:WaitForChild("create")
    local focus = u48:WaitForChild("focus")
    local code = u48:WaitForChild("code")

    local function rank(a1) -- Line: 66; upvalues: u94 (val)
        return table.find(u94, a1) or 1
    end

    local function endsText(a1) -- Line: 70; upvalues: u118 (val)
        if type(a1) ~= "number" then
            return ""
        end

        local v1 = os.date("!*t", a1)

        return (("Ends %* %*"):format(v1.day, u118[v1.month]))
    end

    local u179 = options:WaitForChild("custom"):Clone()
    u179.Name = "events"
    u179.Text = "Events"
    u179.BackgroundColor3 = u64
    u179.LayoutOrder = 4
    u179.Parent = options

    for i, j in options:GetChildren() do
        if j:IsA("GuiButton") then
            j.Size = UDim2.new(0.2, -4, 1, 0)

            if j.Name == "friends" then
                j.LayoutOrder = 5
            end
        end
    end

    local u198 = v3:Clone()
    u198.Name = "events"
    u198.Visible = false

    for k, n in u198:GetChildren() do
        if n:IsA("GuiObject") and n.Name ~= "template" then
            n:Destroy()
        end
    end

    u198.Parent = pages
    local u219 = u198:WaitForChild("template")
    local extra = u198:FindFirstChild("extra")
    local create_2 = extra and extra:FindFirstChild("create")

    if create_2 then
        create_2.Text = "+ START EVENT"
    end

    local empty = extra

    if empty then
        empty = extra:FindFirstChild("empty")
    end

    if empty then
        empty.Text = "No event rooms"
    end

    local function showPage(a1)
        -- Line: 116
        -- upvalues: u198 (val), u179 (val), u59 (val), u64 (val), pages (val), options (val), buttons (val)
        u198.Visible = a1
        u179.BackgroundColor3 = a1 and u59 or u64

        if a1 then
            for i, j in pages:GetChildren() do
                if j:IsA("GuiObject") and j ~= u198 then
                    j.Visible = false
                end
            end

            for k, n in options:GetChildren() do
                if n:IsA("GuiButton") and n ~= u179 then
                    n.BackgroundColor3 = u64
                end
            end

            buttons.Visible = false
        end
    end

    u179.MouseButton1Click:Connect(function() -- Line: 134; upvalues: showPage (val)
        showPage(true)
    end)

    for m, i5 in options:GetChildren() do
        if i5:IsA("GuiButton") and i5 ~= u179 then
            i5.MouseButton1Click:Connect(function() -- Line: 139; upvalues: u198 (val), u179 (val), u64 (val)
                u198.Visible = false
                u179.BackgroundColor3 = u64
            end)
        end
    end

    local function join(a1) -- Line: 147; upvalues: focus (val), code (val), ReplicatedStorage (val)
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
        -- Line: 164
        -- upvalues: u198 (val), u219 (val), extra (val), empty (val), u100 (val), u99 (val), u118 (val), u131 (ref)
        -- upvalues: join (val)
        local creator, desc, ends, icon, play, plrs, set, tier, v1, v2, v3, v4, v5, v6

        for i, j in u198:GetChildren() do
            if j:IsA("GuiObject") and j ~= u219 and j ~= extra then
                j:Destroy()
            end
        end

        if empty then
            empty.Visible = #a1 == 0
        end

        local v7 = nil
        local v8 = nil

        for k, n in a1, v7, v8 do
            if k > 6 then
                break
            end

            v5 = u219:Clone()
            v5.Name = tostring(n.serverid)
            v5.LayoutOrder = k
            v5.Visible = true
            local frame = v5:FindFirstChild("frame")

            if frame then
                v6 = u100[n.audience] or "#e8a33d"

                function set(a1, a2) -- Line: 184; upvalues: frame (val)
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

                v2 = u99[n.audience] or "DEVS"
                ends = n.ends

                if type(ends) == "number" then
                    v4 = os.date("!*t", ends)
                    v3 = ("Ends %* %*"):format(v4.day, u118[v4.month])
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
                v1 = u131[n.map]

                if icon and v1 then
                    icon.Image = v1
                end
            end

            play = v5:FindFirstChild("play")

            if play then
                play.MouseButton1Click:Connect(function() -- Line: 204; upvalues: join (upval), n (val)
                    join(n)
                end)
            end

            v5.Parent = u198
        end
    end

    local ServerMemory = ReplicatedStorage:FindFirstChild("ServerMemory")

    if ServerMemory then
        ServerMemory.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6) -- Line: 214; upvalues: render (val)
            if type(a6) == "table" then
                render(a6)
            end
        end)
    end

    render(
        v2.rooms or {}
    )

    local u327 = create:Clone()
    u327.Name = "eventstart"
    u327.Visible = false
    u327.Parent = u48

    for i6, i7 in u327:GetDescendants() do
        if i7:IsA("LuaSourceContainer") then
            i7:Destroy()
        end
    end

    local v4 = u327:FindFirstChild("title")

    if v4 then
        v4.Text = "Start Event"
    end

    local u357 = u327:WaitForChild("settings")
    local u365 = u357:WaitForChild("Pass"):Clone()
    local u372 = u357:WaitForChild("Damage"):Clone()
    local u383 = (u357:WaitForChild("Map")):WaitForChild("Drop"):Clone()

    for i8, i9 in u357:GetChildren() do
        if i9:IsA("GuiObject") then
            i9:Destroy()
        end
    end

    for i10, i11 in u372:WaitForChild("TextButton"):GetChildren() do
        if not i11:IsA("UICorner") then
            i11:Destroy()
        end
    end

    local mapimg = u327:FindFirstChild("mapimg")
    local check = u327:FindFirstChild("check")

    if check then
        check.Text = "Start"
    end

    local u423 = {}
    local u424 = {index = 1, audience = "devs", password = ""}
    local u425 = {}
    local u426 = 0

    local function lock(a1) -- Line: 266; upvalues: u89 (val), u79 (val)
        local Frame = Instance.new("Frame")
        Frame.Name = "lock"
        Frame.AnchorPoint = Vector2.new(1, 0)
        Frame.Position = UDim2.fromScale(1, 0)
        Frame.Size = UDim2.fromScale(0.1, 1)
        Frame.BackgroundColor3 = u89
        Frame.BorderSizePixel = 0
        Frame.Parent = a1
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.1, 0)
        UICorner.Parent = Frame
        local Frame_2 = Instance.new("Frame")
        Frame_2.AnchorPoint = Vector2.new(0.5, 0)
        Frame_2.Position = UDim2.fromScale(0.5, 0.45)
        Frame_2.Size = UDim2.fromScale(0.26, 0.38)
        Frame_2.BackgroundColor3 = u79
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
        UIStroke.Color = u79
        UIStroke.Thickness = 2
        UIStroke.Parent = Frame_3

        return Frame
    end

    local function row(a1, a2)
        -- Line: 304
        -- upvalues: u426 (ref), u365 (val), u357 (val), u383 (val), u372 (val), u93 (val), lock (val), u425 (val)
        u426 = u426 + 1
        local v1 = u365:Clone()
        v1.Name = a1
        v1.LayoutOrder = u426
        v1.Parent = u357
        local TextLabel = v1:FindFirstChild("TextLabel")

        if TextLabel then
            TextLabel.Text = a2
            TextLabel.Size = UDim2.fromScale(0.45, 1)
        end

        local TextBox = v1:FindFirstChild("TextBox")
        local v2 = u383:Clone()
        v2.Parent = v1
        local v3 = u372.TextButton:Clone()
        v3.FontFace = u93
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

        u425[a1] = {
            frame = v1,
            label = TextLabel,
            box = TextBox,
            drop = v2,
            toggle = v3,
            lock = v4,
        }

        return u425[a1]
    end

    local function setRow(a1, a2, a3, a4)
        -- Line: 337
        -- upvalues: u425 (val), u79 (val), u84 (val), u69 (val), u74 (val)
        local v1 = u425[a1]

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
        v1.box.TextColor3 = not (a2 ~= "locked") and u79 or u84
        local label = v1.label
        local v2 = not (a2 ~= "locked") and u79 or u84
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
            v2 = a4 and u69 or u74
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

    local v5 = u426
    local UIListLayout = u357:FindFirstChildOfClass("UIListLayout")

    if UIListLayout then
        UIListLayout.Padding = UDim.new(0.008, 0)
    end

    for i12, i13 in u425 do
        i13.frame.Size = UDim2.new(1, 0, math.min(0.0645, 0.96 / v5 - 0.008), 0)
    end

    local function current() -- Line: 392; upvalues: u423 (ref), u424 (val)
        return u423[u424.index]
    end

    local function refreshDialog()
        -- Line: 396
        -- upvalues: u423 (ref), u424 (val), u94 (val), u425 (val), u84 (val), u98 (val), u79 (val), setRow (val)
        -- upvalues: u107 (val), u69 (val), u74 (val), mapimg (val), u131 (ref)
        local lend, v1, v2
        local v3 = u423[u424.index]

        if not v3 then
            return
        end

        local v4 = {}

        for i, j in v3.locked or {} do
            v4[j] = true
        end

        local room = v3.room or {}
        local v5 = table.find(u94, u424.audience) or 1

        if (table.find(u94, v3.audience) or 1) < v5 then
            u424.audience = v3.audience
        end

        local name = v3.name
        local event = u425.event

        if event then
            event.drop.Visible = true
            event.lock.Visible = false
            event.toggle.Visible = false
            event.box.Visible = true
            event.box.TextEditable = false
            event.box.ClearTextOnFocus = false
            event.box.Size = UDim2.fromScale(0.42, 1)
            event.box.Position = UDim2.fromScale(0.88, 0)
            event.box.TextColor3 = u84
            event.label.TextColor3 = u84
            event.box.Text = name or ""
        end

        v5 = u98[u424.audience]
        local audience_3 = u425.audience

        if audience_3 then
            audience_3.drop.Visible = true
            audience_3.lock.Visible = false
            audience_3.toggle.Visible = false
            audience_3.box.Visible = true
            audience_3.box.TextEditable = false
            audience_3.box.ClearTextOnFocus = false
            audience_3.box.Size = UDim2.fromScale(0.42, 1)
            audience_3.box.Position = UDim2.fromScale(0.88, 0)
            audience_3.box.TextColor3 = u84
            audience_3.label.TextColor3 = u84
            audience_3.box.Text = v5 or ""
        end

        v5 = tostring(room.map)
        local map_2 = u425.map

        if map_2 then
            map_2.drop.Visible = false
            map_2.lock.Visible = true
            map_2.toggle.Visible = false
            map_2.box.Visible = true
            map_2.box.TextEditable = false
            map_2.box.ClearTextOnFocus = false
            map_2.box.Size = UDim2.fromScale(0.42, 1)
            map_2.box.Position = UDim2.fromScale(0.88, 0)
            v1 = u79 or u84
            map_2.box.TextColor3 = v1
            v1 = u79 or u84
            map_2.label.TextColor3 = v1
            map_2.box.Text = v5 or ""
        end

        setRow("mode", if not v4.mode then "text" else "locked", (tostring(room.mode)))

        local timer = u424.timer or room.timer
        setRow("timer", if not v4.timer then "drop" else "locked", u107[timer] or ("%*m"):format((math.floor((timer or 0) / 60))))

        v1 = if not v4.tickets then "text" else "locked"
        local v6 = room.respawns and ("%* respawns"):format(room.respawns)
            or tostring(room.tickets)

        setRow("tickets", v1, v6)
        setRow("maxplayers", if not v4.maxplayers then "box" else "locked", (tostring(u424.maxplayers or room.maxplayers)))

        v5 = {}

        for k = 1, 5 do
            lend = v3.lend and v3.lend["slot" .. k]

            if lend then
                table.insert(v5, lend)
            end
        end

        local v7 = #v5 > 0 and table.concat(v5, "  ") or "None"
        local lent = u425.lent

        if lent then
            lent.drop.Visible = false
            lent.lock.Visible = false
            lent.toggle.Visible = false
            lent.box.Visible = true
            lent.box.TextEditable = false
            lent.box.ClearTextOnFocus = false
            lent.box.Size = UDim2.fromScale(0.52, 1)
            lent.box.Position = UDim2.fromScale(0.98, 0)
            lent.box.TextColor3 = u84
            lent.label.TextColor3 = u84
            lent.box.Text = v7 or ""
        end

        v7 = if not v3.only then "Yes" else "No"
        local own = u425.own

        if own then
            own.drop.Visible = false
            own.lock.Visible = false
            own.toggle.Visible = false
            own.box.Visible = true
            own.box.TextEditable = false
            own.box.ClearTextOnFocus = false
            own.box.Size = UDim2.fromScale(0.52, 1)
            own.box.Position = UDim2.fromScale(0.98, 0)
            own.box.TextColor3 = u84
            own.label.TextColor3 = u84
            own.box.Text = v7 or ""
        end

        setRow("password", "box", u424.password)

        u425.password.box.PlaceholderText = "Optional"
        local saves = v3.saves or {}
        local v8 = saves.stats == true
        local stats = u425.stats

        if stats then
            stats.drop.Visible = false
            stats.lock.Visible = false
            stats.toggle.Visible = true
            stats.box.Visible = false
            stats.box.TextEditable = false
            stats.box.ClearTextOnFocus = false
            stats.box.Size = UDim2.fromScale(0.52, 1)
            stats.box.Position = UDim2.fromScale(0.98, 0)
            stats.box.TextColor3 = u84
            stats.label.TextColor3 = u84
            stats.box.Text = ""
            v6 = if not v8 then "Off" else "On"
            stats.toggle.Text = v6
            v6 = v8 and u69 or u74
            stats.toggle.BackgroundColor3 = v6
        end

        v8 = false

        if saves.rewards == true then
            v8 = u424.audience == "everyone"
        end

        local rewards = u425.rewards

        if rewards then
            rewards.drop.Visible = false
            rewards.lock.Visible = false
            rewards.toggle.Visible = true
            rewards.box.Visible = false
            rewards.box.TextEditable = false
            rewards.box.ClearTextOnFocus = false
            rewards.box.Size = UDim2.fromScale(0.52, 1)
            rewards.box.Position = UDim2.fromScale(0.98, 0)
            rewards.box.TextColor3 = u84
            rewards.label.TextColor3 = u84
            rewards.box.Text = ""
            v2 = if not v8 then "Off" else "On"
            rewards.toggle.Text = v2
            v2 = v8 and u69 or u74
            rewards.toggle.BackgroundColor3 = v2
        end

        v8 = saves.missions == true
        local missions = u425.missions

        if missions then
            missions.drop.Visible = false
            missions.lock.Visible = false
            missions.toggle.Visible = true
            missions.box.Visible = false
            missions.box.TextEditable = false
            missions.box.ClearTextOnFocus = false
            missions.box.Size = UDim2.fromScale(0.52, 1)
            missions.box.Position = UDim2.fromScale(0.98, 0)
            missions.box.TextColor3 = u84
            missions.label.TextColor3 = u84
            missions.box.Text = ""
            v2 = if not v8 then "Off" else "On"
            missions.toggle.Text = v2
            v2 = v8 and u69 or u74
            missions.toggle.BackgroundColor3 = v2
        end

        v8 = saves.playtime == true
        local playtime = u425.playtime

        if playtime then
            playtime.drop.Visible = false
            playtime.lock.Visible = false
            playtime.toggle.Visible = true
            playtime.box.Visible = false
            playtime.box.TextEditable = false
            playtime.box.ClearTextOnFocus = false
            playtime.box.Size = UDim2.fromScale(0.52, 1)
            playtime.box.Position = UDim2.fromScale(0.98, 0)
            playtime.box.TextColor3 = u84
            playtime.label.TextColor3 = u84
            playtime.box.Text = ""
            v2 = if not v8 then "Off" else "On"
            playtime.toggle.Text = v2
            v2 = v8 and u69 or u74
            playtime.toggle.BackgroundColor3 = v2
        end

        if mapimg then
            local Image = u131[room.map] or mapimg.Image
            mapimg.Image = Image
        end
    end

    u425.event.drop.MouseButton1Click:Connect(function()
        -- Line: 444
        -- upvalues: u423 (ref), u424 (val), u425 (val), refreshDialog (val)
        if #u423 == 0 then
            return
        end

        u424.index = u424.index % #u423 + 1
        u424.timer = nil
        u424.maxplayers = nil
        u424.audience = u423[u424.index].audience

        u425.maxplayers.box:SetAttribute("filled", nil)
        refreshDialog()
    end)

    u425.audience.drop.MouseButton1Click:Connect(function()
        -- Line: 455
        -- upvalues: u423 (ref), u424 (val), u94 (val), refreshDialog (val)
        local v1 = u423[u424.index]

        if not v1 then
            return
        end

        u424.audience = u94[(table.find(u94, u424.audience) or 1) % (table.find(u94, v1.audience) or 1) + 1]
        refreshDialog()
    end)

    u425.timer.drop.MouseButton1Click:Connect(function()
        -- Line: 465
        -- upvalues: u423 (ref), u424 (val), u101 (val), refreshDialog (val)
        local v1 = u423[u424.index]

        if not v1 then
            return
        end

        local timer = u424.timer or v1.room and v1.room.timer or 1800
        u424.timer = u101[(table.find(u101, timer) or 0) % #u101 + 1]

        refreshDialog()
    end)

    u425.maxplayers.box.FocusLost:Connect(function()
        -- Line: 476
        -- upvalues: u425 (val), u424 (val), refreshDialog (val)
        local v1 = tonumber(u425.maxplayers.box.Text)
        local v2 = v1 and math.clamp(math.floor(v1), 2, 50) or nil
        u424.maxplayers = v2

        refreshDialog()
    end)

    u425.password.box.FocusLost:Connect(function() -- Line: 482; upvalues: u424 (val), u425 (val)
        u424.password = string.sub(u425.password.box.Text, 1, 32)
    end)

    local function openDialog()
        -- Line: 486
        -- upvalues: Events (val), u423 (ref), u424 (val), u425 (val), refreshDialog (val), focus (val), u327 (val)
        local success, err = pcall(Events.InvokeServer, Events, "list")
        local v1 = success and not (type(err) ~= "table") and err or nil

        if v1 and v1.dev then
            u423 = {}

            for i, j in v1.events or {} do
                if j.on then
                    table.insert(u423, j)
                end
            end

            if #u423 == 0 then
                return
            end

            u424.index = math.clamp(u424.index, 1, #u423)
            u424.audience = u423[u424.index].audience
            u424.timer = nil
            u424.maxplayers = nil
            u424.password = ""

            u425.maxplayers.box:SetAttribute("filled", nil)

            u425.password.box.Text = ""
            refreshDialog()

            focus.Visible = true
            u327.Visible = true
        end
    end

    local _shared = shared

    function _shared.openEventStart(a1)
        -- Line: 516
        -- upvalues: u48 (val), showPage (val), openDialog (val), u423 (ref), u424 (val), u425 (val)
        -- upvalues: refreshDialog (val)
        u48.Visible = true
        showPage(true)
        openDialog()

        for i, j in u423 do
            if j.id == a1 then
                u424.index = i
                u424.audience = j.audience
                u424.timer = nil
                u424.maxplayers = nil

                u425.maxplayers.box:SetAttribute("filled", nil)
                refreshDialog()

                return
            end
        end
    end

    local close = u327:FindFirstChild("close")

    if close then
        close.MouseButton1Click:Connect(function() -- Line: 510; upvalues: u327 (val), focus (val)
            u327.Visible = false
            focus.Visible = false
        end)
    end

    if create_2 then
        create_2.MouseButton1Click:Connect(openDialog)
    end

    ;(u48:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 539; upvalues: u48 (val), u327 (val)
        if not u48.Visible then
            u327.Visible = false
        end
    end)

    local u615 = false

    if check then
        check.MouseButton1Click:Connect(function()
            -- Line: 547
            -- upvalues: u423 (ref), u424 (val), u615 (ref), check (val), Events (val)
            local v1 = u423[u424.index]

            if v1 and not u615 then
                u615 = true
                check.Text = "Starting"
                local success, err = pcall(
                    Events.InvokeServer,
                    Events,
                    "start",
                    v1.id,
                    {
                        audience = u424.audience,
                        timer = u424.timer,
                        maxplayers = u424.maxplayers,
                        password = u424.password,
                    }
                )

                if not success or type(err) ~= "table" or not err.ok then
                    check.Text = success and not (type(err) ~= "table") and err.why or "Start"
                    task.delay(
                        2,
                        function() -- Line: 562; upvalues: check (upval)
                            check.Text = "Start"
                        end
                    )
                end

                u615 = false
            end
        end)
    end
end