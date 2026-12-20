-- Script path: game:GetService("StarterGui").Other.modifiers.modifierhandler
-- Decompile time: 53.77 ms

local button, button_2, cl, cl_3, link, v1, v2, v3, v4, v5, v6, v7
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local modifier_vote = ReplicatedStorage:WaitForChild("modifier_vote")
local challenge_modifier_req = require(ReplicatedStorage:WaitForChild("challenge_modifier_req"))
local challenge_colors = require(ReplicatedStorage:WaitForChild("challenge_colors"))
local modifier_data = require(ReplicatedStorage:WaitForChild("modifier_data"))
local LocalPlayer = Players.LocalPlayer
local Other = LocalPlayer.PlayerGui:WaitForChild("Other")
local u1349 = Other:WaitForChild("play")
local modifiers = Other:WaitForChild("modifiers")
local v8 = modifiers:WaitForChild("header")
local n = v8:WaitForChild("n")
local n2 = v8:WaitForChild("n2")
local u1353 = modifiers:WaitForChild("continue")
local Parent = script.Parent
local body = Parent:WaitForChild("body")
local list = body:WaitForChild("list")
local options = list:WaitForChild("options")
local UIGridLayout = options:WaitForChild("UIGridLayout")
local track = list:WaitForChild("track")
local selected = body:WaitForChild("selected")
local u1369 = selected:WaitForChild("list")
local empty = selected:WaitForChild("empty")
local v9 = Parent:WaitForChild("templates")
local tile = v9:WaitForChild("tile")
local blank = v9:WaitForChild("blank")
local card = v9:WaitForChild("card")
local u1384 = workspace:WaitForChild("modifiers")

local function connectActivated(a1, a2) -- Line: 41
    a1.Active = true
    a1.Selectable = true
    local u4 = 0

    local function fire() -- Line: 46; upvalues: u4 (ref), a2 (val)
        if os.clock() - u4 < 0.05 then
            return
        end

        u4 = os.clock()
        a2()
    end

    local u10 = a1.Activated:Connect(fire)
    local u15 = a1.MouseButton1Click:Connect(fire)

    return {
        Disconnect = function() -- Line: 56; upvalues: u10 (val), u15 (val)
            u10:Disconnect()
            u15:Disconnect()
        end,
    }
end

local function comma_value(a1) -- Line: 63
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

local function settext(a1, a2) -- Line: 74
    if a1.Text ~= a2 then
        a1.Text = a2
    end
end

local function rgb(a1) -- Line: 80
    local v1, v2, v3 = string.match(a1 or "", "(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")

    if not v1 then
        return Color3.new(1, 1, 1)
    end

    return Color3.fromRGB(tonumber(v1), tonumber(v2), (tonumber(v3)))
end

local function cltext(a1) -- Line: 90; upvalues: comma_value (val)
    return a1.cl
        and ("<font color=\"rgb(%*)\">♦ %*</font>"):format(a1.cl_c or "255, 255, 255", (comma_value(a1.cl)))
        or ""
end

local function fitline(a1) -- Line: 94
    local v1 = math.max(1, (math.floor(a1.AbsoluteSize.Y * 0.85)))

    if a1.TextSize ~= v1 then
        a1.TextSize = v1
    end

    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 95; upvalues: a1 (val)
        local v1 = math.max(1, (math.floor(a1.AbsoluteSize.Y * 0.85)))

        if a1.TextSize ~= v1 then
            a1.TextSize = v1
        end
    end)
end

local function setrewardtext(a1, a2) -- Line: 107; upvalues: comma_value (val)
    local yen = a1.yen
    local v1 = ("+%* YEN"):format((comma_value(a2.yen)))

    if yen.Text ~= v1 then
        yen.Text = v1
    end

    local xp = a1.xp
    v1 = ("+%* XP"):format((comma_value(a2.xp)))

    if xp.Text ~= v1 then
        xp.Text = v1
    end
end

local function highest_brought_tier() -- Line: 112; upvalues: Players (val)
    local Attribute
    local v1 = workspace:GetAttribute("highest_tier") or 0

    for k2, v in pairs(Players:GetPlayers()) do
        Attribute = v:GetAttribute("fielded_tier") or v:GetAttribute("brought_tier")

        if Attribute and v1 < Attribute then
            v1 = Attribute
        end
    end

    return v1 > 0 and v1 or 1
