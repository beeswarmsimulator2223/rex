-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.EventPools
-- Decompile time: 394.61 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local EventPools = ReplicatedStorage:WaitForChild("EventPools", 60)

if not EventPools then
    return
end

local u30 = Players.LocalPlayer:WaitForChild("PlayerGui")
local u34 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u38 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local u43 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Italic)
local u48 = Color3.fromRGB(15, 15, 15)
local u53 = Color3.new(0, 0, 0)
local u58 = Color3.fromRGB(40, 40, 40)
local u63 = Color3.fromRGB(200, 200, 200)
local u68 = Color3.fromRGB(138, 138, 138)
local u73 = Color3.fromRGB(255, 200, 90)
local u78 = Color3.fromRGB(10, 10, 10)
local u83 = Color3.fromRGB(255, 95, 80)
local u88 = Color3.new(1, 1, 1)
local u89 = {}
u89.Common = Color3.fromRGB(200, 200, 200)
u89.Uncommon = Color3.fromRGB(36, 167, 117)
u89.Rare = Color3.fromRGB(32, 131, 197)
u89.Epic = Color3.fromRGB(122, 105, 209)
u89.Legendary = Color3.fromRGB(255, 213, 0)
u89.Mythical = Color3.fromRGB(234, 46, 46)
local u120 = {h = "HULLS", t = "TURRETS", g = "GUNS"}
local u121 = {turret = "t", gun = "g"}

local function theme() -- Line: 57; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)
end

