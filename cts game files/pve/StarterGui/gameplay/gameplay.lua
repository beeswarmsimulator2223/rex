-- Script path: game:GetService("StarterGui").gameplay.gameplay
-- Decompile time: 101.03 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local u30 = LocalPlayer:WaitForChild("PlayerGui")
local Parent = script.Parent
local top = Parent:WaitForChild("top")
local left = top:WaitForChild("left")
local right = top:WaitForChild("right")
local center = top:WaitForChild("center")
local info = left:WaitForChild("info")
local name = left:WaitForChild("song"):WaitForChild("name")
local v1 = left:WaitForChild("mute")
local txt = v1:WaitForChild("txt")
local timer = center:WaitForChild("timer")
local u78 = timer:WaitForChild("status")
local settings = right:WaitForChild("settings")
local ct = right:WaitForChild("ct")
local dq = right:WaitForChild("dq")
local lb = right:WaitForChild("lb")
local vk = right:WaitForChild("vk")
local hide = right:WaitForChild("hide")
local img = hide:WaitForChild("img")
local UIPadding = left:WaitForChild("UIPadding")
local ResponsiveScale = left:WaitForChild("ResponsiveScale")
local ResponsiveScale_2 = right:WaitForChild("ResponsiveScale")
local spawn = u30:WaitForChild("spawn")
local GameGui = u30:WaitForChild("GameGui")
local newsettings = GameGui:WaitForChild("newsettings")
local dailyquest = GameGui:WaitForChild("dailyquest")
local leaderboard = GameGui:WaitForChild("leaderboard")
local vkf = GameGui:WaitForChild("vkf")
local Music = GameGui:WaitForChild("Music")
local MapName = Music:WaitForChild("MapName")
local u159 = GameGui:WaitForChild("Timer"):WaitForChild("TextLabel")
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local PreMatchTimer = ReplicatedStorage:WaitForChild("PreMatchTimer")
local ChangeTeam = ReplicatedStorage:WaitForChild("ChangeTeam")
local MuteBtnRemote = ReplicatedStorage:WaitForChild("MuteBtnRemote")
local Loaded = ReplicatedStorage:WaitForChild("Loaded")
local u185 = Color3.fromRGB(200, 200, 200)
local u190 = Color3.fromRGB(255, 97, 100)
local u195 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local u199 = Vector2.new(1920, 1080)
local u200 = {"settings", "dq", "lb", "quickchat"}
local u205 = {"vk", "dq", "ct", "settings", "lb", "halloween"}
local u212 = nil
local u213 = false
local u214 = false
local u215 = nil
local u216 = false
local u217 = true
local u218 = {}
local u219 = {}
local u220 = nil
local u221 = {}

function getunibar() -- Line: 93; upvalues: u212 (ref), u30 (val)
    if u212 and u212.Parent then
        return u212
    end

    local Other = u30:FindFirstChild("Other")
    local UnibarLeftFrame = Other and Other:FindFirstChild("UnibarLeftFrame")
    u212 = UnibarLeftFrame and UnibarLeftFrame:FindFirstChild("LeftFrame")

    return u212
end

function comma(a1) -- Line: 104
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function short(a1) -- Line: 116
    local v1, v2
    local v3 = math.floor((tonumber(a1)) or 0)

    if (math.abs(v3)) < 10000 then
        return comma(v3)
    end

    for k, v in pairs({{1000000000000, "T"}, {1000000000, "B"}, {1000000, "M"}, {1000, "K"}}) do
        v1 = math.abs(v3)

        if v[1] * 0.9995 <= v1 then
            v1 = v3 / v[1]
            v2 = string.format(if not (100 <= (math.abs(v1))) then if not (10 <= (math.abs(v1))) then "%.2f" else "%.1f" else "%.0f", v1)

            if v2:find("%.") then
                v2 = (v2:gsub("0+$", "")):gsub("%.$", "")
            end

            return v2 .. v[2]
        end
    end

    return comma(v3)
end

function refreshtop() -- Line: 137; upvalues: timer (val)
    timer.Visible = false
end

function refreshsong() -- Line: 141; upvalues: MapName (val), name (val)
    local v1 = MapName.Text:match("^%s*(.-)%s*$")
    name.Text = not (v1 == "") and v1 or "..."
