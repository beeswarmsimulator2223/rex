-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Leaderboard
-- Decompile time: 167.12 ms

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
local u741 = {}
u741.ally = ally:WaitForChild("list")
u741.enemy = enemy:WaitForChild("list")
local u743 = {}
u743.ally = u741.ally:WaitForChild("template")
u743.enemy = u741.enemy:WaitForChild("template")
local u745 = {}
u745.ally = ally:WaitForChild("noplrs")
u745.enemy = enemy:WaitForChild("noplrs")
local u739 = {}
u739.ally = (guide:WaitForChild("left")):WaitForChild("points")
u739.enemy = (guide:WaitForChild("right")):WaitForChild("points")
local Folder = (((PlayerGui:WaitForChild("SpawnGui")):WaitForChild("Summary")):WaitForChild("AdditionalRewards")):WaitForChild("Folder")
local BackgroundColor3 = u743.ally.BackgroundColor3
local u751 = Color3.fromRGB(180, 90, 10)
local u753 = {{"spawn", "top"}, {"gameplay", "top"}, {"GameGui", "Caps"}, {"GameGui", "Timer"}, {"Other", "compass"}}
local u755 = ("@%*"):format((string.rep("n", 20)))
local u757 = utf8.char(160)
local u759 = {"K", "D", "A", "C"}
local u761 = Vector2.new(567, 270) * 0.75
local u763 = {
    admin = "rbxasset://textures/ui/PlayerList/AdminIcon@3x.png",
    intern = "rbxasset://textures/ui/icon_intern-16.png",
    star = "rbxasset://textures/ui/PlayerList/StarIcon@3x.png",
    dev = "rbxasset://textures/ui/PlayerList/OwnerIcon@3x.png",
    friend = "rbxasset://textures/ui/PlayerList/FriendIcon@3x.png",
}
local u765 = {}
u765.host = utf8.char(128081)
u765.verified = utf8.char(57344)
u765.plus = utf8.char(57347)
local u767 = {{"admin", 1200769, 1}, {"intern", 2868472, 100}, {"star", 4199740, 1}}
local UIScale = Instance.new("UIScale")
local u771 = {}
local u773 = 0
local u775 = false
local u777 = false
UIScale.Parent = main

for k, v in pairs(u743) do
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

local u235 = false
local u236 = false
local u237 = false
local u238 = 0
local u239 = ""
local u240 = {ally = {}, enemy = {}}
local Crews = ReplicatedStorage:FindFirstChild("Crews")
local u248 = {}
local u249 = nil
local u250 = {}
local u251 = {}

Players.PlayerRemoving:Connect(function(a1) -- Line: 136; upvalues: u250 (val), u251 (val)
    u250[a1.UserId] = nil
    u251[a1.UserId] = nil
end)

local u258 = false
local u259 = {}
local u260 = nil

function rawpoints(a1) -- Line: 144
    return -(a1.capsAdjust * 300) - a1.kills * 100 - a1.assists * 50
        - a1.kothHold * 75
        - a1.additionalpoints
end

function crewof(a1) -- Line: 148; upvalues: Crews (val)
    if not Crews then
        return nil
    end

    for k, v in pairs(Crews:GetChildren()) do
        if v:GetAttribute("leader") ~= a1 and v:GetAttribute("member") ~= a1 then
            continue
        end

        return v
    end

    return nil
end

function crewcolour(a1, a2) -- Line: 160; upvalues: u751 (val), BackgroundColor3 (val)
    local Attribute = a1:GetAttribute("color")

    if typeof(Attribute) ~= "Color3" then
        return a2 and u751 or BackgroundColor3
    end

    return Attribute:Lerp(BackgroundColor3, if not a2 then 0.65 else 0.45)
end

function userscale() -- Line: 170
    local v1 = tonumber(shared.LeaderboardScale)
    return v1 and math.clamp(v1, 0.5, 2) or 1
end

function commas(a1) -- Line: 176
    local v1, v2
    local v3 = tostring((math.floor(a1)))

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function measure(a1, a2, a3) -- Line: 187; upvalues: u771 (val), TextService (val), u773 (ref)
    if a2 == "" then
        return 0
    end

    local v1 = ("%*|%*|%*|%*"):format(a3, a1.TextSize, a1.FontFace.Weight.Name, a2)

    if u771[v1] then
        return u771[v1]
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

    if u773 >= 2000 then
        table.clear(u771)

        u773 = 0
    end

    u771[v1] = v2
    u773 = u773 + 1

    return v2