local function new(a1, a2, a3) -- Line: 62
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function label(a1, a2, a3, a4, a5, a6) -- Line: 71
    local v1 = {
        BackgroundTransparency = 1,
        FontFace = a3,
        TextSize = a4,
        TextColor3 = a5,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = a2,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    for k, n in a6 or {} do
        v2[k] = n
    end

    return v2
end

local function button(a1, a2, a3, a4, a5, a6) -- Line: 87; upvalues: u58 (val), u34 (val), u78 (val), u88 (val)
    local v1 = {
        BorderSizePixel = 0,
        AutoButtonColor = true,
        TextSize = 11,
        Size = UDim2.fromOffset(a3, a4),
    }
    v1.BackgroundColor3 = a5 or u58
    v1.BackgroundTransparency = if not a5 then 0.1 else 0
    v1.FontFace = u34
    v1.TextColor3 = a5 and u78 or u88
    v1.Text = a2
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    for k, n in a6 or {} do
        v2[k] = n
    end

    return v2
end

local function stroke(a1, a2, a3) -- Line: 105
    local v1 = {Color = a2, Thickness = a3 or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function mouse() -- Line: 113; upvalues: UserInputService (val), GuiService (val)
    return (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
end

local function inside(a1, a2) -- Line: 117
    if a1 and a1.Parent and a1.Visible then
        local AbsolutePosition = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize
        local v1 = false

        if AbsolutePosition.X <= a2.X then
            v1 = false

            if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
                v1 = false

                if AbsolutePosition.Y <= a2.Y then
                    v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        return v1
    end

    return false
end

local function imageOf(a1) -- Line: 126
    if type(a1) == "string" and a1 ~= "" then
        local v1 = tonumber(a1) or tonumber((string.match(a1, "^rbxassetid://(%d+)$")))

        if v1 then
            return (("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(v1))
        end

        return a1
    end

    return ""
end

local u130 = nil
local u131 = {}
local u132 = nil
local u133 = {}
local u134 = ""
local u135 = "h"
local u136 = 1
local u137 = nil
local u138 = ""
local u139 = false
local u140 = nil
local u141 = nil

local function setStatus(a1, a2) -- Line: 152; upvalues: u138 (ref), u139 (ref), u131 (ref), u83 (val), u63 (val)
    local v1 = a2 == true
    u138 = a1 or ""

    if u131.status then
        u131.status.Text = u138
        v1 = v1 and u83 or u63
        u131.status.TextColor3 = v1
    end
end

local function info(a1) -- Line: 161; upvalues: u132 (ref)
    local by = u132.by
    local v1 = by.h[a1.hull]

    if not v1 then
        return {tier = 0, broken = true, needTurret = false, needGun = false}
    end

    if v1.air then
        return {air = true, tier = v1.t}
    end

    local v2 = {td = v1.td == true}
    local v3 = not v2.td and a1.turret and by.t[a1.turret] or nil
    local w = v2.td and v1.w or v3 and v3.w or nil
    local v4 = w and by.g[w] or a1.gun and by.g[a1.gun] or nil
    v2.ws = w ~= nil
    v2.needTurret = not v2.td and not v3
    v2.needGun = not w and not v4
    v2.turretLabel = if not v2.td then v3 and v3.d or nil else "TD"
    v2.gunLabel = if not w then v4 and v4.d or nil else "WS"

    if not v2.needTurret and not v2.needGun then
        if v2.td and w then
            v2.tier = v1.t
            return v2
        end

        if v2.td then
            v2.tier = math.ceil((5 * v1.t + 4 * v4.t) / 9)
            return v2
        end

        if w then
            v2.tier = math.ceil((2 * v1.t + 7 * v3.t) / 9)
            return v2
        end

        v2.tier = math.ceil((2 * v1.t + 3 * v3.t + 4 * v4.t) / 9)

        return v2
    end

    v2.tier = v1.t

    return v2
end

local function teamFull(a1) -- Line: 194; upvalues: u132 (ref)
    local v1 = #u132.teams[a1].vehicles
    return (u132.max or 40) <= v1
end

local function addHull(a1, a2)
    -- Line: 200
    -- upvalues: u132 (ref), u138 (ref), u139 (ref), u131 (ref), u83 (val), u63 (val)
    local v1 = #u132.teams[a1].vehicles

    if (u132.max or 40) <= v1 then
        u138 = ("%* is full"):format(u132.teams[a1].name) or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            local v2 = u139 and u83 or u63
            u131.status.TextColor3 = v2
        end

        return nil
    end

    local v3 = {hull = a2.n}

    if not a2.td and not a2.air and u132.by.t[a2.n] then
        v3.turret = a2.n
    end

    table.insert(u132.teams[a1].vehicles, v3)

    return #u132.teams[a1].vehicles
end

local function addPart(a1, a2, a3)
    -- Line: 215
    -- upvalues: u132 (ref), u137 (ref), u136 (ref), info (val), u138 (ref), u139 (ref), u131 (ref), u83 (val)
    -- upvalues: u63 (val)
    local v1, v2, v3, v4, v5, vehicles
    local v6 = if a1.c ~= "t" then "gun" else "turret"
    local v7 = nil

    if not a2 then
        if not u137 then
            vehicles = u132.teams[u136].vehicles
            v3 = nil
            v4 = nil
            v1 = a1

            for i, j in vehicles, v3, v4 do
                v2 = info(j)

                if v6 == "turret" and v2.needTurret then
                    v7 = j
                    break
                end

                if v6 == "gun" and v2.needGun then
                    v7 = j
                    break
                end
            end
        elseif u137.part ~= v6 then
            vehicles = u132.teams[u136].vehicles
            v3 = nil
            v4 = nil
            v1 = a1

            for k, n in vehicles, v3, v4 do
                v2 = info(n)

                if v6 == "turret" and v2.needTurret then
                    v7 = n
                    break
                end

                if v6 == "gun" and v2.needGun then
                    v7 = n
                    break
                end
            end
        else
            v7 = u132.teams[u137.team].vehicles[u137.index]
        end
    elseif a3 then
        v7 = u132.teams[a2].vehicles[a3]
    elseif not u137 then
        vehicles = u132.teams[u136].vehicles
        v3 = nil
        v4 = nil
        v1 = a1

        for m, i5 in vehicles, v3, v4 do
            v2 = info(i5)

            if v6 == "turret" and v2.needTurret then
                v7 = i5
                break
            end

            if v6 == "gun" and v2.needGun then
                v7 = i5
                break
            end
        end
    elseif u137.part ~= v6 then
        vehicles = u132.teams[u136].vehicles
        v3 = nil
        v4 = nil
        v1 = a1

        for i6, i7 in vehicles, v3, v4 do
            v2 = info(i7)

            if v6 == "turret" and v2.needTurret then
                v7 = i7
                break
            end

            if v6 == "gun" and v2.needGun then
                v7 = i7
                break
            end
        end
    else
        v7 = u132.teams[u137.team].vehicles[u137.index]
    end

    if not v7 then
        u138 = ("Drop the %* on a vehicle"):format(v6) or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            v4 = u139 and u83 or u63
            u131.status.TextColor3 = v4
        end

        return
    end

    local v8 = info(v7)

    if v8.air then
        u138 = ("%* has its own %*"):format(v7.hull, v6) or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            v5 = u139 and u83 or u63
            u131.status.TextColor3 = v5
        end

        return
    end

    if v6 == "turret" and v8.td then
        u138 = ("%* has its own %*"):format(v7.hull, v6) or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            v5 = u139 and u83 or u63
            u131.status.TextColor3 = v5
        end

        return
    end

    if v6 == "gun" and v8.ws then
        u138 = ("%* has its own %*"):format(v7.hull, v6) or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            v5 = u139 and u83 or u63
            u131.status.TextColor3 = v5
        end

        return
    end

    v7[v6] = v1.n
    u137 = nil
    u138 = ""
    u139 = false

    if u131.status then
        u131.status.Text = u138
        v4 = u139 and u83 or u63
        u131.status.TextColor3 = v4
    end
end

local function add(a1, a2, a3)
    -- Line: 245
    -- upvalues: addHull (val), u136 (ref), u138 (ref), u139 (ref), u131 (ref), u83 (val), u63 (val), addPart (val)
    -- upvalues: u141 (ref)
    if a1.c ~= "h" then
        addPart(a1, a2, a3)
    elseif addHull(a2 or u136, a1) then
        u138 = ""
        u139 = false

        if u131.status then
            u131.status.Text = u138
            local v1 = u139 and u83 or u63
            u131.status.TextColor3 = v1
        end
    end

    u141()
end

local function matches(a1) -- Line: 259; upvalues: u133 (ref), u134 (ref)
    local t_2
    local v1 = u133
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in v1, v2, v3 do
        if j.kind == "nation" and v4.na ~= j.value then
            return false
        end

        if j.kind == "era" and v4.e ~= j.value then
            return false
        end

        if j.kind == "rarity" and v4.r ~= j.value then
            return false
        end

        if j.kind == "tier" then
            if not (v4.t < j.value[1]) then
                t_2 = v4.t

                if not (j.value[2] < t_2) then
                    if j.kind ~= "td" then
                        continue
                    end

                    if v4.c == "h" and v4.td then
                        continue
                    end

                    return false
                end
            end

            return false
        end

        if j.kind == "td" then
            if v4.c == "h" and v4.td then
                continue
            end

            return false
        end
    end

    if u134 ~= "" then
        v1 = string.lower((("%* %* %* %* %* %* t%*"):format(v4.d, v4.n, v4.na, v4.e, v4.r, v4.dl or "", v4.t)))

        for k in string.gmatch(string.lower(u134), "%S+") do
            if not string.find(v1, k, 1, true) then
                return false
            end
        end
    end

    return true
end

local function results(a1) -- Line: 284; upvalues: u132 (ref), matches (val)
    local v1 = {}

    for i, j in u132.cat[a1] do
        if matches(j) then
            table.insert(v1, j)
        end
    end

    return v1
end

local function setChip(a1, a2, a3) -- Line: 294; upvalues: u133 (ref)
    for i = #u133, 1, -1 do
        if u133[i].kind == a1 then
            table.remove(u133, i)
        end
    end

    table.insert(
        u133,
        {kind = a1, value = a2, label = a3}
    )
end

local function chipFromText(a1) -- Line: 304; upvalues: setChip (val), u132 (ref)
    local v1, v2, v3
    local v4 = string.lower(((a1:gsub("^%s+", "")):gsub("%s+$", "")))

    if v4 == "" then
        return false
    end

    local v5, v6 = string.match(v4, "^t(%d+)%s*to%s*t?(%d+)$")
    local v7 = v5 or string.match(v4, "^t(%d+)$")
    v5 = v7

    if v5 then
        v7 = tonumber(v5)
        v6 = tonumber(v6 or v5)
        v5 = v7

        setChip(
            "tier",
            {math.min(v5, v6), (math.max(v5, v6))},
            not (v5 ~= v6) and ("T%*"):format(v5) or ("T%* TO T%*"):format(math.min(v5, v6), (math.max(v5, v6)))
        )

        return true
    end

    if v4 == "td" then
        setChip("td", true, "TD")
        return true
    end

    v7 = {"h", "t", "g"}
    local v8 = nil
    local v9 = nil

    for i, j in v7, v8, v9 do
        v3 = u132.cat[j]
        v1 = nil
        v2 = nil

        for k, n in v3, v1, v2 do
            if n.na ~= "" and string.lower(n.na) == v4 then
                setChip("nation", n.na, (("NATION %*"):format((string.upper(n.na)))))
                return true
            end

            if n.e ~= "" and string.lower(n.e) == v4 then
                setChip("era", n.e, (("ERA %*"):format((string.upper(n.e)))))
                return true
            end

            if n.r ~= "" and string.lower(n.r) == v4 then
                setChip("rarity", n.r, string.upper(n.r))
                return true
            end
        end
    end

    return false
end

local function suggestions()
    -- Line: 339
    -- upvalues: u133 (ref), results (val), u135 (ref), u132 (ref), u136 (ref), info (val)
    local u0 = {}

    for i, j in u133 do
        u0[j.kind] = true
    end

    local u11 = {}
    local u14 = results(u135)

    local function top(a1, a2, a3, a4) -- Line: 346; upvalues: u0 (val), u14 (val), u11 (val)
        local v1

        if u0[a2] then
            return
        end

        local u6 = {}

        for i, j in u14 do
            v1 = j[a1]

            if v1 ~= "" then
                u6[v1] = (u6[v1] or 0) + 1
            end
        end

        local v2 = {}

        for k in u6 do
            table.insert(v2, k)
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 361; upvalues: u6 (val)
                local v1 = u6[a1]
                return u6[a2] < v1
            end
        )

        for n = 1, (math.min(a3, #v2)) do
            table.insert(
                u11,
                {
                    kind = a2,
                    value = v2[n],
                    label = v2[n],
                    chip = ("%* %*"):format(a4, (string.upper(v2[n]))),
                }
            )
        end
    end

    top("na", "nation", 4, "NATION")
    top("e", "era", 2, "ERA")

    if not u0.tier then
        local tier
        local v1 = nil
        local v2 = nil

        for k, n in u132.teams[u136].vehicles do
            tier = info(n).tier

            if tier and tier > 0 then
                v1 = math.min(v1 or tier, tier)
                v2 = math.max(v2 or tier, tier)
            end
        end

        if v1 then
            local v3 = not (v1 ~= v2) and ("T%*"):format(v1) or ("T%* to T%*"):format(v1, v2)
            table.insert(
                u11,
                {kind = "tier", value = {v1, v2}, label = v3, chip = string.upper(v3)}
            )
        end
    end

    if u135 == "h" and not u0.td then
        table.insert(
            u11,
            {kind = "td", value = true, label = "TD", chip = "TD"}
        )
    end

    return u11
end

local function close() -- Line: 391; upvalues: u131 (ref), u130 (ref), u132 (ref), u140 (ref), u137 (ref)
    if u131.fitConn then
        u131.fitConn:Disconnect()
    end

    if u130 then
        u130:Destroy()
    end

    u130 = nil
    u131 = {}
    u132 = nil
    u140 = nil
    u137 = nil
end

local function cardFor(a1, a2)
    -- Line: 401
    -- upvalues: u53 (val), u89 (val), label (val), u34 (val), u88 (val), u38 (val), u63 (val), u140 (ref)
    -- upvalues: UserInputService (val), GuiService (val), ReplicatedStorage (val)
    local v1 = {
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Name = a2.n,
        BackgroundColor3 = u53,
        Size = UDim2.fromOffset(159, 112),
    }
    local u12 = Instance.new("Frame")

    for i2, j in v1 do
        u12[i2] = j
    end

    u12.Parent = a1
    local v2 = {Name = "Rarity", BorderSizePixel = 0}
    local Common = u89[a2.r] or u89.Common
    v2.BackgroundColor3 = Common
    v2.Size = UDim2.fromScale(1, 1)
    v1 = Instance.new("Frame")
    local v3 = v2

    for k, n in v3 do
        v1[k] = n
    end

    v1.Parent = u12
    v2 = {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.45, 0.88),
            (NumberSequenceKeypoint.new(1, 0.45)),
        }),
    }
    local UIGradient = Instance.new("UIGradient")

    for m, i5 in v2 do
        UIGradient[m] = i5
    end

    UIGradient.Parent = v1
    v2 = {
        Name = "Thumb",
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        Size = UDim2.new(1, 0, 0, 64),
    }
    local i = a2.i

    if type(i) ~= "string" then
        v3 = ""
    elseif i ~= "" then
        v1 = tonumber(i) or tonumber((string.match(i, "^rbxassetid://(%d+)$")))
        v3 = if not v1 then i else ("rbxthumb://type=Asset&id=%*&w=150&h=150"):format(v1)
    else
        v3 = ""
    end

    v2.Image = v3
    v2.ScaleType = Enum.ScaleType.Fit
    local ImageLabel = Instance.new("ImageLabel")

    for i6, i7 in v2 do
        ImageLabel[i6] = i7
    end

    ImageLabel.Parent = u12
    label(
        u12,
        a2.d,
        u34,
        12,
        u88,
        {
            ZIndex = 2,
            Position = UDim2.fromOffset(8, 70),
            Size = UDim2.new(1, -16, 0, 16),
        }
    )

    v2 = label(
        u12,
        "",
        u38,
        11,
        u63,
        {
            RichText = true,
            ZIndex = 2,
            Position = UDim2.fromOffset(8, 88),
            Size = UDim2.new(1, -16, 0, 14),
        }
    )
    v3 = if not a2.td then if not a2.w then "" else "  WS" else "  TD"
    v2.Text = ("<font color=\"#ffc85a\">T%*</font>  <i>%*%*</i>"):format(a2.t, not (a2.na == "") and a2.na or a2.e, v3)
    local v4 = {
        Name = "Hit",
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 5,
        Size = UDim2.fromScale(1, 1),
    }
    v3 = Instance.new("TextButton")

    for i8, i9 in v4 do
        v3[i8] = i9
    end

    v3.Parent = u12
    v3.InputBegan:Connect(function(a1)
        -- Line: 455
        -- upvalues: u140 (upval), a2 (val), UserInputService (upval), GuiService (upval), u12 (val)
        if a1.UserInputType == Enum.UserInputType.MouseButton1
            or a1.UserInputType == Enum.UserInputType.Touch then
            u140 = {
                entry = a2,
                start = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset(),
                card = u12,
            }
        end
    end)

    v3.MouseEnter:Connect(function() -- Line: 460; upvalues: u12 (val), u53 (upval), ReplicatedStorage (upval)
        local v1 = u53
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        u12.BackgroundColor3 = v1:Lerp(THEME and THEME:IsA("Color3Value") and THEME.Value or Color3.fromRGB(189, 203, 255), 0.2)
    end)

    v3.MouseLeave:Connect(function() -- Line: 463; upvalues: u12 (val), u53 (upval)
        u12.BackgroundColor3 = u53
    end)

    return u12
end

local function slotChip(a1, a2, a3, a4, a5)
    -- Line: 469
    -- upvalues: u34 (val), u137 (ref), ReplicatedStorage (val), u68 (val), u135 (ref), u121 (val), u132 (ref)
    -- upvalues: u138 (ref), u139 (ref), u131 (ref), u83 (val), u63 (val), u141 (ref)
    local Value
    local v1 = {
        BackgroundTransparency = 1,
        TextSize = 9,
        Name = "Add" .. a3,
        LayoutOrder = a5,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 16),
        FontFace = u34,
    }

    if not u137 or u137.team ~= a2 or u137.index ~= a4 or u137.part ~= a3 then
        Value = u68
    else
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        Value = THEME and THEME:IsA("Color3Value") and THEME.Value
            or Color3.fromRGB(189, 203, 255)
            or u68
    end

    v1.TextColor3 = Value
    v1.Text = ("ADD %*"):format((string.upper(a3)))
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)}
    local UIPadding = Instance.new("UIPadding")

    for k, n in v1 do
        UIPadding[k] = n
    end

    UIPadding.Parent = v2
    local v3 = {
        Thickness = 1,
        Color = v2.TextColor3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    local v4 = Instance.new("UIStroke")

    for m, i5 in v3 do
        v4[m] = i5
    end

    v4.Parent = v2
    v2.Activated:Connect(function()
        -- Line: 483
        -- upvalues: u137 (upval), a2 (val), a4 (val), a3 (val), u135 (upval), u121 (upval), u132 (upval), u138 (upval)
        -- upvalues: u139 (upval), u131 (upval), u83 (upval), u63 (upval), u141 (upval)
        u137 = {team = a2, index = a4, part = a3}
        u135 = u121[a3]
        u138 = ("Pick a %* for %*"):format(a3, u132.teams[a2].vehicles[a4].hull) or ""
        u139 = false

        if u131.status then
            u131.status.Text = u138
            local v1 = u139 and u83 or u63
            u131.status.TextColor3 = v1
        end

        u141()
    end)

    return v2
end

local function vehicleRow(a1, a2, a3, a4)
    -- Line: 492
    -- upvalues: info (val), u53 (val), label (val), u34 (val), u83 (val), u73 (val), u88 (val), u43 (val), u63 (val)
    -- upvalues: slotChip (val), button (val), u132 (ref), u137 (ref), u141 (ref)
    local v1 = info(a4)
    local v2 = {
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Name = ("vehicle%*"):format(a3),
        LayoutOrder = a3,
        BackgroundColor3 = u53,
        Size = UDim2.new(1, 0, 0, 46),
    }
    local v3 = Instance.new("Frame")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = a1
    label(
        v3,
        if not v1.broken then ("T%*"):format(v1.tier) else "?",
        u34,
        11,
        v1.broken and u83 or u73,
        {Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0, 28, 1, 0)}
    )

    label(
        v3,
        a4.hull,
        u34,
        12,
        v1.broken and u83 or u88,
        {Position = UDim2.fromOffset(40, 6), Size = UDim2.new(1, -76, 0, 16)}
    )

    local v4 = {
        Name = "Parts",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(40, 24),
        Size = UDim2.new(1, -76, 0, 16),
    }
    local u132_2 = Instance.new("Frame")

    for k, n in v4 do
        u132_2[k] = n
    end

    u132_2.Parent = v3
    v4 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for m, i5 in v4 do
        UIListLayout[m] = i5
    end

    UIListLayout.Parent = u132_2

    local function part(a1, a2) -- Line: 525; upvalues: label (upval), u132_2 (val), u43 (upval), u63 (upval)
        local v1 = label(
            u132_2,
            a1,
            u43,
            11,
            u63,
            {
                LayoutOrder = a2,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 16),
            }
        )
        v1.TextTruncate = Enum.TextTruncate.None
    end

    if v1.broken then
        part("Not in the module list", 1)
    elseif not v1.air then
        if not v1.needTurret then
            part(v1.turretLabel, 1)
        else
            slotChip(u132_2, a2, "turret", a3, 1)
        end

        if not v1.needGun then
            part(v1.gunLabel, 2)
        else
            slotChip(u132_2, a2, "gun", a3, 2)
        end
    end

    ;(button(
        v3,
        "X",
        20,
        20,
        nil,
        {
            TextSize = 10,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            TextColor3 = u63,
        }
    )).Activated:Connect(function()
        -- Line: 551
        -- upvalues: u132 (upval), a2 (val), a3 (val), u137 (upval), u141 (upval)
        table.remove(u132.teams[a2].vehicles, a3)

        if u137 and u137.team == a2 then
            u137 = nil
        end

        u141()
    end)

    return v3