end

local FillDirectionMaxCells = UIGridLayout.FillDirectionMaxCells

for i, v in ipairs(challenge_colors) do
    v2 = list:FindFirstChild((("band%*"):format(i)))

    if v2 then
        v2.diamond.icon.TextColor3 = rgb(v[1])
    end
end

local function difficulty(a1) -- Line: 136; upvalues: challenge_colors (val), FillDirectionMaxCells (val)
    local v1 = string.gsub(a1.cl_c or "", "%s", "")

    for i, v in ipairs(challenge_colors) do
        if string.gsub(v[1], "%s", "") == v1 then
            return (math.min(i, FillDirectionMaxCells))
        end
    end

    return 1
end

local function bycl(a1, a2) -- Line: 148; upvalues: modifier_data (val)
    local v1 = modifier_data[a1].cl or 0
    local v2 = modifier_data[a2].cl or 0

    if v1 ~= v2 then
        return v1 < v2
    end

    return a1 < a2
end

local u1311 = {}
local v10 = {}
local v11 = {}

for i2 = 1, FillDirectionMaxCells do
    v11[i2] = {}
end

for k2, j in pairs(modifier_data) do
    if not j.group then
        table.insert(v11[difficulty(j)], k2)
    else
        if not u1311[j.group] then
            u1311[j.group] = {}
            table.insert(v10, j.group)
        end

        table.insert(u1311[j.group], k2)
    end
end

table.sort(v10)

for k3, k4 in pairs(u1311) do
    table.sort(k4, bycl)
end

for i3, n3 in ipairs(v11) do
    table.sort(n3, bycl)
end

local u1196 = {}
local u1206 = 0

local function place(a1, a2, a3) -- Line: 192; upvalues: u1196 (val), u1206 (ref)
    local v1 = u1196[a1] or {}
    u1196[a1] = v1
    u1196[a1][a2] = a3
    u1206 = math.max(u1206, a1)
end

local v12 = 0