end

function escape(a1) -- Line: 216
    return (((tostring(a1):gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

function shown(a1) -- Line: 220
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

function draws(a1) -- Line: 234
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

function ceiling(a1, a2) -- Line: 244; upvalues: GameGui (val), u753 (val), PlayerGui (val)
    local v1
    local u78 = 0
    local Y = GameGui.AbsolutePosition.Y

    local function take(a1_2) -- Line: 248; upvalues: a2 (val), a1 (val), u78 (ref), Y (val)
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

    for k, v in pairs(u753) do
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

function dqdock(a1) -- Line: 277; upvalues: dailyquest (val)
    if dailyquest:GetAttribute("dock") ~= a1 then
        dailyquest:SetAttribute("dock", a1)
    end
end

function perch(a1, a2, a3, a4)
    -- Line: 284
    -- upvalues: GameGui (val), leaderboard (val), u237 (ref), u761 (val), dailyquest (val)
    local AbsoluteSize = GameGui.AbsoluteSize
    local v1 = leaderboard.AbsolutePosition.X + leaderboard.AbsoluteSize.X / 2
    local v2 = math.max(AbsoluteSize.Y * 0.12, (ceiling(v1 - a1 / 2, v1 + a1 / 2)) + 8 * a4)
    local v3 = AbsoluteSize.Y * 1.8 / 2
    local v4 = 8 * a4
    local v5 = u237
        and math.min(a4, (v3 - v2 - v4 - a3 * a4) / u761.Y, (AbsoluteSize.X - 16) / u761.X)
        or 0
    local v6 = false

    if a4 * 0.8 <= v5 then
        v6 = Vector2.new(math.floor(u761.X * v5), (math.floor(u761.Y * v5)))
    end

    if v6 then
        v3 = v3 - (v4 + v6.Y)
        a2 = math.min(a2, (math.floor((v3 - v2) / a4)))
    end

    v5 = math.min(v2, v3 - a2 * a4) + GameGui.AbsolutePosition.Y
        - leaderboard.AbsolutePosition.Y

    if not v6 then
        if u237 then
            u237 = false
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

function nametext(a1, a2, a3, a4) -- Line: 321; upvalues: u757 (val)
    local Attribute = if not a3 then a2 and a2:GetAttribute("tag") else "BOT"
    local v1 = ""

    if Attribute then
        local v2 = escape(Attribute)
        v1 = ("<b><font color=\"rgb(%*)\">[%*]</font></b>%*"):format(if a3 then "255, 75, 75" else if not a2 then "175, 175, 175" else if not a2:GetAttribute("zonky") then "175, 175, 175" else if a2:GetAttribute("plaintag") then "175, 175, 175" else "255, 75, 75", v2, u757)
    end

    local _escape = escape

    return v1 .. _escape(a3 and a3.name or a4 or a1):gsub(" ", u757)
end

function lookup(a1) -- Line: 334; upvalues: u250 (val), u767 (val), LocalPlayer (val), u251 (val), Players (val)
    local UserId = a1.UserId

    if u250[UserId] ~= nil then
        return
    end

    u250[UserId] = false
    task.spawn(function()
        -- Line: 341
        -- upvalues: u767 (upval), a1 (val), UserId (val), LocalPlayer (upval), u250 (upval), u251 (upval)
        -- upvalues: Players (upval)
        local err, success
        local v1 = false

        for k, v in pairs(u767) do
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

        u250[UserId] = v1
        u251[UserId] = v2

        if a1.Parent == Players then
            repaint(a1)
        end
    end)
end

function badgesof(a1) -- Line: 382; upvalues: u250 (val), u251 (val)
    local v1 = {}

    if not a1 then
        return v1
    end

    lookup(a1)

    if workspace:GetAttribute("custom") and a1.Name == workspace:GetAttribute("custom_host") then
        table.insert(v1, "host")
    end

    if a1.HasVerifiedBadge then
        table.insert(v1, "verified")
    end

    local v2 = u250[a1.UserId]
    local Attribute = if v2 == "dev" then
        not a1:GetAttribute("plaintag")
    else
        a1:GetAttribute("zonky") and not a1:GetAttribute("plaintag")
    local success, err = pcall(function() -- Line: 399; upvalues: a1 (val)
        return a1.HasRobloxSubscription == true
    end)
    local v3 = v2 and not (v2 == "dev") and v2
        or (if not Attribute then if not u251[a1.UserId] then nil else "friend" else "dev")

    if v3 then
        table.insert(v1, v3)
    end

    if success and err then
        table.insert(v1, "plus")
    end

    return v1
end

function placebadges(a1) -- Line: 418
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

function inkbadges(a1) -- Line: 436
    local names = a1:FindFirstChild("names")
    local badges = names and names:FindFirstChild("badges")

    if not badges then
        return
    end

    for k, v in pairs(badges:GetChildren()) do
        if v:IsA("ImageLabel") then
            v.ImageColor3 = names.name.TextColor3
        elseif v:IsA("TextLabel") and v.Name ~= "host" then
            v.TextColor3 = names.name.TextColor3
        end
    end
end

function setbadges(a1, a2) -- Line: 451; upvalues: u765 (val), u763 (val)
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
        v3 = u765[i2]
        v1 = Instance.new(if not v3 then "ImageLabel" else "TextLabel")
        v1.Name = i2
        v1.BackgroundTransparency = 1
        v1.Size = UDim2.fromOffset(14, 14)
        v1.LayoutOrder = v2 and -i or i

        if not v3 then
            v1.Image = u763[i2]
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

function hookbadges(a1) -- Line: 498
    local name = a1.names.name
    ;(name:GetPropertyChangedSignal("TextBounds")):Connect(function() -- Line: 501; upvalues: a1 (val)
        placebadges(a1)
    end)

    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 505; upvalues: a1 (val)
        placebadges(a1)
    end)

    ;(name:GetPropertyChangedSignal("TextColor3")):Connect(function() -- Line: 509; upvalues: a1 (val)
        inkbadges(a1)
    end)
end

function repaint(a1) -- Line: 514; upvalues: u240 (val), u235 (ref)
    local v1
    local v2 = false

    for k, v in pairs(u240) do
        v1 = v[a1.Name]

        if v1 then
            v2 = true
            v1.names.name.Text = nametext(a1.Name, a1, nil, v1:GetAttribute("display"))

            setbadges(v1, badgesof(a1))
        end
    end

    if v2 and u235 then
        task.spawn(fit)
    end
end

function hiddenfrom(a1) -- Line: 535; upvalues: Players (val), LocalPlayer (val)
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

function watchplayer(a1) -- Line: 541; upvalues: ReplicatedStorage (val)
    for k, v in pairs({"tag", "zonky", "plaintag"}) do
        (a1:GetAttributeChangedSignal(v)):Connect(function() -- Line: 543; upvalues: a1 (val)
            repaint(a1)
        end)
    end

    ;(a1:GetAttributeChangedSignal("QHidden")):Connect(function() -- Line: 548; upvalues: ReplicatedStorage (upval)
        ReplicatedStorage.Leaderboard:FireServer()
    end)

    pcall(function() -- Line: 552; upvalues: a1 (val)
        (a1:GetPropertyChangedSignal("HasRobloxSubscription")):Connect(function() -- Line: 553; upvalues: a1 (upval)
            repaint(a1)
        end)
    end)
end

function setcols(a1, a2, a3) -- Line: 559; upvalues: u759 (val)
    for k, v in pairs(u759) do
        a1[v].Size = UDim2.new(0, a2, 1, 0)
    end

    a1.P.Size = UDim2.new(0, a3, 1, 0)
end

function arrange()
    -- Line: 567
    -- upvalues: u743 (val), u240 (val), u759 (val), title (val), u755 (val), u741 (val), main (val), contents (val)
    -- upvalues: ally (val), leaderboard (val), GameGui (val), u739 (val), UIScale (val), u235 (ref), guide (val)
    -- upvalues: u745 (val)
    local v1
    local ally_2 = u743.ally
    local UIPadding = ally_2:FindFirstChildOfClass("UIPadding")
    local Offset = ally_2:FindFirstChildOfClass("UIListLayout").Padding.Offset
    local Offset_2 = ally_2.Size.Y.Offset
    local v2 = Offset_2 - UIPadding.PaddingTop.Offset - UIPadding.PaddingBottom.Offset
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = 1

    for k, v in pairs(u240) do
        v1 = 0

        for k2, i in pairs(v) do
            v1 = v1 + 1

            for k3, j in pairs(u759) do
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
    local v10 = measure(ally_2.names.displayname, u755)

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
        + u741.ally.ScrollBarThickness
    v5 = v6 + v9 + v8 * #u759
    v4 = 0

    for k9, i6 in pairs(main:GetChildren()) do
        if i6:IsA("GuiObject") and i6.Visible and i6 ~= contents then
            v4 = v4 + i6.Size.Y.Offset
        end
    end

    v3 = ally:FindFirstChildOfClass("UIPadding")
    local Offset_3 = u741.ally:FindFirstChildOfClass("UIListLayout").Padding.Offset
    local v12 = v3.PaddingTop.Offset + v3.PaddingBottom.Offset + v7 * Offset_2
        + (v7 - 1) * Offset_3
    v7 = leaderboard:GetAttribute("dock")
    local CurrentCamera = workspace.CurrentCamera
    local v13 = (math.max(1, (CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080))
        * (if not v7 then userscale() else 1)
    local Width = v7 and v7.Width or GameGui.AbsoluteSize.X - 16
    local v14 = Width / v13
    local Height = v7 and v7.Height or GameGui.AbsoluteSize.Y * 0.8
    local v15 = Height / v13
    local v16 = (measure(title, Text))
        + title:FindFirstChildOfClass("UIPadding").PaddingLeft.Offset
        + title.Parent.Size.Y.Offset
        + 8
    local v17 = math.max(measure(u739.ally, u739.ally.Text), (measure(u739.enemy, u739.enemy.Text)))
        + 2
        - v2
        - Offset
    v10 = math.max(v10, v16 / 2 - v5, v17)

    leaderboard:SetAttribute("natural", (Vector2.new((v5 + v10) * 2, v4 + v12)) * v13)

    if v7 then
        v2 = math.max(math.min(1, v14 / ((v5 + v10) * 2), v15 / (v4 + v12)), 0.6)
        v13 = v13 * v2
        v14 = v14 / v2
        v15 = v15 / v2
    end

    if v14 < (v5 + v10) * 2 then
        v8 = v11 + 4
        v9 = v1 + 4
        v5 = v6 + v9 + v8 * #u759
        v10 = math.max(64, v17, v16 / 2 - v5, (math.min(v10, v14 / 2 - v5)))
    end

    v16 = (v5 + v10) * 2

    if v14 < v16 then
        v13 = v13 * (v14 / v16)
        v15 = v15 * (v16 / v14)
    end

    v14 = math.floor((math.min(v4 + v12, v15)))
    v15 = math.min(v14, v4 + v3.PaddingTop.Offset + v3.PaddingBottom.Offset + 3 * Offset_2 + 2 * Offset_3)
    UIScale.Scale = v13

    if v7 then
        main.Position = UDim2.fromOffset(math.round(v7.Min.X + v7.Width * 0.5 - leaderboard.AbsolutePosition.X), (math.round(v7.Min.Y + v7.Height * 0.5 - leaderboard.AbsolutePosition.Y)))
    elseif u235 then
        local v18, v19 = perch(math.floor(v16) * v13, v14, v15, v13)
        main.Position = v18
        v14 = v19
    end

    main.Size = UDim2.fromOffset(math.floor(v16), v14)

    for k10, i7 in pairs({u743.ally, u743.enemy, guide.left, guide.right}) do
        setcols(i7, v8, v9)
    end

    for k11, i8 in pairs(u240) do
        for k12, i9 in pairs(i8) do
            setcols(i9, v8, v9)
        end
    end

    for k13, i10 in pairs(u745) do
        i10.Size = UDim2.new(0.9, 0, 0, Offset_2)
    end
end

function fit() -- Line: 696; upvalues: u775 (ref), u777 (ref)
    local err, success

    if u775 then
        u777 = true
        return
    end

    u775 = true

    repeat
        u777 = false
        success, err = pcall(arrange)

        if not success then
            warn((("Leaderboard fit failed, %*"):format(err)))
        end
    until not u777

    u775 = false
end

local TouchEnabled = UserInputService.TouchEnabled

if TouchEnabled then
    TouchEnabled = not UserInputService.MouseEnabled
end

function closable() -- Line: 720; upvalues: close (val), TouchEnabled (val), u258 (ref)
    close.Visible = TouchEnabled and not u258
end

closable()

function setopen(a1)
    -- Line: 726
    -- upvalues: u235 (ref), u258 (ref), leaderboard (val), u236 (ref), dailyquest (val), u237 (ref)
    if a1 == u235 then
        return
    end

    if u258 and not a1 then
        return
    end

    u235 = a1
    leaderboard.Visible = a1

    if not a1 then
        u237 = false
        dqdock(nil)

        dailyquest.Visible = u236

        return
    end

    u236 = dailyquest.Visible
    u237 = not u258
    dailyquest.Visible = u236 and u237

    task.spawn(fit)
end

;(dailyquest:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 748
    -- upvalues: u237 (ref), dailyquest (val), u236 (ref)
    if u237 and not dailyquest.Visible and dailyquest:GetAttribute("dock") then
        u237 = false
        u236 = false

        task.spawn(fit)
    end
end)

local __G = _G

function __G.toggleleaderboard() -- Line: 758; upvalues: u235 (ref)
    setopen(not u235)
end

function input(a1, a2) -- Line: 762; upvalues: UserInputService (val), u238 (ref), u235 (ref)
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
        u238 = tick()
        setopen(not u235)

        return
    end

    if 0.3 < tick() - u238 then
        setopen(false)
    end
end

function botof(a1) -- Line: 783
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = Vehicles and Vehicles:FindFirstChild((("Chassis%*"):format(a1)))

    if not v1 then
        return nil
    end

    return {name = a1:gsub("BOT__", " "), img = v1:GetAttribute("img_id") or 1}
end

function drop(a1, a2) -- Line: 795; upvalues: u240 (val)
    local v1 = u240[a1][a2]

    if v1 then
        v1:Destroy()

        local v2 = u240[a1]
        v2[a2] = nil
    end
end

function wipe(a1) -- Line: 805; upvalues: u741 (val), u743 (val), u240 (val)
    for k, v in pairs(u741[a1]:GetChildren()) do
        if v:IsA("Frame") and v ~= u743[a1] then
            v:Destroy()
        end
    end

    u240[a1] = {}
end

function build(a1, a2, a3)
    -- Line: 815
    -- upvalues: u240 (val), Players (val), u743 (val), u741 (val), u248 (ref), LocalPlayer (val), u751 (val)
    -- upvalues: BackgroundColor3 (val), PlayerGui (val)
    local v1, v2, v3, v4
    drop(if a3 ~= "ally" then "ally" else "enemy", a1)

    local v5 = u240[a3][a1]

    if not v5 then
        v1 = Players:FindFirstChild(a1)
        v2 = not v1 and a1:find("BOT__") and botof(a1)
        v3 = not (v1 or v2) and a2.test == true

        if not v1 and not v2 and not v3 then
            return nil
        end

        local img = v2 and v2.img or v1 and v1.UserId or v3 and a2.userid or 1
        v5 = u743[a3]:Clone()
        v5.Name = a1
        v5.img.Image = ("rbxthumb://type=AvatarHeadShot&id=%s&w=420&h=420"):format(img)
        v5.names.name.RichText = true
        v5.names.name.Text = nametext(a1, v1, v2, a2.displayname)
        v5.names.displayname.Text = if not v2 then ("@%*"):format(a1) else ""

        v5:SetAttribute("userid", img)
        v5:SetAttribute("display", a2.displayname or a1)
        hookbadges(v5)
        setbadges(v5, badgesof(v1))

        v5.Visible = true
        v5.Parent = u741[a3]
        u240[a3][a1] = v5
    end

    v1 = rawpoints(a2)
    v2 = crewof(a1)
    v3 = v1 * 2

    if v2 then
        v4 = (u248[v2] or v1) * 2
        v3 = v4 + (if v2:GetAttribute("leader") ~= a1 then 1 else 0)
    end

    v5.LayoutOrder = v3
    v3 = Players:FindFirstChild(a1)

    if v3 and v3:IsA("Player") then
        local displayname_3 = v5.names.displayname
        v4 = v3:GetAttribute("QHidden") and ("@%*  // hidden"):format(a1) or ("@%*"):format(a1)
        displayname_3.Text = v4
    end

    v5.BackgroundColor3 = not (a1 ~= LocalPlayer.Name) and u751
        or v2 and crewcolour(v2, false) or BackgroundColor3
    v5.C.Text = a2.caps
    v5.K.Text = a2.kills
    v5.D.Text = a2.deaths
    v5.A.Text = a2.assists
    v5.P.Text = commas((math.abs(v1)))

    if a1 == LocalPlayer.Name then
        shared.capsAdjust = a2.capsAdjust
    end

    if LocalPlayer:GetAttribute("ref") then
        local Freecam = PlayerGui:FindFirstChild("Freecam")
        v2 = Freecam and Freecam:FindFirstChild("Tournament")
        v3 = v2 and v2:FindFirstChild(a1, true)
        v2 = v3 and v3:FindFirstChild("Stats")

        if v2 then
            v2.A.Num.Text = a2.assists
            v2.C.Num.Text = a2.caps
            v2.D.Num.Text = a2.deaths
            v2.K.Num.Text = a2.kills
            v3.LayoutOrder = v1
            v3.Points.Text = ("%* Points"):format((math.abs(v1)))
        end
    end

    return v5
end

function refresh() -- Line: 897; upvalues: u745 (val), u240 (val)
    for k, v in pairs(u745) do
        v.Visible = not next(u240[k])
    end

    task.spawn(fit)
end

;(GameGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 905
    task.spawn(fit)
end)

function shared.refreshLeaderboardScale() -- Line: 909
    task.spawn(fit)
end

for k2, i in pairs(u739) do
    (i:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 914; upvalues: u235 (ref)
        if u235 then
            task.spawn(fit)
        end
    end)
end

LeaderboardButton.MouseButton1Click:Connect(function() -- Line: 921; upvalues: u235 (ref)
    setopen(not u235)
end)

close.MouseButton1Click:Connect(function() -- Line: 925
    setopen(false)
end)

UserInputService.InputBegan:Connect(input)
UserInputService.InputEnded:Connect(input)

for k3, j in pairs(Players:GetPlayers()) do
    watchplayer(j)
end

Players.PlayerAdded:Connect(watchplayer)

for k4, k5 in pairs({"custom", "custom_host"}) do
    (workspace:GetAttributeChangedSignal(k5)):Connect(function() -- Line: 939; upvalues: Players (val)
        for k, v in pairs(Players:GetPlayers()) do
            repaint(v)
        end
    end)
end

function board(a1, a2, a3) -- Line: 946; upvalues: u239 (ref), u240 (val), LocalPlayer (val), u249 (ref), u248 (ref)
    local v1, v2, v3

    if a2 == "clear" then
        wipe("ally")
        wipe("enemy")
    elseif a2 == "Team1" or a2 == "Team2" then
        v3 = if u239:gsub("Team ", "Team") ~= a2 then "enemy" else "ally"

        if not u240[v3][a3] then
            warn((("Couldn't find %* in %* leaderboard"):format(a3, v3)))
        else
            drop(v3, a3)
        end
    end

    if LocalPlayer.Team then
        u239 = LocalPlayer.Team.Name
    end

    for k, v in pairs(a1) do
        if type(v) == "table" and v[LocalPlayer.Name] then
            if k == "Team1" or k == "Team2" then
                u239 = if k ~= "Team1" then "Team 2" else "Team 1"
            end
        end
    end

    v3 = {}
    v3.ally = {}
    v3.enemy = {}
    u249 = a1
    u248 = {}

    for k2, i in pairs(a1) do
        for k3, j in pairs(i) do
            v1 = crewof(k3)

            if v1 then
                v2 = rawpoints(j)

                if not u248[v1] or v2 < u248[v1] then
                    u248[v1] = v2
                end
            end
        end
    end

    for k4, k5 in pairs(a1) do
        for k6, n in pairs(k5) do
            if u239 ~= "Team 1" then
                v1 = false

                if u239 == "Team 2" then
                    v1 = k4 == "Team2"
                end
            else
                v1 = true

                if k4 ~= "Team1" then
                    v1 = false

                    if u239 == "Team 2" then
                        v1 = k4 == "Team2"
                    end
                end
            end

            if k6 ~= LocalPlayer.Name then
                if not hiddenfrom(k6) then
                    v2 = if not v1 then "enemy" else "ally"

                    if build(k6, n, v2) then
                        v3[v2][k6] = true
                    end
                end
            elseif v1 and not hiddenfrom(k6) then
                v2 = if not v1 then "enemy" else "ally"

                if build(k6, n, v2) then
                    v3[v2][k6] = true
                end
            end
        end
    end

    for k7, m in pairs(u240) do
        for k8 in pairs(m) do
            if not v3[k7][k8] then
                drop(k7, k8)
            end
        end
    end

    refresh()
end

;(ReplicatedStorage:WaitForChild("Leaderboard")).OnClientEvent:Connect(function(...)
    -- Line: 1016
    -- upvalues: u258 (ref), u259 (ref)
    if u258 then
        table.insert(u259, (table.pack(...)))
        return
    end

    board(...)
end)

ReplicatedStorage.Leaderboard:FireServer()

if Crews then
    local function recrew() -- Line: 1029; upvalues: u249 (ref), ReplicatedStorage (val)
        if u249 then
            ReplicatedStorage.Leaderboard:FireServer()
        end
    end

    Crews.ChildAdded:Connect(function(a1) -- Line: 1035; upvalues: recrew (val), u249 (ref), ReplicatedStorage (val)
        a1.AttributeChanged:Connect(recrew)

        if u249 then
            ReplicatedStorage.Leaderboard:FireServer()
        end
    end)

    Crews.ChildRemoved:Connect(recrew)

    for k6, n in pairs(Crews:GetChildren()) do
        n.AttributeChanged:Connect(recrew)
    end
end

local u498 = nil

local function pointsLabel(a1, a2) -- Line: 1049
    local Attribute = workspace:GetAttribute("event_team" .. a1)

    if type(Attribute) == "string" and Attribute ~= "" then
        return (("%*  %*"):format(Attribute, (commas(a2 + 0.5))))
    end

    return (("POINTS // %*"):format((commas(a2 + 0.5))))
end

function setpoints(a1, a2)
    -- Line: 1059
    -- upvalues: u498 (ref), u258 (ref), u260 (ref), LocalPlayer (val), Teams (val), u739 (val), pointsLabel (val)
    local v1 = {a1, a2}
    u498 = v1

    if u258 then
        u260 = {a1, a2}
        return
    end

    local v2 = if not (LocalPlayer.Team == Teams["Team 1"]) then 2 else 1
    local v3 = v1 and a1 or a2
    u739.ally.Text = pointsLabel(v2, v3)
    v2 = if not v1 then 1 else 2
    v3 = v1 and a2 or a1
    u739.enemy.Text = pointsLabel(v2, v3)
end

for i2, m in ipairs({"event_team1", "event_team2"}) do
    (workspace:GetAttributeChangedSignal(m)):Connect(function() -- Line: 1075; upvalues: u498 (ref)
        if u498 then
            local v1 = u498
            setpoints(table.unpack(v1))
        end
    end)
end

ReplicatedStorage.TDM.OnClientEvent:Connect(function(a1, a2) -- Line: 1082
    setpoints(a1, a2)
end)

ReplicatedStorage.Cap.OnClientEvent:Connect(function(a1, a2, a3, a4) -- Line: 1086
    setpoints(a3, a4)
end)

function thaw() -- Line: 1090; upvalues: u259 (ref), u260 (ref)
    local _board, n
    local v1 = u259
    u259 = {}

    for i, v in ipairs(v1) do
        _board = board
        n = v.n

        _board(table.unpack(v, 1, n))
    end

    if u260 then
        local v2 = u260
        setpoints(table.unpack(v2))

        u260 = nil
    end
end

;(leaderboard:GetAttributeChangedSignal("dock")):Connect(function()
    -- Line: 1106
    -- upvalues: leaderboard (val), u258 (ref), u237 (ref), dailyquest (val)
    local v1 = leaderboard:GetAttribute("dock") ~= nil

    if v1 ~= u258 then
        u258 = v1
        closable()
        setopen(v1)

        if not v1 then
            thaw()
        else
            u237 = false
            dqdock(nil)

            dailyquest.Visible = false
        end
    end

    task.spawn(fit)
end)

ReplicatedStorage.EraseCrate.OnClientEvent:Connect(function() -- Line: 1129; upvalues: Folder (val)
    for k, v in pairs(Folder:GetChildren()) do
        if v:IsA("ViewportFrame") then
            v:Destroy()
        end
    end
end)

ReplicatedStorage.CrateGiver.OnClientEvent:Connect(function(a1, a2)
    -- Line: 1137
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