end

local function build()
    -- Line: 561
    -- upvalues: u130 (ref), u30 (val), u48 (val), u131 (ref), u88 (val), label (val), u34 (val), u43 (val), u63 (val)
    -- upvalues: button (val), ReplicatedStorage (val), close (val), u53 (val), u68 (val), u134 (ref), u141 (ref)
    -- upvalues: chipFromText (val), u135 (ref), results (val), u136 (ref), u132 (ref), u138 (ref), u139 (ref)
    -- upvalues: u83 (val), addHull (val), info (val), EventPools (val), u140 (ref), u137 (ref)
    local THEME_2, UIListLayout_3, UIPadding, edgeFade, v1, v2, v3, v4, v5, v6
    local v7 = {
        Name = "EventPools",
        DisplayOrder = 100,
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v8 = Instance.new("ScreenGui")

    for i, j in v7 do
        v8[i] = j
    end

    v8.Parent = u30
    u130 = v8
    v7 = {
        Name = "Window",
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(1400, 780),
        BackgroundColor3 = u48,
    }
    local v9 = u130
    v8 = Instance.new("Frame")

    for k, n in v7 do
        v8[k] = n
    end

    v8.Parent = v9
    u131.win = v8
    local u55 = Instance.new("UIScale")

    for m, i5 in {} do
        u55[m] = i5
    end

    u55.Parent = v8
    u131.scale = u55

    local function fit() -- Line: 584; upvalues: u55 (val)
        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
            or Vector2.new(1920, 1080)
        u55.Scale = math.min(ViewportSize.Y * 0.92 / 780, ViewportSize.X * 0.95 / 1400, 1.4)
    end

    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
    u55.Scale = math.min(ViewportSize.Y * 0.92 / 780, ViewportSize.X * 0.95 / 1400, 1.4)

    if workspace.CurrentCamera then
        u131.fitConn = (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)
    end

    local v10 = {Name = "Edge", BackgroundTransparency = 1, ZIndex = 20, Size = UDim2.fromScale(1, 1)}
    v9 = Instance.new("Frame")

    for i6, i7 in v10 do
        v9[i6] = i7
    end

    v9.Parent = v8
    u131.edgeFade = {}
    v10 = {
        {"Top", UDim2.new(1, 0, 0, 3), (UDim2.new())},
        {"Bottom", UDim2.new(1, 0, 0, 3), (UDim2.new(0, 0, 1, -3))},
    }
    local v11 = nil
    local v12 = nil

    for i8, i9 in v10, v11, v12 do
        v6 = {
            BorderSizePixel = 0,
            ZIndex = 20,
            Name = i9[1],
            BackgroundColor3 = u88,
            Size = i9[2],
            Position = i9[3],
        }
        v5 = Instance.new("Frame")

        for i10, i11 in v6 do
            v5[i10] = i11
        end

        v5.Parent = v9
        edgeFade = u131.edgeFade
        v1 = Instance.new("UIGradient")

        for i12, i13 in {} do
            v1[i12] = i13
        end

        v1.Parent = v5
        table.insert(edgeFade, v1)
    end

    v10 = u131
    v12 = {Name = "Left", BorderSizePixel = 0, ZIndex = 20, Size = UDim2.new(0, 3, 1, 0)}
    v11 = Instance.new("Frame")

    for i14, i15 in v12 do
        v11[i14] = i15
    end

    v11.Parent = v9
    v10.edgeLeft = v11
    v10 = {
        Name = "Top",
        BorderSizePixel = 0,
        BackgroundColor3 = u88,
        Size = UDim2.new(1, 0, 0, 52),
    }
    v9 = Instance.new("Frame")

    for i16, i17 in v10 do
        v9[i16] = i17
    end

    v9.Parent = v8
    v10 = u131
    v12 = {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.72),
            NumberSequenceKeypoint.new(0.6, 1),
            (NumberSequenceKeypoint.new(1, 1)),
        }),
    }
    v11 = Instance.new("UIGradient")

    for i18, i19 in v12 do
        v11[i18] = i19
    end

    v11.Parent = v9
    v10.wash = v11
    u131.top = v9
    u131.title = label(
        v9,
        "",
        u34,
        18,
        u88,
        {Position = UDim2.fromOffset(14, 0), Size = UDim2.new(0, 300, 1, 0)}
    )
    u131.status = label(
        v9,
        "",
        u43,
        12,
        u63,
        {Position = UDim2.fromOffset(320, 0), Size = UDim2.new(1, -600, 1, 0)}
    )
    v11 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.fromOffset(260, 28),
    }
    v10 = Instance.new("Frame")

    for i20, i21 in v11 do
        v10[i20] = i21
    end

    v10.Parent = v9
    v11 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v9 = Instance.new("UIListLayout")

    for i22, i23 in v11 do
        v9[i22] = i23
    end

    v9.Parent = v10
    v11 = button(
        v10,
        "CANCEL",
        80,
        28,
        nil,
        {LayoutOrder = 1}
    )
    v12 = u131
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    v12.save = button(
        v10,
        "SAVE",
        70,
        28,
        THEME and THEME:IsA("Color3Value") and THEME.Value or Color3.fromRGB(189, 203, 255),
        {LayoutOrder = 2}
    )
    v12 = button(
        v10,
        "X",
        28,
        28,
        nil,
        {LayoutOrder = 3}
    )

    v11.Activated:Connect(close)
    v12.Activated:Connect(close)

    local v13 = {
        Name = "Search",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 58),
        Size = UDim2.new(0, 660, 1, -72),
    }
    v12 = Instance.new("Frame")

    for i24, i25 in v13 do
        v12[i24] = i25
    end

    v12.Parent = v8
    v13 = {
        Name = "Box",
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        BackgroundColor3 = u53,
        Size = UDim2.new(1, 0, 0, 36),
    }
    v11 = Instance.new("Frame")

    for i26, i27 in v13 do
        v11[i26] = i27
    end

    v11.Parent = v12
    v13 = {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}
    v10 = Instance.new("UIPadding")

    for i28, i29 in v13 do
        v10[i28] = i29
    end

    v10.Parent = v11
    v13 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for i30, i31 in v13 do
        UIListLayout[i30] = i31
    end

    UIListLayout.Parent = v11
    u131.chips = v11
    v13 = u131
    v5 = {
        Name = "Input",
        LayoutOrder = 100,
        BackgroundTransparency = 1,
        TextSize = 12,
        PlaceholderText = "Name nation era tier rarity",
        ClearTextOnFocus = false,
        Text = "",
        Size = UDim2.new(1, 0, 0, 28),
        FontFace = u43,
        TextColor3 = u88,
        PlaceholderColor3 = u68,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v14 = Instance.new("TextBox")

    for i32, i33 in v5 do
        v14[i32] = i33
    end

    v14.Parent = v11
    v13.input = v14
    v13 = {FlexMode = Enum.UIFlexMode.Fill}
    local input = u131.input
    v11 = Instance.new("UIFlexItem")

    for i34, i35 in v13 do
        v11[i34] = i35
    end

    v11.Parent = input
    ;(u131.input:GetPropertyChangedSignal("Text")):Connect(function()
        -- Line: 673
        -- upvalues: u131 (upval), u134 (upval), u141 (upval)
        if u131.input.Text ~= u134 then
            u134 = u131.input.Text
            u141("cards")
        end
    end)

    u131.input.FocusLost:Connect(function(a1)
        -- Line: 679
        -- upvalues: chipFromText (upval), u131 (upval), u134 (upval), u141 (upval)
        if a1 and chipFromText(u131.input.Text) then
            u134 = ""
            u131.input.Text = ""

            u141()
        end
    end)

    v14 = {
        Name = "Tags",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 46),
        Size = UDim2.new(1, 0, 0, 22),
    }
    v13 = Instance.new("Frame")

    for i36, i37 in v14 do
        v13[i36] = i37
    end

    v13.Parent = v12
    v14 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    local UIListLayout_2 = Instance.new("UIListLayout")

    for i38, i39 in v14 do
        UIListLayout_2[i38] = i39
    end

    UIListLayout_2.Parent = v13
    u131.tags = v13
    v14 = {
        Name = "Tabs",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 78),
        Size = UDim2.new(1, 0, 0, 26),
    }
    v13 = Instance.new("Frame")

    for i40, i41 in v14 do
        v13[i40] = i41
    end

    v13.Parent = v12
    u131.tabs = {}

    for i42, i43 in {"h", "t", "g"} do
        v2 = button(
            v13,
            "",
            110,
            26,
            nil,
            {AutoButtonColor = false, Position = UDim2.fromOffset((i42 - 1) * 114, 0)}
        )
        v2.Activated:Connect(function() -- Line: 710; upvalues: u135 (upval), i43 (val), u141 (upval)
            u135 = i43
            u141()
        end)

        u131.tabs[i43] = v2
    end

    v14 = u131
    local v15 = {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0)}
    v14.addAll = button(v13, "", 170, 26, nil, v15)

    u131.addAll.Activated:Connect(function()
        -- Line: 717
        -- upvalues: u135 (upval), results (upval), u136 (upval), u132 (upval), u138 (upval), u139 (upval), u131 (upval)
        -- upvalues: u83 (upval), u63 (upval), addHull (upval), u141 (upval)
        local v1, v2, v3

        if u135 ~= "h" then
            return
        end

        local v4 = 0

        for i, j in results("h") do
            v2 = u136
            v3 = #u132.teams[v2].vehicles

            if (u132.max or 40) <= v3 then
                v1 = u136
                u138 = ("%* is full"):format(u132.teams[v1].name) or ""
                u139 = true

                if not u131.status then
                    break
                end

                u131.status.Text = u138
                v3 = u139 and u83 or u63
                u131.status.TextColor3 = v3
                break
            end

            addHull(u136, j)

            v4 = v4 + 1
        end

        u141()
    end)

    v14 = u131
    v6 = {
        Name = "Cards",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Position = UDim2.fromOffset(0, 114),
        Size = UDim2.new(1, 0, 1, -114),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
    }
    v5 = Instance.new("ScrollingFrame")
    v2 = nil

    for i44, i45 in v6, nil, v2 do
        v5[i44] = i45
    end

    v5.Parent = v12
    v14.grid = v5
    v14 = {
        CellSize = UDim2.fromOffset(159, 112),
        CellPadding = UDim2.fromOffset(8, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local grid = u131.grid
    v13 = Instance.new("UIGridLayout")
    local v16 = nil

    for i46, i47 in v14, v16 do
        v13[i46] = i47
    end

    v13.Parent = grid
    u131.teams = {}

    for i48 = 1, 2 do
        v16 = {
            AutoButtonColor = false,
            Text = "",
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0,
            Name = ("Team%*"):format(i48),
            BackgroundColor3 = u53,
            Position = UDim2.fromOffset((i48 - 1) * 356 + 688, 58),
            Size = UDim2.new(0, 342, 1, -72),
        }
        v12 = Instance.new("TextButton")

        for i49, i50 in v16 do
            v12[i49] = i50
        end

        v12.Parent = v8
        v12.Activated:Connect(function() -- Line: 764; upvalues: u136 (upval), i48 (val), u141 (upval)
            if u136 ~= i48 then
                u136 = i48
                u141()
            end
        end)

        THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
        v2 = {
            Thickness = 2,
            Color = THEME_2 and THEME_2:IsA("Color3Value") and THEME_2.Value
                or Color3.fromRGB(189, 203, 255),
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }
        v16 = Instance.new("UIStroke")

        for i51, i52 in v2 do
            v16[i51] = i52
        end

        v16.Parent = v12
        label(
            v12,
            ("TEAM %*"):format(i48),
            u43,
            10,
            u63,
            {Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(52, 28)}
        )

        v2 = {
            Name = "Name",
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            TextSize = 13,
            ClearTextOnFocus = false,
            Text = "",
            BackgroundColor3 = u53,
            Position = UDim2.fromOffset(62, 8),
            Size = UDim2.new(1, -214, 0, 28),
            FontFace = u34,
            TextColor3 = u88,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        local u875 = Instance.new("TextBox")

        for i53, i54 in v2 do
            u875[i53] = i54
        end

        u875.Parent = v12
        v2 = {PaddingLeft = UDim.new(0, 8)}
        UIPadding = Instance.new("UIPadding")

        for i55, i56 in v2 do
            UIPadding[i55] = i56
        end

        UIPadding.Parent = u875
        v3 = {
            Name = "Size",
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            TextSize = 13,
            PlaceholderText = "Any",
            ClearTextOnFocus = false,
            Text = "",
            BackgroundColor3 = u53,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -100, 0, 8),
            Size = UDim2.fromOffset(48, 28),
            FontFace = u34,
            TextColor3 = u88,
            PlaceholderColor3 = u63,
        }
        local u930 = Instance.new("TextBox")

        for i57, i58 in v3 do
            u930[i57] = i58
        end

        u930.Parent = v12
        u930.FocusLost:Connect(function()
            -- Line: 805
            -- upvalues: u930 (val), u132 (upval), i48 (val), u138 (upval), u139 (upval), u131 (upval), u83 (upval)
            -- upvalues: u63 (upval), u141 (upval)
            local v1
            local v2 = tonumber(u930.Text)

            if u930.Text:match("^%s*$") then
                v1 = u132.teams[i48]
                v1.size = nil
                u138 = ""
                u139 = false
            elseif not v2 or v2 < 1 then
                u138 = "Team sizes are 1 to 50"
                u139 = true
            elseif not (v2 > 50) then
                v1 = u132.teams[i48]
                v1.size = math.floor(v2)
                u138 = ""
                u139 = false
            else
                u138 = "Team sizes are 1 to 50"
                u139 = true
            end

            if u131.status then
                u131.status.Text = u138
                local v3 = u139 and u83 or u63
                u131.status.TextColor3 = v3
            end

            u141()
        end)

        u875.FocusLost:Connect(function()
            -- Line: 818
            -- upvalues: u875 (val), u138 (upval), u139 (upval), u131 (upval), u83 (upval), u63 (upval), u132 (upval)
            -- upvalues: i48 (val), u141 (upval)
            local v1 = (string.upper(u875.Text):gsub("^%s+", "")):gsub("%s+$", "")

            if v1 == "" then
                u138 = "Team names are 1 to 24 letters"
                u139 = true
            elseif not (#v1 > 24) then
                u132.teams[i48].name = v1
                u138 = ""
                u139 = false
            else
                u138 = "Team names are 1 to 24 letters"
                u139 = true
            end

            if u131.status then
                u131.status.Text = u138
                local v2 = u139 and u83 or u63
                u131.status.TextColor3 = v2
            end

            u141()
        end)

        v3 = label(
            v12,
            "",
            u43,
            11,
            u63,
            {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -8, 0, 8),
                Size = UDim2.fromOffset(86, 28),
                TextXAlignment = Enum.TextXAlignment.Right,
            }
        )
        v4 = {
            Name = "List",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            Position = UDim2.fromOffset(8, 44),
            Size = UDim2.new(1, -16, 1, -52),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
        }
        v15 = Instance.new("ScrollingFrame")

        for i59, i60 in v4 do
            v15[i59] = i60
        end

        v15.Parent = v12
        v4 = {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}
        UIListLayout_3 = Instance.new("UIListLayout")

        for i61, i62 in v4 do
            UIListLayout_3[i61] = i62
        end

        UIListLayout_3.Parent = v15
        u131.teams[i48] = {
            panel = v12,
            outline = v16,
            name = u875,
            size = u930,
            count = v3,
            list = v15,
        }
    end

    u131.save.Activated:Connect(function()
        -- Line: 851
        -- upvalues: u132 (upval), info (upval), u138 (upval), u139 (upval), u131 (upval), u83 (upval), u63 (upval)
        -- upvalues: EventPools (upval), u130 (upval), u140 (upval), u137 (upval)
        local v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in u132.teams, v3, v4 do
            for k, n in j.vehicles do
                v1 = info(n)

                if v1.broken then
                    u138 = ("%* is not in the module list"):format(n.hull) or ""
                    u139 = true

                    if u131.status then
                        u131.status.Text = u138
                        v2 = u139 and u83 or u63
                        u131.status.TextColor3 = v2
                    end

                    return
                end

                if v1.needTurret then
                    u138 = ("%* needs a turret"):format(n.hull) or ""
                    u139 = true

                    if u131.status then
                        u131.status.Text = u138
                        v2 = u139 and u83 or u63
                        u131.status.TextColor3 = v2
                    end

                    return
                end

                if v1.needGun then
                    u138 = ("%* needs a gun"):format(n.hull) or ""
                    u139 = true

                    if u131.status then
                        u131.status.Text = u138
                        v2 = u139 and u83 or u63
                        u131.status.TextColor3 = v2
                    end

                    return
                end
            end
        end

        u138 = "Saving"
        u139 = false

        if u131.status then
            u131.status.Text = u138
            v3 = u139 and u83 or u63
            u131.status.TextColor3 = v3
        end

        local success, err = pcall(EventPools.InvokeServer, EventPools, "save", u132.id, u132.teams)

        if not u130 then
            return
        end

        if success and type(err) == "table" and err.ok then
            if u131.fitConn then
                u131.fitConn:Disconnect()
            end

            if u130 then
                u130:Destroy()
            end

            u130 = nil
            u131 = {}
            u132 = nil
            u140 = nil
            u137 = nil

            return
        end

        u138 = success and not (type(err) ~= "table") and err.why or "Could not save" or ""
        u139 = true

        if u131.status then
            u131.status.Text = u138
            local v5 = u139 and u83 or u63
            u131.status.TextColor3 = v5
        end
    end)
end

local function clear(a1, a2) -- Line: 882
    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") and j ~= a2 then
            j:Destroy()
        end
    end
end

local u159 = 0

local function paintCards()
    -- Line: 892
    -- upvalues: clear (val), u131 (ref), results (val), u135 (ref), u159 (ref), cardFor (val), u120 (val), u53 (val)
    -- upvalues: ReplicatedStorage (val), u136 (ref), u138 (ref), u139 (ref), u83 (val), u63 (val)
    local THEME, THEME_2, UIStroke, Value_3, v1, v2, v3, v4
    clear(u131.grid)

    local u6 = results(u135)
    u159 = u159 + 1
    local u9 = u159
    local grid = u131.grid

    for i = 1, (math.min(#u6, 120)) do
        cardFor(grid, u6[i]).LayoutOrder = i
    end

    if #u6 > 120 then
        task.spawn(function() -- Line: 902; upvalues: u6 (val), u9 (val), u159 (upval), grid (val), cardFor (upval)
            local v1 = #u6

            for i = 121, v1 do
                if (i - 120) % 60 == 1 then
                    task.wait()

                    if u9 == u159 and grid and grid.Parent then
                        continue
                    end

                    return
                end

                cardFor(grid, u6[i]).LayoutOrder = i
            end
        end)
    end

    u131.grid.CanvasPosition = Vector2.zero
    local v5 = nil
    local v6 = nil

    for j, k in u131.tabs, v5, v6 do
        v3 = j == u135
        v1 = u120[j]
        v2 = #(results(j))
        k.Text = ("%* %*"):format(v1, v2)

        if not v3 then
            v4 = u53
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            v4 = u53:Lerp(THEME and THEME:IsA("Color3Value") and THEME.Value or Color3.fromRGB(189, 203, 255), 0.3)
                or u53
        end

        k.BackgroundColor3 = v4
        k.BackgroundTransparency = if not v3 then 0.15 else 0
        UIStroke = k:FindFirstChildOfClass("UIStroke")

        if not UIStroke then
            THEME_2 = ReplicatedStorage:FindFirstChild("THEME")
            v1 = {
                Thickness = 2,
                Color = THEME_2 and THEME_2:IsA("Color3Value") and THEME_2.Value
                    or Color3.fromRGB(189, 203, 255),
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }
            UIStroke = Instance.new("UIStroke")

            for n, m in v1 do
                UIStroke[n] = m
            end

            UIStroke.Parent = k
        end

        UIStroke.Enabled = v3
        v3 = ReplicatedStorage:FindFirstChild("THEME")
        Value_3 = v3 and v3:IsA("Color3Value") and v3.Value or Color3.fromRGB(189, 203, 255)
        UIStroke.Color = Value_3
    end

    u131.addAll.Visible = u135 == "h"
    local v7 = u136
    u131.addAll.Text = ("ADD ALL TO TEAM %*"):format(v7)

    if u138:match("^Showing") then
        u138 = ""
        u139 = false

        if u131.status then
            u131.status.Text = u138
            v5 = u139 and u83 or u63
            u131.status.TextColor3 = v5
        end
    end
end

local function paintSearch()
    -- Line: 932
    -- upvalues: clear (val), u131 (ref), u133 (ref), ReplicatedStorage (val), label (val), u34 (val), u78 (val)
    -- upvalues: button (val), u53 (val), u141 (ref), u43 (val), u63 (val), suggestions (val), setChip (val)
    local THEME, UIListLayout, UIPadding, UIPadding_2, chips, v1, v2
    clear(u131.chips, u131.input)

    local v3 = nil
    local v4 = nil

    for i, j in u133, v3, v4 do
        v2 = {
            BorderSizePixel = 0,
            LayoutOrder = i,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 22),
        }
        THEME = ReplicatedStorage:FindFirstChild("THEME")
        v2.BackgroundColor3 = THEME and THEME:IsA("Color3Value") and THEME.Value
            or Color3.fromRGB(189, 203, 255)
        chips = u131.chips
        v1 = Instance.new("Frame")

        for k, n in v2 do
            v1[k] = n
        end

        v1.Parent = chips
        v2 = {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 4)}
        UIPadding_2 = Instance.new("UIPadding")

        for m, i5 in v2 do
            UIPadding_2[m] = i5
        end

        UIPadding_2.Parent = v1
        v2 = {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        UIListLayout = Instance.new("UIListLayout")

        for i6, i7 in v2 do
            UIListLayout[i6] = i7
        end

        UIListLayout.Parent = v1
        v2 = label(
            v1,
            j.label,
            u34,
            10,
            u78,
            {
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 22),
            }
        )
        v2.TextTruncate = Enum.TextTruncate.None
        v2 = button(
            v1,
            "X",
            16,
            16,
            nil,
            {LayoutOrder = 2, TextSize = 9, TextColor3 = u78}
        )
        v2.BackgroundColor3 = u53
        v2.BackgroundTransparency = 0.75

        v2.Activated:Connect(function() -- Line: 954; upvalues: u133 (upval), j (val), u141 (upval)
            table.remove(u133, table.find(u133, j))
            u141()
        end)
    end

    clear(u131.tags)

    local tags = u131.tags
    v2 = {LayoutOrder = 0, Size = UDim2.fromOffset(34, 22)}

    label(tags, "TAGS", u43, 10, u63, v2)

    for i8, i9 in suggestions() do
        v1 = button(
            u131.tags,
            i9.label,
            0,
            22,
            nil,
            {
                TextSize = 10,
                LayoutOrder = i8,
                AutomaticSize = Enum.AutomaticSize.X,
                TextColor3 = u63,
            }
        )
        v2 = {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}
        UIPadding = Instance.new("UIPadding")

        for i10, i11 in v2 do
            UIPadding[i10] = i11
        end

        UIPadding.Parent = v1
        v1.Activated:Connect(function() -- Line: 970; upvalues: setChip (upval), i9 (val), u141 (upval)
            setChip(i9.kind, i9.value, i9.chip)
            u141()
        end)
    end
end

local function paintTeams()
    -- Line: 977
    -- upvalues: ReplicatedStorage (val), u131 (ref), u132 (ref), u136 (ref), u53 (val), clear (val), vehicleRow (val)
    -- upvalues: u34 (val)
    local CanvasPosition, list, size, v1, v2, v3, v4, v5, v6
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)

    for i = 1, 2 do
        v2 = u131.teams[i]
        v3 = u132.teams[i]
        v4 = i == u136
        v2.outline.Enabled = v4
        v2.outline.Color = Value
        v5 = v4 and Value or u53
        v2.panel.BackgroundColor3 = v5
        v5 = if not v4 then 0.7 else 0.96
        v2.panel.BackgroundTransparency = v5

        if not v2.name:IsFocused() then
            v2.name.Text = v3.name
        end

        if not v2.size:IsFocused() then
            size = v2.size
            v5 = v3.size and tostring(v3.size) or ""
            size.Text = v5
        end

        v2.count.Text = ("%* vehicle%*"):format(#v3.vehicles, if #v3.vehicles ~= 1 then "s" else "")
        CanvasPosition = v2.list.CanvasPosition

        clear(v2.list)

        v6 = nil

        for j, k in v3.vehicles, v6 do
            vehicleRow(v2.list, i, j, k)
        end

        if v4 then
            v5 = {
                Name = "Drop",
                LayoutOrder = 10000,
                BackgroundTransparency = 1,
                TextSize = 10,
                Size = UDim2.new(1, 0, 0, 46),
                FontFace = u34,
                TextColor3 = Value,
            }
            v1 = #u132.teams[i].vehicles
            v5.Text = if not ((u132.max or 40) <= v1) then "DROP HERE" else "FULL"
            list = v2.list
            v3 = Instance.new("TextLabel")

            for n, m in v5 do
                v3[n] = m
            end

            v3.Parent = list
            v6 = {Thickness = 1, Color = Value, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
            v5 = Instance.new("UIStroke")

            for i5, i6 in v6 do
                v5[i5] = i6
            end

            v5.Parent = v3
        end

        v2.list.CanvasPosition = CanvasPosition
    end
end

function u141(a1)
    -- Line: 1017
    -- upvalues: u130 (ref), u132 (ref), ReplicatedStorage (val), u131 (ref), u48 (val), paintSearch (val)
    -- upvalues: paintTeams (val), paintCards (val)
    if u130 and u132 then
        local new, v1
        local THEME = ReplicatedStorage:FindFirstChild("THEME")
        local Value = THEME and THEME:IsA("Color3Value") and THEME.Value
            or Color3.fromRGB(189, 203, 255)
        u131.title.Text = string.upper(u132.name)

        for i, j in u131.edgeFade do
            new = ColorSequence.new
            v1 = {
                ColorSequenceKeypoint.new(0, Value),
                ColorSequenceKeypoint.new(0.3, Value),
                ColorSequenceKeypoint.new(0.7, u48),
                (ColorSequenceKeypoint.new(1, u48)),
            }
            j.Color = new(v1)
        end

        u131.edgeLeft.BackgroundColor3 = Value
        u131.top.BackgroundColor3 = Value
        u131.save.BackgroundColor3 = Value

        if a1 ~= "cards" then
            paintSearch()
            paintTeams()
        end

        paintCards()
    end
end

local function dropAt(a1, a2)
    -- Line: 1043
    -- upvalues: u131 (ref), addHull (val), u136 (ref), u138 (ref), u139 (ref), u83 (val), u63 (val), addPart (val)
    -- upvalues: u141 (ref)
    local AbsolutePosition, AbsolutePosition_2, AbsoluteSize, AbsoluteSize_2, panel, v1, v2, v3, v4, v5, v6
    local v7, v8 = a1, a2

    for i = 1, 2 do
        v4 = u131.teams[i]
        panel = v4.panel

        if not panel or not panel.Parent then
            v5 = false
        elseif panel.Visible then
            AbsolutePosition = panel.AbsolutePosition
            AbsoluteSize = panel.AbsoluteSize
            v5 = false

            if AbsolutePosition.X <= v7.X then
                v5 = false

                if v7.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v5 = false

                    if AbsolutePosition.Y <= v7.Y then
                        v5 = v7.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                    end
                end
            end
        else
            v5 = false
        end

        if v5 then
            if v8.c == "h" then
                if v8.c ~= "h" then
                    addPart(v8, i, nil)
                elseif addHull(i or u136, v8) then
                    u138 = ""
                    u139 = false

                    if u131.status then
                        u131.status.Text = u138
                        v6 = u139 and u83 or u63
                        u131.status.TextColor3 = v6
                    end
                end

                u141()

                return
            end

            for j, k in v4.list:GetChildren() do
                v1 = tonumber((k.Name:match("^vehicle(%d+)$")))

                if v1 then
                    if not k or not k.Parent then
                        v2 = false
                    elseif k.Visible then
                        AbsolutePosition_2 = k.AbsolutePosition
                        AbsoluteSize_2 = k.AbsoluteSize
                        v2 = false

                        if AbsolutePosition_2.X <= v7.X then
                            v2 = false

                            if v7.X <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                                v2 = false

                                if AbsolutePosition_2.Y <= v7.Y then
                                    v2 = v7.Y <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                                end
                            end
                        end
                    else
                        v2 = false
                    end

                    if v2 then
                        if v8.c ~= "h" then
                            addPart(v8, i, v1)
                        elseif addHull(i or u136, v8) then
                            u138 = ""
                            u139 = false

                            if u131.status then
                                u131.status.Text = u138
                                v3 = u139 and u83 or u63
                                u131.status.TextColor3 = v3
                            end
                        end

                        u141()

                        return
                    end
                end
            end

            u136 = i

            if v8.c ~= "h" then
                addPart(v8, nil, nil)
            elseif addHull(u136, v8) then
                u138 = ""
                u139 = false

                if u131.status then
                    u131.status.Text = u138
                    v6 = u139 and u83 or u63
                    u131.status.TextColor3 = v6
                end
            end

            u141()

            return
        end
    end
end

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 1067
    -- upvalues: u140 (ref), u130 (ref), UserInputService (val), GuiService (val), ReplicatedStorage (val), u131 (ref)
    if u140 and u130 then
        if a1.UserInputType ~= Enum.UserInputType.MouseMovement
            and a1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local v1 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()

        if not u140.ghost then
            if (v1 - u140.start).Magnitude < 6 then
                return
            end

            local v2 = u140.card:Clone()
            local Hit = v2:FindFirstChild("Hit")

            if Hit then
                Hit:Destroy()
            end

            v2.Name = "Ghost"
            v2.AnchorPoint = Vector2.new(0.5, 0.5)
            v2.Rotation = -3
            v2.ZIndex = 50

            for i, j in v2:GetDescendants() do
                if j:IsA("GuiObject") then
                    j.ZIndex = j.ZIndex + 50
                end
            end

            local v3 = ReplicatedStorage:FindFirstChild("THEME")
            local Value = v3 and v3:IsA("Color3Value") and v3.Value
                or Color3.fromRGB(189, 203, 255)
            local v4 = {Thickness = 2, Color = Value, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
            local v5 = Instance.new("UIStroke")

            for k, n in v4 do
                v5[k] = n
            end

            v5.Parent = v2
            local v6 = {Scale = u131.scale.Scale}
            local UIScale = Instance.new("UIScale")

            for m, i5 in v6 do
                UIScale[m] = i5
            end

            UIScale.Parent = v2
            v2.Parent = u130
            u140.ghost = v2
            u140.card.BackgroundTransparency = 0.7
        end

        u140.ghost.Position = UDim2.fromOffset(v1.X - u130.AbsolutePosition.X, v1.Y - u130.AbsolutePosition.Y)
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 1102
    -- upvalues: u140 (ref), u130 (ref), dropAt (val), UserInputService (val), GuiService (val), addHull (val)
    -- upvalues: u136 (ref), u138 (ref), u139 (ref), u131 (ref), u83 (val), u63 (val), addPart (val), u141 (ref)
    if not u140 then
        return
    end

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1
        and a1.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local v1 = u140
    u140 = nil

    if not u130 then
        return
    end

    if v1.ghost then
        v1.ghost:Destroy()

        if v1.card.Parent then
            v1.card.BackgroundTransparency = 0.15
        end

        dropAt((UserInputService:GetMouseLocation()) - GuiService:GetGuiInset(), v1.entry)

        return
    end

    local entry = v1.entry

    if entry.c ~= "h" then
        addPart(entry, nil, nil)
    elseif addHull(u136, entry) then
        u138 = ""
        u139 = false

        if u131.status then
            u131.status.Text = u138
            local v2 = u139 and u83 or u63
            u131.status.TextColor3 = v2
        end
    end

    u141()
end)

local u175 = false
local _shared = shared

function _shared.openEventPools(a1)
    -- Line: 1129
    -- upvalues: u175 (ref), EventPools (val), u131 (ref), u130 (ref), u132 (ref), u140 (ref), u137 (ref), u133 (ref)
    -- upvalues: u134 (ref), u135 (ref), u136 (ref), u138 (ref), u139 (ref), build (val), u141 (ref)
    if u175 then
        return
    end

    u175 = true
    local success, err = pcall(EventPools.InvokeServer, EventPools, "open", a1)
    u175 = false

    if success and type(err) == "table" and err.ok then
        local v1

        if u131.fitConn then
            u131.fitConn:Disconnect()
        end

        if u130 then
            u130:Destroy()
        end

        u130 = nil
        u131 = {}
        u132 = nil
        u140 = nil
        u137 = nil
        u132 = {
            id = a1,
            name = err.name or a1,
            max = err.max or 40,
            teams = err.teams,
            cat = {h = {}, t = {}, g = {}},
            by = {h = {}, t = {}, g = {}},
        }

        for i, j in err.catalogue or {} do
            if u132.cat[j.c] then
                table.insert(u132.cat[j.c], j)

                v1 = u132.by[j.c]
                v1[j.n] = j
            end
        end

        u133 = {}
        u134 = ""
        u135 = "h"
        u136 = 1
        u137 = nil
        u138 = ""
        u139 = false

        build()
        u141()

        return
    end

    warn((("[EventPools] couldn't open %*: %*"):format(tostring(a1), success and type(err) == "table" and tostring(err.why) or tostring(err))))
end