-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.EventRoom
-- Decompile time: 90.14 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u15 = LocalPlayer:WaitForChild("PlayerGui")
local u20 = Color3.fromRGB(232, 163, 61)
local u25 = Color3.fromRGB(15, 15, 15)
local u30 = Color3.fromRGB(25, 25, 25)
local u35 = Color3.fromRGB(189, 203, 255)
local u40 = Color3.fromRGB(10, 10, 10)
local u44 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u48 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local u457 = {"slot1", "slot2", "slot3", "slot4", "slot5"}
local u422 = {"SkinOptions", "SkinLoadout", "loadout", "camo"}
local v1 = os.clock()

while workspace:GetAttribute("event") == nil do
    if workspace:GetAttribute("event_missing") ~= nil or not (os.clock() - v1 < 20) then
        break
    end

    task.wait(0.5)
end

local u80 = nil

local function card(a1, a2, a3)
    -- Line: 34
    -- upvalues: u80 (ref), u15 (val), u44 (val), u48 (val), u35 (val), u40 (val)
    -- types: a1: string, a2: string, a3: string?
    if u80 then
        u80:Destroy()
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "EventNotice"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 50
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = u15
    u80 = ScreenGui
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.4)
    Frame.Size = UDim2.fromOffset(460, 160)
    Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame

    local function fit() -- Line: 56; upvalues: UIScale (val)
        local CurrentCamera = workspace.CurrentCamera
        UIScale.Scale = math.clamp((CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080, 0.6, 1.6)
    end

    local CurrentCamera = workspace.CurrentCamera
    UIScale.Scale = math.clamp((CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080, 0.6, 1.6)

    if workspace.CurrentCamera then
        (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)
    end

    local Frame_2 = Instance.new("Frame")
    Frame_2.Size = UDim2.new(1, 0, 0, 48)
    Frame_2.BackgroundColor3 = Color3.fromRGB(23, 23, 23)
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.fromOffset(16, 0)
    TextLabel.Size = UDim2.new(1, -32, 1, 0)
    TextLabel.FontFace = u44
    TextLabel.TextSize = 18
    TextLabel.TextColor3 = Color3.fromRGB(214, 220, 245)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = a1
    TextLabel.Parent = Frame_2
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Position = UDim2.fromOffset(16, 58)
    TextLabel_2.Size = UDim2.new(1, -32, 0, 40)
    TextLabel_2.FontFace = u48
    TextLabel_2.TextSize = 16
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.Text = a2
    TextLabel_2.Parent = Frame

    if a3 then
        local TextButton = Instance.new("TextButton")
        TextButton.AnchorPoint = Vector2.new(1, 1)
        TextButton.Position = UDim2.new(1, -12, 1, -14)
        TextButton.Size = UDim2.fromOffset(168, 32)
        TextButton.BackgroundColor3 = u35
        TextButton.BorderSizePixel = 0
        TextButton.AutoButtonColor = true
        TextButton.FontFace = u44
        TextButton.TextSize = 14
        TextButton.TextColor3 = u40
        TextButton.Text = a3
        TextButton.Parent = Frame

        TextButton.Activated:Connect(function() -- Line: 107; upvalues: u80 (upval), ScreenGui (val)
            if u80 == ScreenGui then
                u80 = nil
            end

            ScreenGui:Destroy()
        end)
    end
end

local EventNotice = ReplicatedStorage:WaitForChild("EventNotice", 30)

if EventNotice then
    EventNotice.OnClientEvent:Connect(function(a1, a2) -- Line: 118; upvalues: card (val)
        if a1 == "refused" then
            card("EVENT", tostring(a2), nil)
            return
        end

        if a1 == "closing" then
            card("EVENT ENDED", "Room closes at round end", "OK")
        end
    end)
end

if workspace:GetAttribute("event_missing") ~= nil then
    card("EVENT NOT FOUND", "Room closed", nil)
    return
end

local Attribute = workspace:GetAttribute("event")

if Attribute == nil then
    return
end

local EventRoom = ReplicatedStorage:WaitForChild("EventRoom", 30)

if not EventRoom then
    return
end

local u498 = nil

local function fetch(a1, a2) -- Line: 144; upvalues: EventRoom (val), u498 (ref)
    local success, err = pcall(EventRoom.InvokeServer, EventRoom, a1 or "get", a2)

    if success and type(err) == "table" then
        u498 = err
    end

    return u498
end

local success, err = pcall(EventRoom.InvokeServer, EventRoom, "get", nil)

if success and type(err) == "table" then
    u498 = err
end

if not u498 then
    return
end

if u498.closing then
    card("EVENT ENDED", "Room closes at round end", "OK")
end

local spawn = u15:WaitForChild("spawn", 60)

if not spawn then
    return
end

local sel = spawn:WaitForChild("sel", 30)
local dock = spawn:WaitForChild("dock", 30)
local top = spawn:FindFirstChild("top") and spawn.top:FindFirstChild("left")

if top and not top:FindFirstChild("event") then
    local Frame = Instance.new("Frame")
    Frame.Name = "event"
    Frame.LayoutOrder = 20
    Frame.Size = UDim2.new(0.4, 0, 0.7, 0)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = top
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 8)
    UIPadding.PaddingRight = UDim.new(0, 8)
    UIPadding.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "name"
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel.Position = UDim2.fromScale(0, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 0.6)
    TextLabel.FontFace = u44
    TextLabel.TextScaled = true
    TextLabel.TextColor3 = u20
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = string.upper(u498.name or Attribute)
    TextLabel.Parent = Frame
end

if sel and dock then
    local paintPool
    local u245 = {}

    local function applySlots()
        -- Line: 209
        -- upvalues: u498 (ref), u457 (val), sel (val), u245 (val), u422 (val), dock (val)
        local v1
        local only = u498.only and not u498.lend
        local v2 = nil
        local v3 = nil

        for i, j in u457, v2, v3 do
            v1 = sel:FindFirstChild(j)

            if v1 then
                if u245[v1] == nil then
                    u245[v1] = v1.Visible
                end

                if only then
                    v1.Visible = false
                elseif not u498.onLent then
                    v1.Visible = u245[v1]
                else
                    v1.Visible = u498.slots[j] == true
                end
            end
        end

        if only then
            for k, n in u422 do
                v1 = dock:FindFirstChild(n)

                if v1 then
                    v1.Visible = false
                end
            end
        end
    end

    local u262 = nil

    local function paintRow() -- Line: 238; upvalues: u262 (ref), u498 (ref), u25 (val), u30 (val), u20 (val)
        if not u262 then
            return
        end

        local v1 = u262:FindFirstChild("own")
        local lent = u262:FindFirstChild("lent")

        if v1 then
            v1.BackgroundColor3 = u498.onLent and u25 or u30
            local v2 = u498.onLent and Color3.fromRGB(138, 138, 138) or Color3.new(1, 1, 1)
            v1.TextColor3 = v2
        end

        if lent then
            lent.BackgroundColor3 = u498.onLent and u30 or u25
            lent.TextColor3 = u498.onLent and u20 or Color3.fromRGB(138, 138, 138)
        end
    end

    local function makeRow()
        -- Line: 253
        -- upvalues: u25 (val), u44 (val), u498 (ref), EventRoom (val), paintRow (val), applySlots (val), dock (val)
        local v1
        local Frame = Instance.new("Frame")
        Frame.Name = "EventLineup"
        Frame.LayoutOrder = -1
        Frame.Size = UDim2.new(0.5, 0, 0, 34)
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.Padding = UDim.new(0, 5)
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = Frame

        local function button(a1, a2, a3) -- Line: 267; upvalues: u25 (upval), u44 (upval), Frame (val)
            local TextButton = Instance.new("TextButton")
            TextButton.Name = a1
            TextButton.LayoutOrder = a3
            TextButton.Size = UDim2.new(0.5, -3, 1, 0)
            TextButton.BackgroundColor3 = u25
            TextButton.BackgroundTransparency = 0.1
            TextButton.BorderSizePixel = 0
            TextButton.AutoButtonColor = false
            TextButton.FontFace = u44
            TextButton.TextSize = 14
            TextButton.TextColor3 = Color3.new(1, 1, 1)
            TextButton.Text = a2

            TextButton:AddTag("clicksound")

            TextButton.Parent = Frame

            return TextButton
        end

        if not u498.only then
            v1 = button("own", "YOUR SLOTS", 1)
            local v2 = button("lent", "EVENT VEHICLES", 2)
            local u45 = false

            local function pick(a1)
                -- Line: 293
                -- upvalues: u45 (ref), u498 (upval), EventRoom (upval), paintRow (upval), applySlots (upval)
                if not u45 and u498.onLent ~= a1 then
                    u45 = true
                    local v1 = EventRoom
                    local success, err = pcall(EventRoom.InvokeServer, v1, "lent", a1)

                    if success and type(err) == "table" then
                        u498 = err
                    end

                    u45 = false
                    paintRow()
                    applySlots()
                end
            end

            v1.Activated:Connect(function()
                -- Line: 303
                -- upvalues: u45 (ref), u498 (upval), EventRoom (upval), paintRow (upval), applySlots (upval)
                if not u45 then
                    if u498.onLent == false then
                        return
                    end

                    u45 = true
                    local v1 = EventRoom
                    local success, err = pcall(EventRoom.InvokeServer, v1, "lent", false)

                    if success and type(err) == "table" then
                        u498 = err
                    end

                    u45 = false
                    paintRow()
                    applySlots()
                end
            end)

            v2.Activated:Connect(function()
                -- Line: 306
                -- upvalues: u45 (ref), u498 (upval), EventRoom (upval), paintRow (upval), applySlots (upval)
                if not u45 then
                    if u498.onLent == true then
                        return
                    end

                    u45 = true
                    local v1 = EventRoom
                    local success, err = pcall(EventRoom.InvokeServer, v1, "lent", true)

                    if success and type(err) == "table" then
                        u498 = err
                    end

                    u45 = false
                    paintRow()
                    applySlots()
                end
            end)
        else
            v1 = button("lent", "EVENT VEHICLES", 1)
            v1.Size = UDim2.fromScale(1, 1)
            v1.Active = false
        end

        Frame.Parent = dock

        return Frame
    end

    local u289 = Color3.fromRGB(200, 200, 200)
    local u294 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Italic)

    local function theme() -- Line: 321; upvalues: ReplicatedStorage (val), u35 (val)
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        return THEME and THEME:IsA("Color3Value") and THEME.Value or u35
    end

    local function text(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 326
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = a2
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = a6
        TextLabel.Size = a7
        TextLabel.FontFace = a4
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = a5
        TextLabel.TextXAlignment = a8 or Enum.TextXAlignment.Left
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.Text = a3
        TextLabel.Parent = a1

        return TextLabel
    end

    local function parts(a1) -- Line: 343
        if not a1.air and not a1.broken then
            return (("%*  %*"):format(if not a1.td then tostring(a1.turret) else "TD", (tostring(a1.gun))))
        end

        return ""
    end

    local u307 = nil
    local u308 = nil
    local u309 = nil
    local u310 = false

    local function rowSize() -- Line: 354
        return UDim2.fromScale(0.5, 0.1)
    end

    function paintPool()
        -- Line: 358
        -- upvalues: u498 (ref), u307 (ref), u30 (val), dock (val), u44 (val), ReplicatedStorage (val), u35 (val)
        -- upvalues: LocalPlayer (val), u309 (ref), u308 (ref), u25 (val), u289 (val), u294 (val), u310 (ref)
        -- upvalues: EventRoom (val), paintPool (val), applySlots (val)
        local Right, TextLabel_2, TextLabel_3, UIPadding_2, v1, v2, v3, v4, v5, v6, v7, v8

        if not u498.teams then
            return
        end

        local pool = u498.pool
        local v9 = UDim2.fromScale(0.5, 0.1)

        if not u307 then
            local v10
            u307 = Instance.new("Frame")
            u307.Name = "EventTeam"
            u307.LayoutOrder = -1
            u307.BackgroundColor3 = u30
            u307.BackgroundTransparency = 0.05
            u307.BorderSizePixel = 0
            u307.Parent = dock
            local UIPadding = Instance.new("UIPadding")
            UIPadding.PaddingLeft = UDim.new(0, 10)
            UIPadding.Parent = u307
            local v11 = u307
            v6 = ReplicatedStorage:FindFirstChild("THEME")
            local Value = v6 and v6:IsA("Color3Value") and v6.Value or u35
            local v12 = UDim2.fromScale(0, 0.2)
            v8, v10 = UDim2.fromScale(1, 0.6)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "Team"
            TextLabel.BackgroundTransparency = 1
            TextLabel.Position = v12
            TextLabel.Size = v8
            TextLabel.FontFace = u44
            TextLabel.TextScaled = true
            TextLabel.TextColor3 = Value
            TextLabel.TextXAlignment = v10 or Enum.TextXAlignment.Left
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
            TextLabel.Text = ""
            TextLabel.Parent = v11
        end

        u307.Size = UDim2.new(v9.X, UDim.new(v9.Y.Scale * 0.7, v9.Y.Offset))
        local Team = u307.Team
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        Team.TextColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value or u35
        v6 = pool and string.upper(pool.name) or ""
        local Team_2 = LocalPlayer.Team
        local v13 = Team_2 and (if Team_2.Name ~= "Team 2" then 1 else 2)
        local Attribute = v13 and workspace:GetAttribute((("event_team%*size"):format(v13)))

        if pool and tonumber(Attribute) then
            v6 = ("%*  %* / %*"):format(v6, #Team_2:GetPlayers(), Attribute)
        end

        u307.Team.Text = v6
        u307.Visible = pool ~= nil
        local v14 = pool
            and ("%*|%*|%*"):format(pool.name, tostring(pool.picked), #pool.vehicles)
            or ""

        if pool then
            for i, j in pool.vehicles do
                v14 = v14
                    .. ("|%*|%*|%*"):format(j.hull, tostring(j.turret), (tostring(j.gun)))
            end
        end

        if v14 == u309 then
            return
        end

        u309 = v14

        if u308 then
            u308:Destroy()

            u308 = nil
        end

        if not pool then
            return
        end

        local u214 = {}
        v8 = nil

        for k, n in pool.vehicles, v8 do
            if k ~= pool.picked and not n.broken then
                table.insert(u214, k)
            end
        end

        if #u214 == 0 then
            return
        end

        local u231 = math.min(#u214, 5)
        local u509 = Instance.new("ScrollingFrame")
        u509.Name = "EventPool"
        u509.LayoutOrder = 2
        u509.Size = UDim2.new(v9.X, UDim.new(v9.Y.Scale * u231, v9.Y.Offset * u231))
        u509.BackgroundTransparency = 1
        u509.BorderSizePixel = 0
        u509.ScrollBarThickness = if not (#u214 > 5) then 0 else 4
        v6 = ReplicatedStorage:FindFirstChild("THEME")
        u509.ScrollBarImageColor3 = v6 and v6:IsA("Color3Value") and v6.Value or u35
        u509.ScrollingDirection = Enum.ScrollingDirection.Y
        u509.Parent = dock
        u308 = u509
        local u503 = {}

        local function fitRows() -- Line: 436; upvalues: u509 (val), u231 (val), u214 (val), u503 (val)
            local new, v1, v2
            local v3 = u509.AbsoluteSize.Y / u231
            u509.CanvasSize = UDim2.fromOffset(0, v3 * #u214)
            local v4 = nil
            local v5 = nil

            for i, j in u503, v4, v5 do
                new = UDim2.new
                v2 = if not (#u214 > 5) then 0 else -8
                v1 = v3 - 4
                j.Size = new(1, v2, 0, (math.max(v1, 1)))
            end
        end

        ;(u509:GetPropertyChangedSignal("AbsoluteSize")):Connect(fitRows)

        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 4)
        UIListLayout.Parent = u509
        local v15 = nil
        local v16 = nil

        for m, i5 in u214, v15, v16 do
            v8 = pool.vehicles[i5]
            local TextButton = Instance.new("TextButton")
            TextButton.Name = ("vehicle%*"):format(i5)
            TextButton.LayoutOrder = m
            TextButton.BackgroundColor3 = u25
            TextButton.BackgroundTransparency = 0.1
            TextButton.BorderSizePixel = 0
            TextButton.AutoButtonColor = false
            TextButton.Text = ""

            TextButton:AddTag("clicksound")

            TextButton.Parent = u509
            table.insert(u503, TextButton)

            UIPadding_2 = Instance.new("UIPadding")
            UIPadding_2.PaddingLeft = UDim.new(0, 10)
            UIPadding_2.PaddingRight = UDim.new(0, 10)
            UIPadding_2.PaddingTop = UDim.new(0.1, 0)
            UIPadding_2.PaddingBottom = UDim.new(0.1, 0)
            UIPadding_2.Parent = TextButton
            v2 = string.upper(v8.hull)
            v3 = Color3.new(1, 1, 1)
            v4 = UDim2.fromScale(0, 0)
            v5, v7 = UDim2.fromScale(0.75, 0.52)
            v1 = Instance.new("TextLabel")
            v1.Name = "hull"
            v1.BackgroundTransparency = 1
            v1.Position = v4
            v1.Size = v5
            v1.FontFace = u44
            v1.TextScaled = true
            v1.TextColor3 = v3
            v1.TextXAlignment = v7 or Enum.TextXAlignment.Left
            v1.TextTruncate = Enum.TextTruncate.AtEnd
            v1.Text = v2
            v1.Parent = TextButton
            v2 = ("Tier %*"):format((tostring(v8.tier)))
            v4 = UDim2.fromScale(0.75, 0.04)
            v5 = UDim2.fromScale(0.25, 0.44)
            Right = Enum.TextXAlignment.Right
            TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Name = "tier"
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.Position = v4
            TextLabel_2.Size = v5
            TextLabel_2.FontFace = u44
            TextLabel_2.TextScaled = true
            TextLabel_2.TextColor3 = u289
            TextLabel_2.TextXAlignment = Right or Enum.TextXAlignment.Left
            TextLabel_2.TextTruncate = Enum.TextTruncate.AtEnd
            TextLabel_2.Text = v2
            TextLabel_2.Parent = TextButton

            if v8.air then
                v2 = ""
            elseif not v8.broken then
                v2 = ("%*  %*"):format(if not v8.td then tostring(v8.turret) else "TD", (tostring(v8.gun)))
            else
                v2 = ""
            end

            v4 = UDim2.fromScale(0, 0.58)
            v5, v7 = UDim2.fromScale(1, 0.42)
            TextLabel_3 = Instance.new("TextLabel")
            TextLabel_3.Name = "parts"
            TextLabel_3.BackgroundTransparency = 1
            TextLabel_3.Position = v4
            TextLabel_3.Size = v5
            TextLabel_3.FontFace = u294
            TextLabel_3.TextScaled = true
            TextLabel_3.TextColor3 = u289
            TextLabel_3.TextXAlignment = v7 or Enum.TextXAlignment.Left
            TextLabel_3.TextTruncate = Enum.TextTruncate.AtEnd
            TextLabel_3.Text = v2
            TextLabel_3.Parent = TextButton

            TextButton.MouseEnter:Connect(function()
                -- Line: 475
                -- upvalues: TextButton (val), u25 (upval), ReplicatedStorage (upval), u35 (upval)
                local v1 = u25
                local THEME = ReplicatedStorage:FindFirstChild("THEME")
                TextButton.BackgroundColor3 = v1:Lerp(THEME and THEME:IsA("Color3Value") and THEME.Value or u35, 0.18)
            end)

            TextButton.MouseLeave:Connect(function() -- Line: 478; upvalues: TextButton (val), u25 (upval)
                TextButton.BackgroundColor3 = u25
            end)

            TextButton.Activated:Connect(function()
                -- Line: 481
                -- upvalues: u310 (upval), i5 (val), EventRoom (upval), u498 (upval), paintPool (upval)
                -- upvalues: applySlots (upval)
                if u310 then
                    return
                end

                u310 = true
                local v1 = EventRoom
                local success, err = pcall(EventRoom.InvokeServer, v1, "pick", i5)

                if success and type(err) == "table" then
                    u498 = err
                end

                u310 = false
                paintPool()
                applySlots()
            end)
        end

        fitRows()
    end

    if u498.lend and not u498.teams then
        u262 = (makeRow())
        paintRow()
    end

    paintPool()
    applySlots()

    if u498.teams then
        local v2

        for i = 1, 2 do
            (workspace:GetAttributeChangedSignal((("event_team%*size"):format(i)))):Connect(paintPool)

            v2 = (game:GetService("Teams")):FindFirstChild((("Team %*"):format(i)))

            if v2 then
                v2.PlayerAdded:Connect(paintPool)
                v2.PlayerRemoved:Connect(paintPool)
            end
        end
    end

    local SlotVP = ReplicatedStorage:FindFirstChild("SlotVP")

    if SlotVP then
        SlotVP.OnClientEvent:Connect(function()
            -- Line: 519
            -- upvalues: EventRoom (val), u498 (ref), paintRow (val), paintPool (val), applySlots (val)
            task.defer(function()
                -- Line: 520
                -- upvalues: EventRoom (upval), u498 (upval), paintRow (upval), paintPool (upval), applySlots (upval)
                local v1 = EventRoom
                local success, err = pcall(EventRoom.InvokeServer, v1, "get", nil)

                if success and type(err) == "table" then
                    u498 = err
                end

                paintRow()
                paintPool()
                applySlots()
            end)
        end)
    end

    if u498.only and not u498.lend then
        for j, k in u422 do
            local u438 = dock:FindFirstChild(k)

            if u438 then
                (u438:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 532; upvalues: u438 (val)
                    if u438.Visible then
                        u438.Visible = false
                    end
                end)
            end
        end
    end

    for n, m in u457 do
        local u482 = sel:FindFirstChild(m)

        if u482 then
            (u482:GetPropertyChangedSignal("Visible")):Connect(function()
                -- Line: 543
                -- upvalues: u498 (ref), m (val), u482 (val)
                local v1 = nil

                if not u498.only then
                    if u498.onLent then
                        v1 = u498.slots[m] == true
                    end
                elseif not u498.lend then
                    v1 = false
                elseif u498.onLent then
                    v1 = u498.slots[m] == true
                end

                if v1 ~= nil and u482.Visible ~= v1 then
                    u482.Visible = v1
                end
            end)
        end
    end

    task.delay(
        3,
        function()
            -- Line: 558
            -- upvalues: u498 (ref), EventRoom (val), paintRow (val), paintPool (val), applySlots (val)
            local onLent = u498.onLent
            local success, err = pcall(EventRoom.InvokeServer, EventRoom, "get", nil)

            if success and type(err) == "table" then
                u498 = err
            end

            if u498.onLent ~= onLent or u498.teams then
                paintRow()
                paintPool()
                applySlots()
            end
        end
    )
end