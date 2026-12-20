-- Script path: game:GetService("StarterGui").GameGui.detail
-- Decompile time: 13.94 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local extra = Parent:WaitForChild("extra")
local goal = extra:WaitForChild("goal")

extra:WaitForChild("info")

local progress = Parent:WaitForChild("progress")
local totalwaves = extra:WaitForChild("totalwaves")
local info_2 = progress:WaitForChild("info")
local f = progress:WaitForChild("f")
local fwl = progress:WaitForChild("fwl")
local UIGradient = f:WaitForChild("line"):WaitForChild("UIGradient")
local v1 = info_2:WaitForChild("respawns")
local wave = info_2:WaitForChild("wave")
local u71 = goal:WaitForChild("num")
local u76 = v1:WaitForChild("title")
local u81 = wave:WaitForChild("num")
local num = totalwaves:WaitForChild("num")
local u86 = {}
local v2 = Color3.fromRGB(109, 203, 84)
local v3 = Color3.fromRGB(145, 145, 145)
local v4 = Color3.fromRGB(234, 205, 38)
u86[1] = v2
u86[2] = v3
u86[3] = v4
u86[4] = Color3.fromRGB(234, 11, 11)
local u111 = Color3.fromRGB(67, 255, 67)
local u116 = Color3.fromRGB(200, 200, 200)
local u121 = Color3.fromRGB(255, 105, 180)
local u126 = f:WaitForChild("m1")
local u131 = f:WaitForChild("m2")
local m3 = f:WaitForChild("m3")
local u136 = {progress, extra}
u136[3] = Parent:WaitForChild("modifiers")

local function known() -- Line: 41
    local v1 = false

    if workspace:GetAttribute("wave") ~= nil then
        v1 = workspace:GetAttribute("wave_abs") ~= nil
    end

    return v1
end

local v5 = false

if workspace:GetAttribute("wave") ~= nil then
    v5 = workspace:GetAttribute("wave_abs") ~= nil
end

if not v5 then
    for k, v in pairs(u136) do
        v.Visible = false
    end

    task.spawn(function() -- Line: 48; upvalues: u136 (val)
        local v1

        repeat
            task.wait(0.25)

            v1 = false

            if workspace:GetAttribute("wave") ~= nil then
                v1 = workspace:GetAttribute("wave_abs") ~= nil
            end
        until v1

        for k, v in pairs(u136) do
            v.Visible = true
        end
    end)
end

function Format(a1) -- Line: 58
    return string.format("%01i", a1)
end

function convertToHMS(a1) -- Line: 62
    local v1 = (a1 - a1 % 60) / 60
    local v2 = a1 - v1 * 60
    local v3 = (v1 - v1 % 60) / 60
    v1 = v1 - v3 * 60
    local v4 = Format(v3)

    return (("%* %*m %*s"):format(v4 and tonumber(v4) and 0 < (tonumber(v4)) and ("%*h"):format(v4) or "", Format(v1), (Format(v2))))
end

function u2() -- Line: 74; upvalues: num (val)
    num.Text = ("TOTAL WAVES: <font color=\"rgb(189,203,255)\">%*/%*</font>"):format(workspace:GetAttribute("wave_abs"), (workspace:GetAttribute("waves_total")) or "?")
end