for i4, m in ipairs(v10) do
    for i5, i52 in ipairs(u1311[m]) do
        v5 = v12 + (i5 - 1) // FillDirectionMaxCells + 1
        v6 = (i5 - 1) % FillDirectionMaxCells + 1
        v7 = u1196[v5] or {}
        u1196[v5] = v7
        u1196[v5][v6] = i52
        u1206 = math.max(u1206, v5)
    end

    v12 = v12 + math.ceil(#u1311[m] / FillDirectionMaxCells)
end

for i6, i62 in ipairs(v11) do
    for i7, i72 in ipairs(i62) do
        v5 = v12 + i7
        v6 = u1196[v5] or {}
        u1196[v5] = v6
        u1196[v5][i6] = i72
        u1206 = math.max(u1206, v5)
    end
end

local u574 = {}
local v13 = u1206

for i8 = 1, v13 do
    for i9 = 1, FillDirectionMaxCells do
        v11 = u1196[i8] and u1196[i8][i9]
        v10 = (v11 and tile or blank):Clone()
        v10.Name = v11 or "blank"
        v10.LayoutOrder = (i8 - 1) * FillDirectionMaxCells + i9
        v10.Visible = true

        if v11 then
            v1 = modifier_data[v11]
            button_2 = v10.button
            v3 = u1196[i8][i9 + 1]
            button_2.img.Image = v1.img or ""
            button_2.label.n.Text = v11
            cl = button_2.label.cl
            v4 = v1.cl
                and ("<font color=\"rgb(%*)\">♦ %*</font>"):format(v1.cl_c or "255, 255, 255", (comma_value(v1.cl)))
                or ""
            cl.Text = v4
            button_2.info.n.Text = v11
            cl_3 = button_2.info.cl
            v4 = v1.cl
                and ("<font color=\"rgb(%*)\">♦ %*</font>"):format(v1.cl_c or "255, 255, 255", (comma_value(v1.cl)))
                or ""
            cl_3.Text = v4
            button_2.info.desc.Text = v1.desc or ""
            link = button_2.link
            v4 = false

            if v1.group ~= nil then
                v4 = false

                if v3 ~= nil then
                    v4 = modifier_data[v3].group == v1.group
                end
            end

            link.Visible = v4
            local desc = button_2.info.desc
            v1 = math.max(1, (math.floor(desc.AbsoluteSize.Y * 0.85)))

            if desc.TextSize ~= v1 then
                desc.TextSize = v1
            end

            ;(desc:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 95; upvalues: desc (val)
                local v1 = math.max(1, (math.floor(desc.AbsoluteSize.Y * 0.85)))

                if desc.TextSize ~= v1 then
                    desc.TextSize = v1
                end
            end)

            u574[v11] = {locked = false, hover = false, focus = false, button = button_2}
        end

        v10.Parent = options
    end
end

local u575 = {}
local u576 = {}

local function isselected(a1) -- Line: 251; upvalues: u575 (val), u1384 (val)
    local v1 = u575[a1]

    if v1 ~= nil then
        return v1
    end

    return u1384:FindFirstChild(a1) ~= nil
end

local function groupselection(a1, a2) -- Line: 261; upvalues: u1311 (val), u575 (val), u1384 (val)
    local v1

    for i, v in ipairs(u1311[a1]) do
        if v ~= a2 then
            v1 = u575[v]

            if if v1 == nil then u1384:FindFirstChild(v) ~= nil else v1 then
                return v
            end
        end
    end
end

local u613 = Color3.fromRGB(255, 96, 96)
local u618 = Color3.fromRGB(255, 176, 84)

local function refreshtile(a1, a2)
    -- Line: 272
    -- upvalues: u574 (val), modifier_data (val), u575 (val), u1384 (val), groupselection (val), u613 (val), u618 (val)
    -- upvalues: comma_value (val)
    local v1
    local v2 = u574[a1]
    local v3 = modifier_data[a1]
    local button = v2.button
    local v4 = false

    if v3.tiermin ~= nil then
        v4 = a2 < v3.tiermin
    end

    v2.locked = v4
    local v5 = u575[a1]
    v4 = if v5 == nil then u1384:FindFirstChild(a1) ~= nil else v5
    local hover = v2.hover or v2.focus
    local v6 = not v4 and v3.group and groupselection(v3.group, a1) or nil
    button.border.Transparency = if not v4 then
        if not hover then 1 else if v2.locked then 1 else 0.55
    else
        0
    button.dim.Visible = v2.locked
    button.lock.Visible = v2.locked
    button.info.Visible = hover
    local status = button.info.status

    if v2.locked then
        local txt = button.lock.txt
        local v7 = ("TIER %*+ SERVER ONLY"):format(v3.tiermin)

        if txt.Text ~= v7 then
            txt.Text = v7
        end

        v1 = ("TIER %*+ SERVER ONLY"):format(v3.tiermin)

        if status.Text ~= v1 then
            status.Text = v1
        end

        status.TextColor3 = u613
    elseif v6 then
        v1 = ("REPLACES %*"):format(v6)

        if status.Text ~= v1 then
            status.Text = v1
        end

        status.TextColor3 = u618
    end

    local locked = v2.locked or v6 ~= nil
    status.Visible = locked
    local info = button.info
    local yen = info.yen
    local v8 = ("+%* YEN"):format((comma_value(v3.yen)))

    if yen.Text ~= v8 then
        yen.Text = v8
    end

    local xp = info.xp
    v8 = ("+%* XP"):format((comma_value(v3.xp)))

    if xp.Text ~= v8 then
        xp.Text = v8
    end
end

local u623 = {}
local u624 = 0
local u625 = {}
local u630 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function refreshcards()
    -- Line: 311
    -- upvalues: u1384 (val), modifier_data (val), u575 (val), u623 (val), card (val), comma_value (val), u625 (val)
    -- upvalues: u624 (ref), u1369 (val), TweenService (val), u630 (val), empty (val)
    local Name, cl, face, face_2, group, v1, v2, v3, v4, xp, yen
    local v5 = {}
    local v6 = {}

    for i, v in ipairs(u1384:GetChildren()) do
        if modifier_data[v.Name] and not v6[v.Name] then
            Name = v.Name
            v4 = u575[Name]

            if if v4 == nil then u1384:FindFirstChild(Name) ~= nil else v4 then
                v6[v.Name] = true
                table.insert(v5, v.Name)
            end
        end
    end

    for k2, i2 in pairs(u575) do
        if i2 and not v6[k2] then
            v6[k2] = true
            table.insert(v5, k2)
        end
    end

    for k3, j in pairs(u623) do
        if not v6[k3] then
            j:Destroy()

            u623[k3] = nil
        end
    end

    for i3, k4 in ipairs(v5) do
        v6 = modifier_data[k4]
        v3 = u623[k4]

        if not v3 then
            v3 = card:Clone()
            face = v3.face
            v3.Name = k4
            face.n.Text = k4
            face.img.Image = v6.img or ""
            face.desc.Text = v6.desc or ""
            cl = face.cl
            v1 = v6.cl
                and ("<font color=\"rgb(%*)\">♦ %*</font>"):format(v6.cl_c or "255, 255, 255", (comma_value(v6.cl)))
                or ""
            cl.Text = v1
            group = v6.group and u625[v6.group]

            if not group then
                u624 = u624 + 1
                group = u624

                if v6.group then
                    u625[v6.group] = group
                end
            end

            v3.LayoutOrder = group
            v3.Visible = true
            v3.Parent = u1369
            local desc = face.desc
            v2 = math.max(1, (math.floor(desc.AbsoluteSize.Y * 0.85)))

            if desc.TextSize ~= v2 then
                desc.TextSize = v2
            end

            ;(desc:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 95; upvalues: desc (val)
                local v1 = math.max(1, (math.floor(desc.AbsoluteSize.Y * 0.85)))

                if desc.TextSize ~= v1 then
                    desc.TextSize = v1
                end
            end)

            face.Position = UDim2.fromScale(1, 0)
            TweenService:Create(
                face,
                u630,
                {Position = UDim2.fromScale(0, 0)}
            ):Play()

            u623[k4] = v3
        end

        face_2 = v3.face
        yen = face_2.yen
        v1 = ("+%* YEN"):format((comma_value(v6.yen)))

        if yen.Text ~= v1 then
            yen.Text = v1
        end

        xp = face_2.xp
        v1 = ("+%* XP"):format((comma_value(v6.xp)))

        if xp.Text ~= v1 then
            xp.Text = v1
        end
    end

    empty.Visible = #v5 == 0
end

local u692 = false

local function refreshheader()
    -- Line: 382
    -- upvalues: challenge_modifier_req (val), u1384 (val), modifier_data (val), n (val), n2 (val), comma_value (val)
    -- upvalues: u692 (ref), RunService (val), u1353 (val), LocalPlayer (val)
    local v1

    if not workspace:GetAttribute("challenge") then
        return
    end

    local v2 = challenge_modifier_req[workspace:GetAttribute("challenge") or "Challenge1"]

    if not v2 then
        return
    end

    local v3 = 0
    local v4 = 0

    for i, v in ipairs(u1384:GetChildren()) do
        v1 = modifier_data[v.Name]
        v3 = v3 + 1
        v4 = v4 + (v1 and v1.cl or 0)
    end

    local v5 = v2.min - v3
    local v6 = n
    local v7 = v5 > 0
        and ("SELECT AT LEAST %* MORE MODIFIER%* TO CONTINUE"):format(v5, if not (v5 > 1) then "" else "S")
        or (if not (v2.chal_req <= v4) then
            "MORE CHALLENGE LEVEL REQUIRED TO BEGIN"
        else
            "CHALLENGE READY TO BEGIN")

    if v6.Text ~= v7 then
        v6.Text = v7
    end

    v5 = v4 < v2.chal_req / 2
    v6 = v4 < v2.chal_req * 0.7
    v7 = v2.chal_req <= v4
    local v8 = n2
    local v9 = ("<font color=\"rgb(%*)\">♦ %*</font> / %* CHALLENGE LEVEL"):format(if not v5 then if not v6 then if not v7 then "255, 255, 255" else "98, 255, 80" else "255, 137, 58" else "255, 0, 0", comma_value(v4), (comma_value(v2.chal_req)))

    if v8.Text ~= v9 then
        v8.Text = v9
    end

    u692 = RunService:IsStudio() or v2.chal_req <= v4
    v9 = RunService:IsStudio()

    if not v9 then
        if not LocalPlayer:GetAttribute("creator") or not u692 then
            v9 = false
        else
            v9 = true

            if not (v2.min <= v3) then
                v9 = false
            end
        end
    end

    u1353.Visible = v9
end

local function refresh()
    -- Line: 429
    -- upvalues: highest_brought_tier (val), u574 (val), refreshtile (val), refreshcards (val), refreshheader (val)
    local v1 = highest_brought_tier()

    for k2 in pairs(u574) do
        refreshtile(k2, v1)
    end

    refreshcards()
    refreshheader()
end

local function toggle(a1)
    -- Line: 440
    -- upvalues: u574 (val), modifier_data (val), u575 (val), u576 (val), u1384 (val), groupselection (val)
    -- upvalues: refresh (val), modifier_vote (val)
    local v1 = u574[a1]
    local group = modifier_data[a1].group

    if not v1.locked and u575[a1] == nil then
        local u31

        if group and u576[group] then
            return
        end

        v1 = u575[a1]
        local u23 = not (if v1 == nil then u1384:FindFirstChild(a1) ~= nil else v1)

        if not u23 or not group then
            u31 = nil
        else
            u31 = groupselection(group, a1)

            if not u31 then
                u31 = nil
            end
        end

        if group then
            u576[group] = true
        end

        u575[a1] = u23

        if u31 then
            u575[u31] = false
        end

        refresh()

        local success, err = pcall(function()
            -- Line: 468
            -- upvalues: modifier_vote (upval), a1 (val), u23 (val), u31 (val)
            if not modifier_vote:InvokeServer(a1, u23) then
                return
            end

            if u31 then
                modifier_vote:InvokeServer(u31, false)
            end
        end)
        u575[a1] = nil

        if u31 then
            u575[u31] = nil
        end

        if group then
            u576[group] = nil
        end

        refresh()

        if not success then
            warn("[modifierhandler] vote failed:", err)
        end
    end
end

local function sethot(a1, a2, a3) -- Line: 496; upvalues: u574 (val), refreshtile (val), highest_brought_tier (val)
    u574[a1][a2] = a3
    refreshtile(a1, (highest_brought_tier()))
end

for k5, i10 in pairs(u574) do
    button = i10.button
    connectActivated(
        button,
        function() -- Line: 504; upvalues: toggle (val), k5 (val)
            toggle(k5)
        end
    )

    button.MouseEnter:Connect(function()
        -- Line: 508
        -- upvalues: k5 (val), u574 (val), refreshtile (val), highest_brought_tier (val)
        if _G.PLATFORM ~= "mobile" then
            local v1 = u574[k5]
            v1.hover = true

            refreshtile(k5, (highest_brought_tier()))
        end
    end)

    button.MouseLeave:Connect(function()
        -- Line: 514
        -- upvalues: k5 (val), u574 (val), refreshtile (val), highest_brought_tier (val)
        local v1 = u574[k5]
        v1.hover = false

        refreshtile(k5, (highest_brought_tier()))
    end)

    button.SelectionGained:Connect(function()
        -- Line: 518
        -- upvalues: k5 (val), u574 (val), refreshtile (val), highest_brought_tier (val)
        local v1 = u574[k5]
        v1.focus = true

        refreshtile(k5, (highest_brought_tier()))
    end)

    button.SelectionLost:Connect(function()
        -- Line: 522
        -- upvalues: k5 (val), u574 (val), refreshtile (val), highest_brought_tier (val)
        local v1 = u574[k5]
        v1.focus = false

        refreshtile(k5, (highest_brought_tier()))
    end)
end

local function updatetrack() -- Line: 527; upvalues: track (val), options (val)
    track.Visible = options.AbsoluteWindowSize.X + 1 < options.AbsoluteCanvasSize.X
end

;(options:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(updatetrack)
;(options:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(updatetrack)

track.Visible = options.AbsoluteWindowSize.X + 1 < options.AbsoluteCanvasSize.X
u1384.ChildAdded:Connect(refresh)
u1384.ChildRemoved:Connect(refresh)

connectActivated(
    u1353,
    function()
        -- Line: 538
        -- upvalues: LocalPlayer (val), challenge_modifier_req (val), RunService (val), u692 (ref), u1384 (val)
        -- upvalues: Parent (val), u1349 (val)
        if LocalPlayer:GetAttribute("creator") then
            local v1 = challenge_modifier_req[workspace:GetAttribute("challenge") or "Challenge1"]

            if RunService:IsStudio() or u692 and v1.min <= #u1384:GetChildren() then
                Parent.Visible = false
                u1349.Visible = true

                _G.changepage("overview")
            end
        end
    end
)

refresh()

while task.wait(0.1) do
    if workspace:GetAttribute("game_ready") then
        break
    end

    refresh()
end