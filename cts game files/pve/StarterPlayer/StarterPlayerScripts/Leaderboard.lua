-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Leaderboard
-- Decompile time: 89.40 ms

local Frame, UIListLayout
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Teams = game:GetService("Teams")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local GameGui = PlayerGui:WaitForChild("GameGui")
local leaderboard = GameGui:WaitForChild("leaderboard")
local LeaderboardButton = GameGui:WaitForChild("LeaderboardButton")
local dailyquest = GameGui:WaitForChild("dailyquest")
local main = leaderboard:WaitForChild("main")
local contents = main:WaitForChild("contents")
local guide = main:WaitForChild("guide")
local title = (main:WaitForChild("topbar")):WaitForChild("title")
local close = ((main:WaitForChild("topbar")):WaitForChild("right")):WaitForChild("close")
local ally = contents:WaitForChild("ally")
local enemy = contents:WaitForChild("enemy")
local u577 = {}
u577.ally = ally:WaitForChild("list")
u577.enemy = enemy:WaitForChild("list")
local u579 = {}
u579.ally = u577.ally:WaitForChild("template")
u579.enemy = u577.enemy:WaitForChild("template")
local u581 = {}
u581.ally = ally:WaitForChild("noplrs")
u581.enemy = enemy:WaitForChild("noplrs")
local u575 = {}
u575.ally = (guide:WaitForChild("left")):WaitForChild("points")
u575.enemy = (guide:WaitForChild("right")):WaitForChild("points")
local Folder = (((PlayerGui:WaitForChild("SpawnGui")):WaitForChild("Summary")):WaitForChild("AdditionalRewards")):WaitForChild("Folder")
local BackgroundColor3 = u579.ally.BackgroundColor3
local u587 = Color3.fromRGB(180, 90, 10)
local u589 = {
    {"spawn", "top"},
    {"gameplay", "top"},
    {"GameGui", "progress"},
    {"GameGui", "Caps"},
    {"GameGui", "Timer"},
    {"GameGui", "extra"},
    {"GameGui", "modifiers"},
    {"GameGui", "timers"},
    {"GameGui", "skip"},
    {"Other", "compass"},
}
local u591 = ("@%*"):format((string.rep("n", 20)))
local u593 = utf8.char(160)
local u595 = {"K", "D", "A", "C"}
local u597 = Vector2.new(567, 270) * 0.75
local u599 = {
    admin = "rbxasset://textures/ui/PlayerList/AdminIcon@3x.png",
    intern = "rbxasset://textures/ui/icon_intern-16.png",
    star = "rbxasset://textures/ui/PlayerList/StarIcon@3x.png",
    dev = "rbxasset://textures/ui/PlayerList/OwnerIcon@3x.png",
    friend = "rbxasset://textures/ui/PlayerList/FriendIcon@3x.png",
}
local u601 = {}
u601.verified = utf8.char(57344)
u601.plus = utf8.char(57347)
local u603 = {{"admin", 1200769, 1}, {"intern", 2868472, 100}, {"star", 4199740, 1}}
local UIScale = Instance.new("UIScale")
local u607 = {}
local u609 = 0
local u611 = false
local u613 = false
UIScale.Parent = main

for k, v in pairs(u579) do
    v.names.name.TextTruncate = Enum.TextTruncate.AtEnd
    v.names.displayname.TextTruncate = Enum.TextTruncate.AtEnd
    Frame = Instance.new("Frame")
    UIListLayout = Instance.new("UIListLayout")
    Frame.Name = "badges"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(0, 0, 0.5, 0)
    Frame.Visible = false
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = not (v.names.name.TextXAlignment
        ~= Enum.TextXAlignment.Right)
        and Enum.HorizontalAlignment.Left
        or Enum.HorizontalAlignment.Right
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 3)
    UIListLayout.Parent = Frame
    Frame.Parent = v.names
end

local u247 = false
local u248 = false
local u249 = false
local u250 = 0
local u251 = ""
local u252 = {ally = {}, enemy = {}}
local u255 = {}
local u256 = {}

Players.PlayerRemoving:Connect(function(a1) -- Line: 136; upvalues: u255 (val), u256 (val)
    u255[a1.UserId] = nil
    u256[a1.UserId] = nil
end)