end

function refreshmute(a1) -- Line: 147; upvalues: txt (val), TweenService (val), u195 (val), u190 (val), u185 (val)
    txt.Text = "♫"
    txt.TextTransparency = 0

    TweenService:Create(
        txt,
        u195,
        {TextColor3 = a1 and u190 or u185}
    ):Play()
end

function topbarup() -- Line: 156; upvalues: Parent (val), spawn (val)
    return Parent.Enabled or spawn.Enabled
end

function refreshunibar() -- Line: 160; upvalues: u200 (val), u221 (val)
    local v1 = getunibar()

    if not v1 then
        return
    end

    for k, v in pairs(u200) do
        local u18 = v1:FindFirstChild(v)

        if u18 then
            u18.Visible = not topbarup()

            if not u221[u18] then
                u221[u18] = true
                ;(u18:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 174; upvalues: u18 (val)
                    if u18.Visible and topbarup() then
                        u18.Visible = false
                    end
                end)
            end
        end
    end
end

function applyhide() -- Line: 184; upvalues: right (val), u215 (ref), hide (val), u213 (ref), img (val), u217 (ref)
    for k, v in pairs({right, u215}) do
        for k2, i in pairs(v:GetChildren()) do
            if i ~= hide and i:IsA("GuiObject") and i:GetAttribute("respecthide") then
                i.Visible = not u213
            end
        end
    end

    img.Rotation = if not u213 then 180 else 0
    u217 = true

    refreshct()
end

function togglesettings() -- Line: 199; upvalues: newsettings (val)
    newsettings.Visible = not newsettings.Visible

    if shared.zoomed then
        shared.zoomed.Value = false

        if shared.storeZoom then
            shared.zoom = shared.storeZoom
        end

        if shared.baseFov then
            shared.fov = shared.baseFov
        end
    end

    _G.settingsshowing = newsettings.Visible
end

function applydata(a1) -- Line: 217; upvalues: info (val), LocalPlayer (val), right (val)
    if not a1 then
        return
    end

    shared.plrdata = a1
    local name = info:FindFirstChild("name")
    local icon = info:FindFirstChild("icon")
    local level = info:FindFirstChild("level")
    local levelbar = info:FindFirstChild("levelbar")

    if name then
        name.Text = LocalPlayer.DisplayName
    end

    if icon then
        icon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(LocalPlayer.UserId)
    end

    local v1 = a1.xp or 0
    local v2 = 1000
    local v3 = 1

    while v2 <= v1 do
        v1 = v1 - v2
        v2 = v2 + 500
        v3 = v3 + 1
    end

    if level then
        level.Text = ("Level %*"):format(v3)
    end

    if levelbar then
        local GuiObject = levelbar:FindFirstChildWhichIsA("GuiObject")

        if GuiObject then
            GuiObject.Size = UDim2.new(v1 / v2, 0, 1, 0)
        end
    end

    local inventory = a1.inventory and a1.inventory.currency

    if inventory then
        local v4 = right:FindFirstChild("yen")
        v1 = right:FindFirstChild("quid")
        v2 = v4 and v4:FindFirstChild("TextLabel")
        v4 = v1 and v1:FindFirstChild("TextLabel")

        if v2 then
            v2.Text = ("💴 %*"):format((short(inventory.maincurr)))
        end

        if v4 then
            v4.Text = ("💷 %*"):format((short(inventory.secondarycurr)))
        end
    end

    refreshtokens()
end

function refreshtokens() -- Line: 266; upvalues: right (val), LocalPlayer (val)
    local tokens = right:FindFirstChild("tokens")
    local TextLabel = tokens and tokens:FindFirstChild("TextLabel")
    local v1 = tonumber((LocalPlayer:GetAttribute("rt"))) or 0

    if TextLabel then
        TextLabel.Text = ("💶 %*"):format(if v1 ~= (1 / 0) then short(v1) else "∞")
    end
end

function refreshct() -- Line: 275; upvalues: ct (val), LocalPlayer (val), u213 (ref)
    local v1 = false

    if LocalPlayer:GetAttribute("zonky") == true then
        v1 = not u213
    end

    ct.Visible = v1
end

