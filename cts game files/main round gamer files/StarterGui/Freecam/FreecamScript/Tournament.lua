-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Tournament
-- Decompile time: 89.72 ms

local u0 = {}
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local u36 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
local u41 = TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
local u46 = Color3.fromRGB(91, 91, 91)
local u47 = nil
local u48 = nil
local u49 = nil
local u50 = nil
local u51 = nil
local u52 = nil
local u53 = nil
local u54 = nil
local u55 = nil
local u56 = nil
local u57 = false
local u58 = false
local u59 = {}
local u60 = {}
local u61 = {}
local u62 = {}
local u63 = nil
local u64 = nil
local u65 = false
local u66 = nil
local u67 = nil

local function isRef() -- Line: 43; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("ref") == true
end

local function addconn(a1) -- Line: 47; upvalues: u59 (val)
    table.insert(u59, a1)
    return a1
end

local function dropconns(a1) -- Line: 52
    for i, v in ipairs(a1) do
        pcall(function() -- Line: 54; upvalues: v (val)
            v:Disconnect()
        end)
    end

    table.clear(a1)
end

local function killthread(a1) -- Line: 59; upvalues: u62 (val)
    if u62[a1] then
        pcall(task.cancel, u62[a1])

        u62[a1] = nil
    end
end

local function vehicles() -- Line: 66
    return workspace:FindFirstChild("Vehicles")
end

local function chassisOf(a1) -- Line: 70
    local Vehicles = workspace:FindFirstChild("Vehicles")
    return Vehicles and Vehicles:FindFirstChild("Chassis" .. a1.Name) or nil
end

local function setHighlight(a1) -- Line: 75
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local refhighlight = CurrentCamera:FindFirstChild("refhighlight")

    if refhighlight then
        refhighlight:Destroy()
    end

    if not a1 then
        return
    end

    local Highlight = Instance.new("Highlight")
    Highlight.Name = "refhighlight"
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 0.35
    Highlight.Adornee = a1
    Highlight.Parent = CurrentCamera
end

local function focus(a1) -- Line: 92; upvalues: u67 (ref), u66 (ref), u56 (ref)
    if a1 and a1 ~= u67 then
        u67 = a1
        u66 = a1
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local refhighlight = CurrentCamera:FindFirstChild("refhighlight")

            if refhighlight then
                refhighlight:Destroy()
            end

            if a1 then
                local Highlight = Instance.new("Highlight")
                Highlight.Name = "refhighlight"
                Highlight.FillTransparency = 1
                Highlight.OutlineTransparency = 0.35
                Highlight.Adornee = a1
                Highlight.Parent = CurrentCamera
            end
        end

        if u56 then
            local success, err = pcall(u56, a1)

            if not success then
                warn((("[tournament] focus callback: %*"):format(err)))
            end
        end

        return true
    end

    u67 = nil
    u66 = nil
    local CurrentCamera_2 = workspace.CurrentCamera

    if CurrentCamera_2 then
        local refhighlight_2 = CurrentCamera_2:FindFirstChild("refhighlight")

        if refhighlight_2 then
            refhighlight_2:Destroy()
        end
    end

    return false
end

local function clearRoster()
    -- Line: 110
    -- upvalues: u61 (val), dropconns (val), u62 (val), u49 (ref), u50 (ref), u51 (ref), u52 (ref)
    local v1

    for k, v in pairs(u61) do
        dropconns(v)

        u61[k] = nil
    end

    if u62.pick then
        pcall(task.cancel, u62.pick)

        u62.pick = nil
    end

    for i, i2 in ipairs({u49, u50}) do
        v1 = not (i2 ~= u49) and u51 or u52

        for i3, j in ipairs(i2:GetChildren()) do
            if j ~= v1 and j:IsA("TextButton") then
                j:Destroy()
            end
        end
    end
end