function userscale() -- Line: 141
    local v1 = tonumber(shared.LeaderboardScale)
    return v1 and math.clamp(v1, 0.5, 2) or 1
end

function commas(a1) -- Line: 147
    local v1, v2
    local v3 = tostring((math.floor(a1)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function measure(a1, a2, a3) -- Line: 158; upvalues: u607 (val), TextService (val), u609 (ref)
    if a2 == "" then
        return 0
    end

    local v1 = ("%*|%*|%*|%*"):format(a3, a1.TextSize, a1.FontFace.Weight.Name, a2)

    if u607[v1] then
        return u607[v1]
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = a2
    GetTextBoundsParams.Font = a1.FontFace
    GetTextBoundsParams.Size = a1.TextSize
    GetTextBoundsParams.Width = 100000
    GetTextBoundsParams.RichText = a3 == true
    local success, err = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)
    local v2 = success and math.ceil(err.X)
        or math.ceil(#a2 * a1.TextSize * 0.62)

    if u609 >= 2000 then
        table.clear(u607)

        u609 = 0
    end

    u607[v1] = v2
    u609 = u609 + 1

    return v2
end

function escape(a1) -- Line: 187
    return (((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

function shown(a1) -- Line: 191
    local Parent

    while a1 do
        if a1:IsA("LayerCollector") then
            return a1.Enabled
        end

        if a1:IsA("GuiObject") and not a1.Visible then
            return false
        end

        Parent = a1.Parent
    end

    return false
end

function draws(a1) -- Line: 205
    if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
        if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
            return a1.BackgroundTransparency < 1
        end

        if a1.Image ~= "" and a1.ImageTransparency < 1 then
            return true
        end

        return a1.BackgroundTransparency < 1
    end

    if a1.Text ~= "" and a1.TextTransparency < 1 then
        return true
    end

    if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
        return a1.BackgroundTransparency < 1
    end

    if a1.Image ~= "" and a1.ImageTransparency < 1 then
        return true
    end

    return a1.BackgroundTransparency < 1
end

function ceiling(a1, a2) -- Line: 215; upvalues: GameGui (val), u589 (val), PlayerGui (val)
    local v1
    local u78 = 0
    local Y = GameGui.AbsolutePosition.Y

    local function take(a1_2) -- Line: 219; upvalues: a2 (val), a1 (val), u78 (ref), Y (val)
        if not a1_2:IsA("GuiObject") then
            return
        end

        local AbsolutePosition = a1_2.AbsolutePosition
        local AbsoluteSize = a1_2.AbsoluteSize

        if 0 < AbsoluteSize.X
            and 0 < AbsoluteSize.Y
            and AbsolutePosition.X < a2
            and a1 < AbsolutePosition.X + AbsoluteSize.X
            and draws(a1_2)
            and shown(a1_2) then
            u78 = math.max(u78, AbsolutePosition.Y + AbsoluteSize.Y - Y)
        end
    end

    for k, v in pairs(u589) do
        v1 = PlayerGui

        for i, i2 in ipairs(v) do
            v1 = v1 and v1:FindFirstChild(i2)
        end

        if v1 and v1:IsA("GuiObject") and shown(v1) then
            take(v1)

            for k2, j in pairs(v1:GetDescendants()) do
                take(j)
            end
        end
    end

    return u78
end

function dqdock(a1) -- Line: 248; upvalues: dailyquest (val)
    if dailyquest:GetAttribute("dock") ~= a1 then
        dailyquest:SetAttribute("dock", a1)
    end
end

function perch(a1, a2, a3, a4)
    -- Line: 255
    -- upvalues: GameGui (val), leaderboard (val), u249 (ref), u597 (val), dailyquest (val)
    local AbsoluteSize = GameGui.AbsoluteSize
    local v1 = leaderboard.AbsolutePosition.X + leaderboard.AbsoluteSize.X / 2
    local v2 = math.max(AbsoluteSize.Y * 0.12, (ceiling(v1 - a1 / 2, v1 + a1 / 2)) + 8 * a4)
    local v3 = AbsoluteSize.Y * 1.8 / 2
    local v4 = 8 * a4
    local v5 = u249
        and math.min(a4, (v3 - v2 - v4 - a3 * a4) / u597.Y, (AbsoluteSize.X - 16) / u597.X)
        or 0
    local v6 = false

    if a4 * 0.8 <= v5 then
        v6 = Vector2.new(math.floor(u597.X * v5), (math.floor(u597.Y * v5)))
    end

    if v6 then
        v3 = v3 - (v4 + v6.Y)
        a2 = math.min(a2, (math.floor((v3 - v2) / a4)))
    end

    v5 = math.min(v2, v3 - a2 * a4) + GameGui.AbsolutePosition.Y
        - leaderboard.AbsolutePosition.Y

    if not v6 then
        if u249 then
            u249 = false
            dailyquest.Visible = false
        end

        dqdock(nil)
    else
        v3 = math.round(v1 - leaderboard.AbsolutePosition.X - v6.X / 2)
        v2 = math.round(v5 + a2 * a4 + v4)

        dqdock(Rect.new(v3, v2, v3 + v6.X, v2 + v6.Y))

        dailyquest.Visible = true
    end

    return (UDim2.new(0.5, 0, 0, (math.round(v5 + a2 * a4 / 2)))), a2
end

function nametext(a1, a2, a3, a4) -- Line: 292; upvalues: u593 (val)
    local Attribute = if not a3 then a2 and a2:GetAttribute("tag") else "BOT"
    local v1 = ""

    if Attribute then
        local v2 = escape(Attribute)
        v1 = ("<b><font color=\"rgb(%*)\">[%*]</font></b>%*"):format(if a3 then "255, 75, 75" else if not a2 then "175, 175, 175" else if not a2:GetAttribute("zonky") then "175, 175, 175" else if a2:GetAttribute("plaintag") then "175, 175, 175" else "255, 75, 75", v2, u593)
    end

    local _escape = escape

    return v1 .. _escape(a3 and a3.name or a4 or a1):gsub(" ", u593)
end

function lookup(a1) -- Line: 305; upvalues: u255 (val), u603 (val), LocalPlayer (val), u256 (val), Players (val)
    local UserId = a1.UserId

    if u255[UserId] ~= nil then
        return
    end

    u255[UserId] = false
    task.spawn(function()
        -- Line: 312
        -- upvalues: u603 (upval), a1 (val), UserId (val), LocalPlayer (upval), u255 (upval), u256 (upval)
        -- upvalues: Players (upval)
        local err, success
        local v1 = false

        for k, v in pairs(u603) do
            success, err = pcall(a1.GetRankInGroup, a1, v[2])

            if success and tonumber(err) and v[3] <= err then
                v1 = v[1]
                break
            end
        end

        if not v1 then
            if game.CreatorType == Enum.CreatorType.Group then
                local success_2, err_2 = pcall(a1.GetRankInGroup, a1, game.CreatorId)

                if success_2 and err_2 == 255 then
                    v1 = "dev"
                end
            elseif UserId == game.CreatorId then
                v1 = "dev"
            end
        end

        local v2 = false

        if a1 ~= LocalPlayer then
            local v3 = LocalPlayer
            local success_3, err_3 = pcall(LocalPlayer.IsFriendsWith, v3, UserId)
            v2 = success_3 and err_3 == true
        end

        u255[UserId] = v1
        u256[UserId] = v2

        if a1.Parent == Players then
            repaint(a1)
        end
    end)
end

function badgesof(a1) -- Line: 353; upvalues: u255 (val), u256 (val)
    local v1 = {}

    if not a1 then
        return v1
    end

    lookup(a1)

    if a1.HasVerifiedBadge then
        table.insert(v1, "verified")
    end

    local v2 = u255[a1.UserId]
    local Attribute = if v2 == "dev" then
        not a1:GetAttribute("plaintag")
    else
        a1:GetAttribute("zonky") and not a1:GetAttribute("plaintag")
    local success, err = pcall(function() -- Line: 366; upvalues: a1 (val)
        return a1.HasRobloxSubscription == true
    end)
    local v3 = v2 and not (v2 == "dev") and v2
        or (if not Attribute then if not u256[a1.UserId] then nil else "friend" else "dev")

    if v3 then
        table.insert(v1, v3)
    end

    if success and err then
        table.insert(v1, "plus")
    end

    return v1
end

function placebadges(a1) -- Line: 385
    local names = a1:FindFirstChild("names")
    local badges = names and names:FindFirstChild("badges")

    if not badges then
        return
    end

    local v1 = a1:GetAttribute("badgew") or 0
    local name = names.name
    local v2 = name.TextXAlignment == Enum.TextXAlignment.Right
    local v3 = a1.AbsoluteSize.Y / math.max(1, a1.Size.Y.Offset)
    local v4 = v3 > 0 and math.ceil(name.TextBounds.X / v3) or 0
    name.Size = UDim2.new(1, -v1, 0.5, 0)
    name.Position = UDim2.new(0, v2 and v1 or 0, name.Position.Y.Scale, name.Position.Y.Offset)
    local v5 = v2 and UDim2.new(1, -(v4 + v1), 0, 0) or UDim2.new(0, v4, 0, 0)
    badges.Position = v5
    badges.Visible = v1 > 0
end

function inkbadges(a1) -- Line: 403
    local names = a1:FindFirstChild("names")
    local badges = names and names:FindFirstChild("badges")

    if not badges then
        return
    end

    for k, v in pairs(badges:GetChildren()) do
        if v:IsA("ImageLabel") then
            v.ImageColor3 = names.name.TextColor3
        elseif v:IsA("TextLabel") then
            v.TextColor3 = names.name.TextColor3
        end
    end
end

function setbadges(a1, a2) -- Line: 418; upvalues: u601 (val), u599 (val)
    local v1
    local badges = a1.names.badges
    local v2 = a1.names.name.TextXAlignment == Enum.TextXAlignment.Right
    local v3 = table.concat(a2, ",")

    if badges:GetAttribute("sig") == v3 then
        return
    end

    badges:SetAttribute("sig", v3)

    for k, v in pairs(badges:GetChildren()) do
        if v:IsA("GuiObject") then
            v:Destroy()
        end
    end

    local v4, v5 = a2, a1

    for i, i2 in ipairs(a2) do
        v3 = u601[i2]
        v1 = Instance.new(if not v3 then "ImageLabel" else "TextLabel")
        v1.Name = i2
        v1.BackgroundTransparency = 1
        v1.Size = UDim2.fromOffset(14, 14)
        v1.LayoutOrder = v2 and -i or i

        if not v3 then
            v1.Image = u599[i2]
            v1.ScaleType = Enum.ScaleType.Fit
        else
            v1.FontFace = v5.names.name.FontFace
            v1.TextSize = 16
            v1.Text = v3
        end

        v1:SetAttribute("tone", "keep")

        v1.Parent = badges
    end

    v2 = #v4 * 17
    badges.Size = UDim2.new(0, v2, 0.5, 0)

    v5:SetAttribute("badgew", v2)
    inkbadges(v5)
    placebadges(v5)
end

function hookbadges(a1) -- Line: 465
    local name = a1.names.name
    ;(name:GetPropertyChangedSignal("TextBounds")):Connect(function() -- Line: 468; upvalues: a1 (val)
        placebadges(a1)
    end)

    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 472; upvalues: a1 (val)
        placebadges(a1)
    end)

    ;(name:GetPropertyChangedSignal("TextColor3")):Connect(function() -- Line: 476; upvalues: a1 (val)
        inkbadges(a1)
    end)
end

function repaint(a1) -- Line: 481; upvalues: u252 (val), u247 (ref)
    local v1
    local v2 = false

    for k, v in pairs(u252) do
        v1 = v[a1.Name]

        if v1 then
            v2 = true
            v1.names.name.Text = nametext(a1.Name, a1, nil, v1:GetAttribute("display"))

            setbadges(v1, badgesof(a1))
        end
    end

    if v2 and u247 then
        task.spawn(fit)
    end
end

function hiddenfrom(a1) -- Line: 502; upvalues: Players (val), LocalPlayer (val)
    local v1 = Players:FindFirstChild(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1:IsA("Player")

        if v2 then
            v2 = false

            if v1 ~= LocalPlayer then
                v2 = false

                if v1:GetAttribute("QHidden") == true then
                    v2 = not LocalPlayer:GetAttribute("zonky")
                end
            end
        end
    end

    return v2
end

function watchplayer(a1) -- Line: 508; upvalues: ReplicatedStorage (val)
    for k, v in pairs({"tag", "zonky", "plaintag"}) do
        (a1:GetAttributeChangedSignal(v)):Connect(function() -- Line: 510; upvalues: a1 (val)
            repaint(a1)
        end)
    end

    ;(a1:GetAttributeChangedSignal("QHidden")):Connect(function() -- Line: 515; upvalues: ReplicatedStorage (upval)
        ReplicatedStorage.Leaderboard:FireServer()
    end)

    pcall(function() -- Line: 519; upvalues: a1 (val)
        (a1:GetPropertyChangedSignal("HasRobloxSubscription")):Connect(function() -- Line: 520; upvalues: a1 (upval)
            repaint(a1)
        end)
    end)
end

function setcols(a1, a2, a3) -- Line: 526; upvalues: u595 (val)
    for k, v in pairs(u595) do
        a1[v].Size = UDim2.new(0, a2, 1, 0)
    end

    a1.P.Size = UDim2.new(0, a3, 1, 0)
end

function arrange()
    -- Line: 534
    -- upvalues: u579 (val), u252 (val), u595 (val), title (val), u591 (val), u577 (val), main (val), contents (val)
    -- upvalues: ally (val), GameGui (val), u575 (val), UIScale (val), u247 (ref), guide (val), u581 (val)
    local v1
    local ally_2 = u579.ally
    local UIPadding = ally_2:FindFirstChildOfClass("UIPadding")
    local Offset = ally_2:FindFirstChildOfClass("UIListLayout").Padding.Offset
    local Offset_2 = ally_2.Size.Y.Offset
    local v2 = Offset_2 - UIPadding.PaddingTop.Offset - UIPadding.PaddingBottom.Offset
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = 1

    for k, v in pairs(u252) do
        v1 = 0

        for k2, i in pairs(v) do
            v1 = v1 + 1

            for k3, j in pairs(u595) do
                table.insert(v3, i[j].Text)
            end

            table.insert(v4, i.P.Text)

            table.insert(
                v5,
                {i.names.name.Text, i:GetAttribute("badgew") or 0}
            )

            table.insert(v6, i.names.displayname.Text)
        end

        v7 = math.max(v7, v1)
    end

    local Text = title.Text
    local v8 = measure(ally_2.K, "00")
    local v9 = measure(ally_2.P, "0")
    local v10 = measure(ally_2.names.displayname, u591)

    for k4, k5 in pairs(v3) do
        v8 = math.max(v8, (measure(ally_2.K, k5)))
    end

    for k6, n in pairs(v4) do
        v9 = math.max(v9, (measure(ally_2.P, n)))
    end

    for k7, m in pairs(v5) do
        v10 = math.max(v10, (measure(ally_2.names.name, m[1], true)) + m[2])
    end

    for k8, i5 in pairs(v6) do
        v10 = math.max(v10, (measure(ally_2.names.displayname, i5)))
    end

    local v11 = v8
    v1 = v9
    v8 = v8 + 10
    v9 = math.max(v9, (measure(ally_2.P, "00,000"))) + 10
    v10 = math.min(v10, 280)
    v6 = UIPadding.PaddingLeft.Offset + UIPadding.PaddingRight.Offset + v2
        + Offset * 6
        + u577.ally.ScrollBarThickness
    v5 = v6 + v9 + v8 * #u595
    v4 = 0

    for k9, i6 in pairs(main:GetChildren()) do
        if i6:IsA("GuiObject") and i6.Visible and i6 ~= contents then
            v4 = v4 + i6.Size.Y.Offset
        end
    end

    v3 = ally:FindFirstChildOfClass("UIPadding")
    local Offset_3 = u577.ally:FindFirstChildOfClass("UIListLayout").Padding.Offset
    local v12 = v3.PaddingTop.Offset + v3.PaddingBottom.Offset + v7 * Offset_2
        + (v7 - 1) * Offset_3
    local CurrentCamera = workspace.CurrentCamera
    local v13 = (math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080))
        * userscale()
    v7 = (GameGui.AbsoluteSize.X - 16) / v13
    local v14 = GameGui.AbsoluteSize.Y * 0.8 / v13
    local v15 = (measure(title, Text))
        + title:FindFirstChildOfClass("UIPadding").PaddingLeft.Offset
        + title.Parent.Size.Y.Offset
        + 8
    local v16 = math.max(measure(u575.ally, u575.ally.Text), (measure(u575.enemy, u575.enemy.Text)))
        + 2
        - v2
        - Offset
    v10 = math.max(v10, v15 / 2 - v5, v16)

    if v7 < (v5 + v10) * 2 then
        v8 = v11 + 4
        v9 = v1 + 4
        v5 = v6 + v9 + v8 * #u595
        v10 = math.max(64, v16, v15 / 2 - v5, (math.min(v10, v7 / 2 - v5)))
    end

    v15 = (v5 + v10) * 2

    if v7 < v15 then
        v13 = v13 * (v7 / v15)
        v14 = v14 * (v15 / v7)
    end

    v1 = math.floor((math.min(v4 + v12, v14)))
    v14 = math.min(v1, v4 + v3.PaddingTop.Offset + v3.PaddingBottom.Offset + 3 * Offset_2 + 2 * Offset_3)
    UIScale.Scale = v13

    if u247 then
        local v17, v18 = perch(math.floor(v15) * v13, v1, v14, v13)
        main.Position = v17
        v1 = v18
    end

    main.Size = UDim2.fromOffset(math.floor(v15), v1)

    for k10, i7 in pairs({u579.ally, u579.enemy, guide.left, guide.right}) do
        setcols(i7, v8, v9)
    end

    for k11, i8 in pairs(u252) do
        for k12, i9 in pairs(i8) do
            setcols(i9, v8, v9)
        end
    end

    for k13, i10 in pairs(u581) do
        i10.Size = UDim2.new(0.9, 0, 0, Offset_2)
    end
end

function fit() -- Line: 650; upvalues: u611 (ref), u613 (ref)
    local err, success

    if u611 then
        u613 = true
        return
    end

    u611 = true

    repeat
        u613 = false
        success, err = pcall(arrange)

        if not success then
            warn((("Leaderboard fit failed, %*"):format(err)))
        end
    until not u613

    u611 = false
end

local TouchEnabled = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
close.Visible = TouchEnabled

function setopen(a1) -- Line: 674; upvalues: u247 (ref), leaderboard (val), u248 (ref), dailyquest (val), u249 (ref)
    if a1 == u247 then
        return
    end

    u247 = a1
    leaderboard.Visible = a1

    if a1 then
        u248 = dailyquest.Visible
        u249 = true

        task.spawn(fit)

        return
    end

    u249 = false
    dqdock(nil)

    dailyquest.Visible = u248
end

;(dailyquest:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 695
    -- upvalues: u249 (ref), dailyquest (val), u248 (ref)
    if u249 and not dailyquest.Visible and dailyquest:GetAttribute("dock") then
        u249 = false
        u248 = false

        task.spawn(fit)
    end
end)

local __G = _G

function __G.toggleleaderboard() -- Line: 705; upvalues: u247 (ref)
    setopen(not u247)
end

function input(a1, a2) -- Line: 709; upvalues: UserInputService (val), u250 (ref), u247 (ref)
    if a2 then
        return
    end

    local v1 = a1.KeyCode == Enum.KeyCode.Tab
    local v2 = false

    if a1.KeyCode == Enum.KeyCode.ButtonY then
        v2 = not UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL3)
    end

    if not v1 and not v2 then
        return
    end

    v2 = UserInputService:IsKeyDown(Enum.KeyCode.Tab)
        or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonY)
            and not UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL3)

    if v2 then
        u250 = tick()
        setopen(not u247)

        return
    end

    if 0.3 < tick() - u250 then
        setopen(false)
    end
end

function botof(a1) -- Line: 730
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles and Vehicles:FindFirstChild((("Chassis%*"):format(a1)))

    if not v1 then
        return nil
    end

    return {name = a1:gsub("BOT__", " "), img = v1:GetAttribute("img_id") or 1}
end

function drop(a1, a2) -- Line: 742; upvalues: u252 (val)
    local v1 = u252[a1][a2]

    if v1 then
        v1:Destroy()

        local v2 = u252[a1]
        v2[a2] = nil
    end
end

function wipe(a1) -- Line: 752; upvalues: u577 (val), u579 (val), u252 (val)
    for k, v in pairs(u577[a1]:GetChildren()) do
        if v:IsA("Frame") and v ~= u579[a1] then
            v:Destroy()
        end
    end

    u252[a1] = {}
end

function build(a1, a2, a3)
    -- Line: 762
    -- upvalues: u252 (val), Players (val), u579 (val), u577 (val), LocalPlayer (val), u587 (val)
    -- upvalues: BackgroundColor3 (val), PlayerGui (val)
    local v1, v2
    drop(if a3 ~= "ally" then "ally" else "enemy", a1)

    local v3 = u252[a3][a1]

    if not v3 then
        v1 = Players:FindFirstChild(a1)
        v2 = not v1 and a1:find("BOT__") and botof(a1)

        if not v1 and not v2 then
            return nil
        end

        local img = v2 and v2.img or v1 and v1.UserId or 1
        v3 = u579[a3]:Clone()
        v3.Name = a1
        v3.img.Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=420&h=420"):format(img)
        v3.names.name.RichText = true
        v3.names.name.Text = nametext(a1, v1, v2, a2.displayname)
        v3.names.displayname.Text = if not v2 then ("@%*"):format(a1) else ""

        v3:SetAttribute("userid", img)
        v3:SetAttribute("display", a2.displayname or a1)
        hookbadges(v3)
        setbadges(v3, badgesof(v1))

        v3.Visible = true
        v3.Parent = u577[a3]
        u252[a3][a1] = v3
    end

    v1 = -(a2.capsAdjust * 300) - a2.kills * 100 - a2.assists * 50
        - a2.kothHold * 75
        - a2.additionalpoints
    v3.LayoutOrder = v1
    v2 = Players:FindFirstChild(a1)

    if v2 and v2:IsA("Player") then
        local displayname_3 = v3.names.displayname
        local v4 = v2:GetAttribute("QHidden") and ("@%*  // hidden"):format(a1) or ("@%*"):format(a1)
        displayname_3.Text = v4
    end

    v3.BackgroundColor3 = not (a1 ~= LocalPlayer.Name) and u587 or BackgroundColor3
    v3.C.Text = a2.caps
    v3.K.Text = a2.kills
    v3.D.Text = a2.deaths
    v3.A.Text = a2.assists
    v3.P.Text = commas((math.abs(v1)))

    if a1 == LocalPlayer.Name then
        shared.capsAdjust = a2.capsAdjust
    end

    if LocalPlayer:GetAttribute("ref") then
        local Freecam = PlayerGui:FindFirstChild("Freecam")
        local Tournament = Freecam and Freecam:FindFirstChild("Tournament")
        v2 = Tournament and Tournament:FindFirstChild(a1, true)
        local Stats = v2 and v2:FindFirstChild("Stats")

        if Stats then
            Stats.A.Num.Text = a2.assists
            Stats.C.Num.Text = a2.caps
            Stats.D.Num.Text = a2.deaths
            Stats.K.Num.Text = a2.kills
            v2.LayoutOrder = v1
            v2.Points.Text = ("%* Points"):format((math.abs(v1)))
        end
    end

    return v3
end

function refresh() -- Line: 834; upvalues: u581 (val), u252 (val)
    for k, v in pairs(u581) do
        v.Visible = not next(u252[k])
    end

    task.spawn(fit)
end

;(GameGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 842
    task.spawn(fit)
end)

function shared.refreshLeaderboardScale() -- Line: 846
    task.spawn(fit)
end

for k2, i in pairs(u575) do
    (i:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 851; upvalues: u247 (ref)
        if u247 then
            task.spawn(fit)
        end
    end)
end

LeaderboardButton.MouseButton1Click:Connect(function() -- Line: 858; upvalues: u247 (ref)
    setopen(not u247)
end)

close.MouseButton1Click:Connect(function() -- Line: 862
    setopen(false)
end)

UserInputService.InputBegan:Connect(input)
UserInputService.InputEnded:Connect(input)

for k3, j in pairs(Players:GetPlayers()) do
    watchplayer(j)
end

Players.PlayerAdded:Connect(watchplayer)

;(ReplicatedStorage:WaitForChild("Leaderboard")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 875
    -- upvalues: u251 (ref), u252 (val), LocalPlayer (val)
    local v1, v2, v3

    if a2 == "clear" then
        wipe("ally")
        wipe("enemy")
    elseif a2 == "Team1" or a2 == "Team2" then
        v3 = if u251:gsub("Team ", "Team") ~= a2 then "enemy" else "ally"

        if not u252[v3][a3] then
            warn((("Couldn't find %* in %* leaderboard"):format(a3, v3)))
        else
            drop(v3, a3)
        end
    end

    if LocalPlayer.Team then
        u251 = LocalPlayer.Team.Name
    end

    for k, v in pairs(a1) do
        if type(v) == "table" and v[LocalPlayer.Name] then
            if k == "Team1" or k == "Team2" then
                u251 = if k ~= "Team1" then "Team 2" else "Team 1"
            end
        end
    end

    v3 = {}
    v3.ally = {}
    v3.enemy = {}

    for k2, i in pairs(a1) do
        for k3, j in pairs(i) do
            if u251 ~= "Team 1" then
                v1 = false

                if u251 == "Team 2" then
                    v1 = k2 == "Team2"
                end
            else
                v1 = true

                if k2 ~= "Team1" then
                    v1 = false

                    if u251 == "Team 2" then
                        v1 = k2 == "Team2"
                    end
                end
            end

            if k3 ~= LocalPlayer.Name then
                if not hiddenfrom(k3) then
                    v2 = if not v1 then "enemy" else "ally"

                    if build(k3, j, v2) then
                        v3[v2][k3] = true
                    end
                end
            elseif v1 and not hiddenfrom(k3) then
                v2 = if not v1 then "enemy" else "ally"

                if build(k3, j, v2) then
                    v3[v2][k3] = true
                end
            end
        end
    end

    for k4, k5 in pairs(u252) do
        for k6 in pairs(k5) do
            if not v3[k4][k6] then
                drop(k4, k6)
            end
        end
    end

    refresh()
end)

ReplicatedStorage.Leaderboard:FireServer()

function setpoints(a1, a2) -- Line: 930; upvalues: LocalPlayer (val), Teams (val), u575 (val)
    local v1 = LocalPlayer.Team == Teams["Team 1"]
    u575.ally.Text = ("POINTS // %*"):format((commas((v1 and a1 or a2) + 0.5)))
    u575.enemy.Text = ("POINTS // %*"):format((commas((v1 and a2 or a1) + 0.5)))
end

ReplicatedStorage.TDM.OnClientEvent:Connect(function(a1, a2) -- Line: 937
    setpoints(a1, a2)
end)

ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4) -- Line: 941
    setpoints(a3, a4)