function scaleof(a1) -- Line: 279; upvalues: u215 (ref), right (val)
    local ResponsiveScale = a1
        and (not (a1 ~= u215) and right or a1):FindFirstChild("ResponsiveScale")
    return (math.max(ResponsiveScale and ResponsiveScale.Scale or 1, 0.001))
end

function gap(a1) -- Line: 285
    local UIListLayout = a1:FindFirstChildOfClass("UIListLayout")
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")
    local Offset = a1.Size.X.Offset

    if not UIListLayout then
        return 0
    end

    if UIPadding then
        Offset = Offset - (UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset)
    end

    return UIListLayout.Padding.Scale * Offset + UIListLayout.Padding.Offset
end

function measure(a1) -- Line: 299; upvalues: u219 (val), u218 (val)
    if a1.Visible and a1.Parent then
        if u219[a1] == nil or u219[a1] == a1.Parent then
            u218[a1] = a1.AbsoluteSize.X / scaleof(a1.Parent)
        end
    end

    u219[a1] = a1.Parent

    return u218[a1] or 0
end

function width(a1, a2) -- Line: 309
    local v1 = 0

    for k, v in pairs(a1) do
        v1 = v1 + measure(v)
    end

    return #a1 > 0 and v1 + (#a1 - 1) * gap(a2) or 0
end

function items(a1) -- Line: 319
    local v1 = {}

    if not a1 then
        return v1
    end

    for k, v in pairs(a1:GetChildren()) do
        if v:IsA("GuiObject") then
            if v.Visible or v:GetAttribute("trimmed") then
                table.insert(v1, v)
            end
        end
    end

    return v1
end

function rightneed(a1) -- Line: 333; upvalues: right (val), u215 (ref), u205 (val)
    local v1 = items(right)

    for k, v in pairs(items(u215)) do
        table.insert(v1, v)
    end

    for i = #v1, 1, -1 do
        if a1 and table.find(u205, v1[i].Name) then
            table.remove(v1, i)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 346
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    while v1[1] do
        if v1[1].Name ~= "spacer" then
            break
        end

        table.remove(v1, 1)
    end

    return width(v1, right)
end

function row() -- Line: 357; upvalues: u215 (ref), top (val)
    if u215 and u215.Parent then
        return u215
    end

    u215 = Instance.new("ScrollingFrame")
    u215.Name = "more"
    u215.AnchorPoint = Vector2.new(1, 0.5)
    u215.BackgroundTransparency = 1
    u215.BorderSizePixel = 0
    u215.ScrollingDirection = Enum.ScrollingDirection.X
    u215.ScrollBarThickness = 0
    u215.Visible = false
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = u215
    u215.Parent = top

    return u215
end

function trim() -- Line: 382; upvalues: right (val)
    local v1
    local v2 = {}

    for k, v in pairs(right:GetChildren()) do
        if v:IsA("GuiObject") then
            if v.Visible or v:GetAttribute("trimmed") then
                table.insert(v2, v)
            end
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 391
            return a1.LayoutOrder < a2.LayoutOrder
        end
    )

    local v3 = true

    for k2, i in pairs(v2) do
        v1 = v3 and i.Name == "spacer"

        if i:GetAttribute("trimmed") == true ~= v1 then
            i:SetAttribute("trimmed", v1 or nil)

            i.Visible = not v1
        end

        if i.Name ~= "spacer" then
            v3 = false
        end
    end
end

function overflow(a1) -- Line: 411; upvalues: u205 (val), right (val)
    local v1
    local v2 = row()
    local v3 = false
    local v4 = a1

    for k, v in pairs(u205) do
        v1 = (v4 and right or v2):FindFirstChild(v)

        if v1 then
            v1.Parent = v4 and v2 or right
        end
    end

    trim()

    for k2, i in pairs(v2:GetChildren()) do
        if i:IsA("GuiObject") and i.Visible then
            v3 = true
        end
    end

    v2.Visible = v4 and v3
end

local Offset = UIPadding.PaddingLeft.Offset

for k, v in pairs({left, right}) do
    v.AnchorPoint = Vector2.new(v.AnchorPoint.X, 0.5)
end