local function addRow(a1)
    -- Line: 128
    -- upvalues: LocalPlayer (val), u51 (ref), u52 (ref), u61 (val), u46 (val), TweenService (val), u36 (val)
    -- upvalues: focus (val), u53 (ref), u62 (val), u41 (val), u67 (ref), u66 (ref)
    local u13

    if not a1.Team or a1:GetAttribute("ref") then
        return
    end

    if not (a1.Team == LocalPlayer.Team) then
        u13 = u52
    else
        u13 = u51

        if not u13 then
            u13 = u52
        end
    end

    local u18 = u13:Clone()
    u18.Name = a1.Name
    u18.Player.Text = a1.DisplayName
    local ClanInfo = u18.ClanInfo
    local v1 = a1:GetAttribute("tag") and ("[%*]"):format((a1:GetAttribute("tag"))) or ""
    ClanInfo.Text = v1
    local v2 = {}
    u61[u18] = v2

    if not a1:GetAttribute("tag") then
        table.insert(
            v2,
            ((a1:GetAttributeChangedSignal("tag")):Connect(function() -- Line: 145; upvalues: u18 (val), a1 (val)
                if u18.Parent and u18:FindFirstChild("ClanInfo") then
                    u18.ClanInfo.Text = ("[%*]"):format((a1:GetAttribute("tag")))
                end
            end))
        )
    end

    local function alive() -- Line: 152; upvalues: a1 (val)
        local Vehicles = workspace:FindFirstChild("Vehicles")
        return (Vehicles and Vehicles:FindFirstChild("Chassis" .. a1.Name) or nil) ~= nil
    end

    local function paint(a1_2)
        -- Line: 156
        -- upvalues: a1 (val), u13 (val), u46 (upval), u18 (val), TweenService (upval), u36 (upval)
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local BackgroundColor3 = (Vehicles and Vehicles:FindFirstChild("Chassis" .. a1.Name) or nil)
            ~= nil
            and u13.BackgroundColor3
            or u46

        if a1_2 then
            u18.BackgroundColor3 = BackgroundColor3
            return
        end

        TweenService:Create(
            u18,
            u36,
            {BackgroundColor3 = BackgroundColor3}
        ):Play()
    end

    local Vehicles = workspace:FindFirstChild("Vehicles")
    u18.BackgroundColor3 = (Vehicles and Vehicles:FindFirstChild("Chassis" .. a1.Name) or nil) ~= nil
        and u13.BackgroundColor3
        or u46
    local Vehicles_2 = workspace:FindFirstChild("Vehicles")

    if Vehicles_2 then
        table.insert(
            v2,
            (Vehicles_2.ChildAdded:Connect(function(a1_2)
                -- Line: 169
                -- upvalues: a1 (val), u13 (val), u46 (upval), TweenService (upval), u18 (val), u36 (upval)
                if a1_2.Name == "Chassis" .. a1.Name then
                    local Vehicles = workspace:FindFirstChild("Vehicles")
                    local BackgroundColor3 = (Vehicles
                        and Vehicles:FindFirstChild("Chassis" .. a1.Name)
                        or nil)
                        ~= nil
                        and u13.BackgroundColor3
                        or u46

                    TweenService:Create(
                        u18,
                        u36,
                        {BackgroundColor3 = BackgroundColor3}
                    ):Play()
                end
            end))
        )

        table.insert(
            v2,
            (Vehicles_2.ChildRemoved:Connect(function(a1_2)
                -- Line: 172
                -- upvalues: a1 (val), u13 (val), u46 (upval), TweenService (upval), u18 (val), u36 (upval)
                if a1_2.Name == "Chassis" .. a1.Name then
                    local Vehicles = workspace:FindFirstChild("Vehicles")
                    local BackgroundColor3 = (Vehicles
                        and Vehicles:FindFirstChild("Chassis" .. a1.Name)
                        or nil)
                        ~= nil
                        and u13.BackgroundColor3
                        or u46

                    TweenService:Create(
                        u18,
                        u36,
                        {BackgroundColor3 = BackgroundColor3}
                    ):Play()
                end
            end))
        )
    end

    table.insert(
        v2,
        (u18.MouseButton1Click:Connect(function()
            -- Line: 177
            -- upvalues: a1 (val), focus (upval), u53 (upval), u18 (val), u62 (upval), TweenService (upval), u41 (upval)
            -- upvalues: u67 (upval), u66 (upval)
            local Vehicles = workspace:FindFirstChild("Vehicles")
            local v1 = Vehicles and Vehicles:FindFirstChild("Chassis" .. a1.Name) or nil

            if not v1 then
                return
            end

            local v2 = focus(v1)

            if u53 then
                u53.Text = v2 and a1.DisplayName or ""
            end

            if not v2 then
                u18.UIStroke.Color = Color3.fromRGB()
                u18.UIStroke.Transparency = 0.79
                u18.UIStroke.Thickness = 2

                return
            end

            u18.UIStroke.Color = Color3.fromRGB(255, 255, 255)
            u18.UIStroke.Transparency = 0.1
            u18.UIStroke.Thickness = 3

            if u62.pick then
                pcall(task.cancel, u62.pick)

                u62.pick = nil
            end

            u62.pick = task.spawn(function()
                -- Line: 200
                -- upvalues: TweenService (upval), u41 (upval), u18 (upval), u67 (upval), u66 (upval), u62 (upval)
                task.wait(1)

                local CurrentCamera = workspace.CurrentCamera
                local refhighlight = CurrentCamera and CurrentCamera:FindFirstChild("refhighlight")

                if refhighlight then
                    TweenService:Create(
                        refhighlight,
                        u41,
                        {OutlineTransparency = 1}
                    ):Play()
                end

                if u18.Parent then
                    local v1 = TweenService:Create(
                        u18.UIStroke,
                        u41,
                        {Transparency = 0.79, Thickness = 2, Color = Color3.fromRGB()}
                    )
                    v1:Play()
                    v1.Completed:Wait()
                end

                local v2 = CurrentCamera and CurrentCamera:FindFirstChild("refhighlight")

                if v2 then
                    v2:Destroy()
                end

                u67 = nil
                u66 = nil
                u62.pick = nil
            end)
        end))
    )

    u18.Parent = u13.Parent
    u18.Visible = true