function u()
    -- Line: 80
    -- upvalues: u81 (val), u126 (val), u131 (val), m3 (val), u86 (val), u121 (val), u111 (val), u116 (val)
    -- upvalues: UIGradient (val), LocalPlayer (val), u76 (val), u71 (val), f (val), fwl (val)
    local v1, v2, v3

    if not workspace:GetAttribute("wave") or not workspace:GetAttribute("wave_abs") then
        repeat
            task.wait()
        until workspace:GetAttribute("wave") and workspace:GetAttribute("wave_abs")
    end

    local Attribute = workspace:GetAttribute("wave")
    local u327 = workspace:GetAttribute("wave_abs") or 0
    local u331 = workspace:GetAttribute("waves_total") or (1 / 0)
    u81.Text = Attribute
    local Attribute_2 = workspace:GetAttribute("free_wave")

    for k, v in pairs({u126, u131, m3}) do
        v1 = u327 - Attribute + k
        v2 = false

        if k == 3 then
            v2 = u331 <= u327 + (3 - Attribute)
        end

        v3 = Attribute_2 and v1 == Attribute_2

        if v2 then
            v.BackgroundColor3 = u86[4]
        elseif v3 then
            v.BackgroundColor3 = u121
        elseif Attribute == k then
            v.BackgroundColor3 = u111
        elseif k ~= 3 then
            v.BackgroundColor3 = u116
        else
            v.BackgroundColor3 = u86[3]
        end

        if v:FindFirstChild("dim") then
            v.dim.Visible = Attribute < k
        end
    end

    local function colorFor(a1)
        -- Line: 116
        -- upvalues: u327 (val), Attribute (val), u331 (val), Attribute_2 (val), u86 (upval), u121 (upval), u111 (upval)
        -- upvalues: u116 (upval)
        local v1 = u327 - Attribute + a1
        local v2 = false

        if a1 == 3 then
            v2 = u331 <= u327 + (3 - Attribute)
        end

        local v3 = Attribute_2 and v1 == Attribute_2

        if v2 then
            return u86[4]
        end

        if v3 then
            return u121
        end

        if Attribute == a1 then
            return u111
        end

        if a1 == 3 then
            return u86[3]
        end

        return u116
    end

    local new = ColorSequence.new
    local v4 = {}
    local new_2 = ColorSequenceKeypoint.new
    v2 = u327 - Attribute + 1
    local v5 = new_2(0, if not Attribute_2 or not (v2 == Attribute_2) then if Attribute ~= 1 then u116 else u111 else u121)
    local new_3 = ColorSequenceKeypoint.new
    v3 = u327 - Attribute + 2
    local v6 = new_3(0.5, if not Attribute_2 or not (v3 == Attribute_2) then if Attribute ~= 2 then u116 else u111 else u121)
    local new_4 = ColorSequenceKeypoint.new
    local v7 = u327 - Attribute + 3
    local v8 = u331 <= u327 + (3 - Attribute)
    local v9 = Attribute_2 and v7 == Attribute_2
    v3 = if not v8 then
        if not v9 then if Attribute ~= 3 then u86[3] else u111 else u121
    else
        u86[4]
    v4[1] = v5
    v4[2] = v6
    v4[3] = new_4(1, v3)
    UIGradient.Color = new(v4)
    local v10 = if workspace:GetAttribute("challenge") ~= "Challenge3" then 5 else 3
    u76.Text = ("RESPAWNS: <font color=\"rgb(%*)\">%*</font>"):format(if not (v10 <= LocalPlayer:GetAttribute("respawns")) then if (LocalPlayer:GetAttribute("respawns")) ~= math.floor((v10 + 1) / 2) then "255, 255, 255" else "255, 197, 96" else "255, 75, 39", v10 - (math.clamp(LocalPlayer:GetAttribute("respawns") or 0, 0, v10)))

    if u331 <= u327 then
        u71.Text = "VICTORY AFTER THIS WAVE"
        f.Visible = false
        fwl.Visible = true
    elseif u327 ~= u331 - 1 then
        if 3 - Attribute ~= 0 then
            v1 = if 3 - Attribute ~= 1 then "S" else ""
            v4 = ("NEW MODIFIERS AFTER %* MORE WAVE%*"):format(3 - Attribute, v1)
        else
            v4 = "NEW MODIFIERS AFTER THIS WAVE"
        end

        u71.Text = v4
    else
        u71.Text = "FINAL CHALLENGE NEXT"
    end

    if Attribute_2 then
        if u327 == Attribute_2 then
            u71.Text = "FREE WAVE"
        end

        if u327 == Attribute_2 - 1 then
            u71.Text = "FREE WAVE AFTER THIS WAVE"
        end
    end

    u2()
end

;(LocalPlayer:GetAttributeChangedSignal("respawns")):Connect(function()
    -- Line: 172
    -- upvalues: LocalPlayer (val), u76 (val)
    local v1 = if workspace:GetAttribute("challenge") ~= "Challenge3" then 5 else 3
    u76.Text = ("RESPAWNS: <font color=\"rgb(%*)\">%*</font>"):format(if not (v1 <= LocalPlayer:GetAttribute("respawns")) then if (LocalPlayer:GetAttribute("respawns")) ~= math.floor((v1 + 1) / 2) then "255, 255, 255" else "255, 197, 96" else "255, 75, 39", v1 - (math.clamp(LocalPlayer:GetAttribute("respawns") or 0, 0, v1)))
end)

;(workspace:GetAttributeChangedSignal("wave")):Connect(function() -- Line: 188
    u()
end)

;(workspace:GetAttributeChangedSignal("wave_abs")):Connect(function() -- Line: 192
    u2()
end)

;(workspace:GetAttributeChangedSignal("free_wave")):Connect(function() -- Line: 196
    u()
end)

ReplicatedStorage.set_base_time.OnClientEvent:Connect(function(a1) -- Line: 200
    workspace:SetAttribute("start_time", (tick()) - ((tonumber(a1)) or 0))
end)

while task.wait(0.5) do
    u()

    if workspace:GetAttribute("game_ready") and workspace:GetAttribute("start_time") then
        extra.timer.Text = convertToHMS(tick() - workspace:GetAttribute("start_time"))
    end
end