function fit()
    -- Line: 440
    -- upvalues: Parent (val), GuiService (val), spawn (val), left (val), timer (val), top (val), Offset (val)
    -- upvalues: u199 (val), u216 (ref), right (val), ResponsiveScale (val), ResponsiveScale_2 (val), UIPadding (val)
    -- upvalues: u215 (ref), u220 (ref)
    local AbsoluteSize = Parent.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) and Parent.Enabled then
        local u115, u44
        local X_2 = Parent.AbsolutePosition.X
        local X = AbsoluteSize.X
        local TopbarInset = GuiService.TopbarInset
        local v1 = 14 < TopbarInset.Height
        local u24 = (spawn:GetAttribute("safel") or 0) + 10
        local u72 = X - (spawn:GetAttribute("safer") or 0) - 10

        if not v1 then
            u44 = nil
        else
            u44 = math.max(u24, TopbarInset.Min.X - X_2 + 10)

            if not u44 then
                u44 = nil
            end
        end

        local u50 = width(items(left), left)
        local u466 = 0

        if u50 + rightneed(false) <= 0 then
            return
        end

        if v1 then
            u72 = math.min(u72, TopbarInset.Max.X - X_2 - 10)
        end

        for k, v in pairs({timer, top:FindFirstChild("points")}) do
            if v and v.Visible then
                u466 = math.max(u466, v.AbsoluteSize.X * 0.5)
            end
        end

        local function room(a1, a2) -- Line: 467; upvalues: u44 (val), u24 (val), Offset (upval)
            if u44 then
                return math.max(a1 - u44, 1) / a2
            end

            return (math.max(a1 - u24, 1)) / (a2 + Offset)
        end

        if not v1 then
            u115 = math.clamp(math.min(X / u199.X, AbsoluteSize.Y / u199.Y), 0.15, 1.5)
        else
            u115 = (TopbarInset.Height - 14) / 51.099999999999994

            if not u115 then
                u115 = math.clamp(math.min(X / u199.X, AbsoluteSize.Y / u199.Y), 0.15, 1.5)
            end
        end

        local function fitfor(a1)
            -- Line: 475
            -- upvalues: u466 (ref), u115 (val), X (val), u50 (val), u44 (val), u24 (val), Offset (upval), u72 (ref)
            local v1, v2, v3
            local v4 = rightneed(a1)

            if not (u466 > 0) then
                v2 = u72
                v3 = u50 + v4 + 24
                v1 = math.min(u115, if not u44 then (math.max(v2 - u24, 1)) / (v3 + Offset) else math.max(v2 - u44, 1) / v3)
            else
                v2 = X * 0.5 - u466
                v3 = u50 + 24
                v1 = math.min(u115, if not u44 then (math.max(v2 - u24, 1)) / (v3 + Offset) else math.max(v2 - u44, 1) / v3, (math.max(u72 - X * 0.5 - u466, 1)) / (v4 + 24))
            end

            return (math.max(v1, 0.15))
        end

        local v2 = u115 * 0.8
        local v3 = fitfor(false)
        u216 = v3 < v2 * (if not u216 then 1 else 1.08)
        v2 = u216 and fitfor(true) or v3
        v3 = scaleof(right)

        if v3 < v2 and v2 < v3 * 1.02 then
            v2 = v3
        end

        overflow(u216)

        v3 = u72
        ResponsiveScale.Scale = v2
        ResponsiveScale_2.Scale = v2
        left.Position = UDim2.new(0, u44 and u44 - Offset * v2 or u24, 0.5, 0)
        local v4 = top
        local new_2 = UDim2.new
        local v5 = 0
        v4.Size = new_2(1, 0, v5, v1 and TopbarInset.Height + 10 or math.round(73 * v2))

        if UIPadding.PaddingLeft.Offset ~= Offset then
            UIPadding.PaddingLeft = UDim.new(0, Offset)
        end

        if u215 and u215.Visible then
            v1 = {}

            for k2, i in pairs(u215:GetChildren()) do
                if i:IsA("GuiObject") and i.Visible then
                    table.insert(v1, i)
                end
            end

            local v6 = gap(right) * v2
            local v7 = width(v1, right) * v2

            if not (u466 > 0) then
                v4 = u44 or u24 + Offset * v2
                v1 = v4 + u50 * v2
            else
                v1 = X * 0.5 + u466

                if not v1 then
                    v4 = u44 or u24 + Offset * v2
                    v1 = v4 + u50 * v2
                end
            end

            v5 = v1 + (24 + (rightneed(true))) * v2 + v6
            v4 = math.max(math.min(v7, u72 - v5), 0)
            v1 = ("%*|%*"):format(math.round(v7), (math.round(v4)))
            u215.Size = UDim2.fromOffset(math.floor(v4), (math.floor(73 * v2)))
            u215.CanvasSize = UDim2.fromOffset(math.ceil(v7), (math.floor(73 * v2)))
            u215.Position = UDim2.new(0, u72, 0.5, 0)
            u215.UIListLayout.Padding = UDim.new(0, v6)

            if v1 ~= u220 then
                u220 = v1
                u215.CanvasPosition = Vector2.new(math.max(v7 - v4, 0), 0)
            end

            v3 = u72 - v4 - v6
        end

        right.Position = UDim2.new(0, v3, 0.5, 0)
    end