end

local function buildRoster() -- Line: 231; upvalues: Players (val), addRow (val)
    for i, v in ipairs(Players:GetPlayers()) do
        addRow(v)
    end
end

local function u80() -- Line: 237; upvalues: u65 (ref), u58 (ref), clearRoster (val), Players (val), addRow (val)
    if not u65 and u58 then
        u65 = true
        task.defer(function()
            -- Line: 241
            -- upvalues: u65 (upval), u58 (upval), clearRoster (upval), Players (upval), addRow (upval)
            u65 = false

            if not u58 then
                return
            end

            clearRoster()

            for i, v in ipairs(Players:GetPlayers()) do
                addRow(v)
            end
        end)
    end
end

local function startKillfeed()
    -- Line: 249
    -- upvalues: ReplicatedStorage (val), u55 (ref), LocalPlayer (val), u47 (ref), TweenService (val), Debris (val)
    -- upvalues: u59 (val)
    local KillFeed2 = ReplicatedStorage:FindFirstChild("KillFeed2")

    if KillFeed2 and u55 then
        local KillRemote = ReplicatedStorage:FindFirstChild("KillRemote")

        if not KillRemote then
            return
        end

        shared.guiFeedIndex = shared.guiFeedIndex or 1
        table.insert(
            u59,
            (KillRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
                -- Line: 261
                -- upvalues: LocalPlayer (upval), KillFeed2 (val), u47 (upval), u55 (upval), TweenService (upval)
                -- upvalues: Debris (upval)
                if a1 and a2 and a5 then
                    local v1

                    if a5[2] == "Main" then
                        v1 = a4
                    elseif a5[2] ~= "Missile" then
                        v1 = a5[2] .. " " .. a5[3] .. "mm"
                    else
                        v1 = a5[3] .. "mm"
                        a5[1] = "Missile"
                    end

                    local function colorFor(a1) -- Line: 274; upvalues: LocalPlayer (upval)
                        if a1.Name == LocalPlayer.Name then
                            return " <font color=\"rgb(220, 140, 0)\">"
                        end

                        if a1.Team == LocalPlayer.Team then
                            return " <font color=\"rgb(0, 128, 240)\">"
                        end

                        return " <font color=\"rgb(240, 70, 70)\">"
                    end

                    local v2 = if a3 ~= "crew" then if a3 ~= "ammo" then " " else " 💥 " else " 👤 "
                    local _shared = shared
                    _shared.guiFeedIndex = _shared.guiFeedIndex + 1
                    local u29 = KillFeed2:Clone()
                    u29.ZIndex = shared.guiFeedIndex
                    u29.TextSize = u47.AbsoluteSize.Y / 70
                    local v3 = if a1.Name ~= LocalPlayer.Name then
                        if a1.Team ~= LocalPlayer.Team then
                            " <font color=\"rgb(240, 70, 70)\">"
                        else
                            " <font color=\"rgb(0, 128, 240)\">"
                    else
                        " <font color=\"rgb(220, 140, 0)\">"
                    local DisplayName = a1.DisplayName
                    u29.Text = v3
                        .. DisplayName
                            .. "</font>"
                                .. " <font color=\"rgb(200, 200, 200)\">"
                                    .. v2
                                        .. "</font>"
                                            .. (if a2.Name ~= LocalPlayer.Name then
                                                if a2.Team ~= LocalPlayer.Team then
                                                    " <font color=\"rgb(240, 70, 70)\">"
                                                else
                                                    " <font color=\"rgb(0, 128, 240)\">"
                                            else
                                                " <font color=\"rgb(220, 140, 0)\">")
                                                .. a2.DisplayName
                                                    .. " </font><br />"
                                                        .. " <font color=\"rgb(200, 200, 200)\">"
                                                            .. v1
                                                                .. "</font>"
                                                                    .. "<font color=\"rgb(150, 255, 150)\"> "
                                                                        .. a5[1] .. "</font> "

                    task.spawn(function() -- Line: 296; upvalues: u55 (upval), TweenService (upval)
                        local v1, v2, v3
                        local Children = u55:GetChildren()

                        for i, v in ipairs(Children) do
                            v2 = #Children - i

                            if not (v2 >= 4) then
                                v2 = TweenService
                                v3 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                                v1 = {
                                    Position = UDim2.new(0.5, 0, 0.5 + (#Children + 1 - i) * 1.2, 0),
                                }

                                v2:Create(v, v3, v1):Play()
                            else
                                v2 = TweenService
                                v3 = TweenInfo.new(0.1)

                                v2:Create(
                                    v,
                                    v3,
                                    {BackgroundTransparency = 1}
                                ):Play()

                                v2 = TweenService
                                v3 = TweenInfo.new(0.1)

                                v2:Create(
                                    v,
                                    v3,
                                    {TextTransparency = 1}
                                ):Play()

                                task.delay(
                                    0.1,
                                    function() -- Line: 302; upvalues: v (val)
                                        v:Destroy()
                                    end
                                )
                            end
                        end
                    end)

                    TweenService:Create(
                        u29,
                        TweenInfo.new(0.1),
                        {BackgroundTransparency = 0.5}
                    ):Play()

                    TweenService:Create(
                        u29,
                        TweenInfo.new(0.1),
                        {TextTransparency = 0}
                    ):Play()

                    u29.Parent = u55
                    task.delay(
                        9.9,
                        function() -- Line: 315; upvalues: u29 (val), TweenService (upval)
                            if not u29.Parent then
                                return
                            end

                            TweenService:Create(
                                u29,
                                TweenInfo.new(0.1),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u29,
                                TweenInfo.new(0.1),
                                {TextTransparency = 1}
                            ):Play()
                        end
                    )

                    Debris:AddItem(u29, 10)
                end
            end))
        )

        return
    end

    warn("[tournament] killfeed unavailable (ReplicatedStorage.KillFeed2 missing)")
end

local function stopCaps() -- Line: 325; upvalues: u64 (ref), u63 (ref)
    if u64 then
        pcall(task.cancel, u64)

        u64 = nil
    end

    if u63 then
        u63:Destroy()

        u63 = nil
    end
end

local function startCaps()
    -- Line: 336
    -- upvalues: u64 (ref), u63 (ref), u57 (ref), LocalPlayer (val), u58 (ref), u48 (ref)
    if u64 then
        pcall(task.cancel, u64)

        u64 = nil
    end

    if u63 then
        u63:Destroy()

        u63 = nil
    end

    u64 = task.spawn(function()
        -- Line: 339
        -- upvalues: u57 (upval), LocalPlayer (upval), u58 (upval), u63 (upval), u48 (upval)
        local Caps, GameGui

        while task.wait(0.5) do
            if not u57 or not (LocalPlayer:GetAttribute("ref") == true) then
                if u63 then
                    u63:Destroy()

                    u63 = nil
                end
            elseif u58 then
                GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
                Caps = GameGui and GameGui:FindFirstChild("Caps")

                if Caps then
                    if u63 then
                        u63:Destroy()
                    end

                    u63 = Caps:Clone()
                    u63.Position = UDim2.new(0.5, 0, 0.055, 0)
                    u63.Visible = true
                    u63.Parent = u48
                end
            elseif u63 then
                u63:Destroy()

                u63 = nil
            end
        end
    end)
end

function u0.IsRef() -- Line: 360; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("ref") == true
end

function u0.IsEnabled() -- Line: 364; upvalues: u57 (ref)
    return u57
end

function u0.Init(a1)
    -- Line: 368
    -- upvalues: u58 (ref), u47 (ref), u48 (ref), u49 (ref), u50 (ref), u51 (ref), u52 (ref), u54 (ref), u55 (ref)
    -- upvalues: u53 (ref), u56 (ref), u60 (val), Players (val), u80 (ref), LocalPlayer (val)
    if u58 then
        return true
    end

    u47 = a1 and a1.gui

    if not u47 then
        return false
    end

    u48 = u47:FindFirstChild("Tournament")

    if not u48 then
        warn("[tournament] no Tournament frame under " .. (u47:GetFullName()) .. " -- board disabled")
        return false
    end

    u49 = u48:FindFirstChild("Team 1")
    u50 = u48:FindFirstChild("Team 2")
    u51 = u49 and u49:FindFirstChild("Template")
    u52 = u50 and u50:FindFirstChild("Template")

    if u51 and u52 then
        local Top = u48:FindFirstChild("Top")
        u54 = Top and Top:FindFirstChild("Mode")
        u55 = u48:FindFirstChild("Killfeed")
        local Camera = u48:FindFirstChild("Camera")
        local Base = Camera and Camera:FindFirstChild("Base")
        u53 = Base and Base:FindFirstChild("Spectating")
        u56 = a1.focus
        u58 = true
        u48.Visible = false

        table.insert(
            u60,
            (Players.PlayerAdded:Connect(function(a1) -- Line: 403; upvalues: u80 (upval)
                task.spawn(function() -- Line: 404; upvalues: a1 (val), u80 (upval)
                    local v1 = 0

                    while not a1.Team do
                        if not a1.Parent or not (v1 < 15) then
                            break
                        end

                        task.wait(0.25)

                        v1 = v1 + 0.25
                    end

                    if a1.Parent then
                        u80()
                    end
                end)
            end))
        )

        table.insert(u60, (Players.PlayerRemoving:Connect(u80)))
        table.insert(u60, ((LocalPlayer:GetPropertyChangedSignal("Team")):Connect(u80)))

        for i, v in ipairs(Players:GetPlayers()) do
            table.insert(u60, ((v:GetAttributeChangedSignal("ref")):Connect(u80)))
            table.insert(u60, ((v:GetPropertyChangedSignal("Team")):Connect(u80)))
        end

        table.insert(
            u60,
            (Players.PlayerAdded:Connect(function(a1) -- Line: 423; upvalues: u60 (upval), u80 (upval)
                table.insert(u60, ((a1:GetAttributeChangedSignal("ref")):Connect(u80)))
                table.insert(u60, ((a1:GetPropertyChangedSignal("Team")):Connect(u80)))
            end))
        )

        return true
    end

    warn("[tournament] roster templates missing -- board disabled")

    return false
end

function u0.SetEnabled(a1)
    -- Line: 431
    -- upvalues: u58 (ref), LocalPlayer (val), u57 (ref), u48 (ref), UserInputService (val), StarterGui (val), u54 (ref)
    -- upvalues: dropconns (val), u59 (val), clearRoster (val), Players (val), addRow (val), startKillfeed (val)
    -- upvalues: u64 (ref), u63 (ref), u67 (ref), u66 (ref), u53 (ref)
    if not u58 then
        return
    end

    local v1 = a1 and LocalPlayer:GetAttribute("ref") == true or false

    if v1 == u57 then
        u48.Visible = v1
        return
    end

    u57 = v1
    u48.Visible = v1

    if v1 then
        UserInputService.MouseIconEnabled = true
        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, true)

        if u54 then
            u54.Text = tostring((workspace:GetAttribute("gamemode")) or "")
        end

        dropconns(u59)
        clearRoster()

        for i, v in ipairs(Players:GetPlayers()) do
            addRow(v)
        end

        startKillfeed()

        if u64 then
            pcall(task.cancel, u64)

            u64 = nil
        end

        if u63 then
            u63:Destroy()

            u63 = nil
        end

        u64 = task.spawn(function()
            -- Line: 339
            -- upvalues: u57 (upval), LocalPlayer (upval), u58 (upval), u63 (upval), u48 (upval)
            local Caps, GameGui

            while task.wait(0.5) do
                if not u57 or not (LocalPlayer:GetAttribute("ref") == true) then
                    if u63 then
                        u63:Destroy()

                        u63 = nil
                    end
                elseif u58 then
                    GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
                    Caps = GameGui and GameGui:FindFirstChild("Caps")

                    if Caps then
                        if u63 then
                            u63:Destroy()
                        end

                        u63 = Caps:Clone()
                        u63.Position = UDim2.new(0.5, 0, 0.055, 0)
                        u63.Visible = true
                        u63.Parent = u48
                    end
                elseif u63 then
                    u63:Destroy()

                    u63 = nil
                end
            end
        end)

        return
    end

    dropconns(u59)
    clearRoster()

    if u64 then
        pcall(task.cancel, u64)

        u64 = nil
    end

    if u63 then
        u63:Destroy()

        u63 = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local refhighlight = CurrentCamera:FindFirstChild("refhighlight")

        if refhighlight then
            refhighlight:Destroy()
        end
    end

    u67 = nil
    u66 = nil

    if u53 then
        u53.Text = ""
    end
end

function u0.Shutdown() -- Line: 467; upvalues: u58 (ref), u0 (val), dropconns (val), u59 (val), u60 (val), u62 (val)
    if not u58 then
        return
    end

    u0.SetEnabled(false)
    dropconns(u59)
    dropconns(u60)

    if u62.pick then
        pcall(task.cancel, u62.pick)

        u62.pick = nil
    end

    u58 = false
end

return u0