end)

ReplicatedStorage.EraseCrate.OnClientEvent:Connect(function() -- Line: 945; upvalues: Folder (val)
    for k, v in pairs(Folder:GetChildren()) do
        if v:IsA("ViewportFrame") then
            v:Destroy()
        end
    end
end)

ReplicatedStorage.CrateGiver.OnClientEvent:Connect(function(a1, a2)
    -- Line: 953
    -- upvalues: ReplicatedStorage (val), Folder (val)
    local ViewportFrame, v1, v2, v3

    if workspace:GetAttribute("custom") then
        return
    end

    for i = 1, a1 do
        v1 = ReplicatedStorage.Crates:FindFirstChild(a2):Clone()
        ViewportFrame = Instance.new("ViewportFrame")
        v2 = Instance.new("Camera", ViewportFrame)
        ViewportFrame.CurrentCamera = v2
        v2.FieldOfView = 1
        v2.CFrame = (CFrame.new(v1.PrimaryPart.CFrame.p))
            * CFrame.Angles(0, 3.6651914291880923, 0)
            * CFrame.Angles(-0.5235987755982988, 0, 0)
            * CFrame.new(0, 0, 500)
        ViewportFrame.Size = UDim2.new(0.9, 0, 0.9, 0)
        ViewportFrame.SizeConstraint = Enum.SizeConstraint.RelativeYY
        ViewportFrame.BackgroundTransparency = 0.5
        ViewportFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        ViewportFrame.Ambient = Color3.fromRGB(200, 200, 200)
        ViewportFrame.LightColor = Color3.fromRGB(255, 252, 148)
        ViewportFrame.LightDirection = v1.PrimaryPart.Position - v2.CFrame.Position
            + Vector3.new(400, 200, 400)
        v3 = Instance.new("UICorner", ViewportFrame)
        v3.CornerRadius = UDim.new(0.1, 0)
        v1.Parent = ViewportFrame
        ViewportFrame.Parent = Folder
    end
end)

refresh()