end

function refresh() -- Line: 544; upvalues: Parent (val), spawn (val), Music (val)
    Parent.Enabled = not spawn.Enabled
    refreshunibar()

    if _G.refreshgameguivis then
        _G.refreshgameguivis()
    end

    if _G.refreshmusicvis then
        _G.refreshmusicvis()
    elseif Parent.Enabled then
        Music.Visible = false
    end

    if _G.refreshpointsbar then
        _G.refreshpointsbar()
    end

    if Parent.Enabled then
        refreshtop()
        refreshsong()
        refreshmute(shared.musicmuted == true)
        applyhide()
    end
end

hide.MouseButton1Click:Connect(function() -- Line: 571; upvalues: u213 (ref)
    u213 = not u213
    applyhide()
end)

settings.MouseButton1Click:Connect(togglesettings)

ct.MouseButton1Click:Connect(function() -- Line: 579; upvalues: ChangeTeam (val)
    ChangeTeam:FireServer()
end)

dq.MouseButton1Click:Connect(function() -- Line: 583; upvalues: leaderboard (val), dailyquest (val)
    if leaderboard.Visible then
        return
    end

    dailyquest.Visible = not dailyquest.Visible
end)

vk.MouseButton1Click:Connect(function() -- Line: 589; upvalues: vkf (val)
    vkf.Visible = not vkf.Visible
end)

lb.MouseButton1Click:Connect(function() -- Line: 593
    if _G.toggleleaderboard then
        _G.toggleleaderboard()
    end
end)

v1.MouseButton1Click:Connect(function() -- Line: 599
    if _G.togglemusicmute then
        _G.togglemusicmute()
    end

    refreshmute(shared.musicmuted == true)
end)

MuteBtnRemote.OnClientEvent:Connect(function() -- Line: 607
    refreshmute(true)
end)

;(MapName:GetPropertyChangedSignal("Text")):Connect(refreshsong)

;(u159:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 613; upvalues: u78 (val), u159 (val), u214 (ref)
    u78.Text = u159.Text
    u214 = true

    refreshtop()
end)

;(LocalPlayer:GetAttributeChangedSignal("rt")):Connect(refreshtokens)
;(LocalPlayer:GetAttributeChangedSignal("zonky")):Connect(refreshct)
;(Intermission:GetPropertyChangedSignal("Value")):Connect(refreshtop)
;(PreMatchTimer:GetPropertyChangedSignal("Value")):Connect(refreshtop)
Loaded.OnClientEvent:Connect(applydata)
;(spawn:GetPropertyChangedSignal("Enabled")):Connect(refresh)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 630; upvalues: Parent (val), spawn (val)
    if Parent.Enabled and spawn.Enabled then
        Parent.Enabled = false
    end
end)

;(Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 636; upvalues: u217 (ref)
    u217 = true
end)

;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function() -- Line: 640; upvalues: u217 (ref)
    u217 = true
end)

spawn.AttributeChanged:Connect(function() -- Line: 644; upvalues: u217 (ref)
    u217 = true
end)

local u430 = 0
RunService.Heartbeat:Connect(function(a1) -- Line: 651; upvalues: u430 (ref), u217 (ref)
    u430 = u430 + a1

    if u217 or u430 >= 0.2 then
        u217 = false
        u430 = 0

        fit()
    end
end)

u78.Text = u159.Text
applydata(shared.plrdata)
refreshct()
refreshsong()
refreshtop()
applyhide()
refresh()