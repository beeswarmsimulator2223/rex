-- Script path: game:GetService("TextChatService").ChatColorHandler
-- Decompile time: 6.58 ms

local LocalPlayer = game.Players.LocalPlayer
local TextChatService = game:GetService("TextChatService")
local u12 = Color3.fromRGB(220, 140, 0)
local u17 = Color3.fromRGB(255, 255, 255)

local function colorDistance(a1, a2) -- Line: 8
    return (math.abs(a1.R - a2.R)) + math.abs(a1.G - a2.G)
        + math.abs(a1.B - a2.B)
end

local function getSelfColor() -- Line: 12; upvalues: u12 (val), u17 (val)
    local allycolor = _G.allycolor
    local v1 = (math.abs(u12.R - allycolor.R))
        + math.abs(u12.G - allycolor.G)
        + math.abs(u12.B - allycolor.B)
    local enemycolor = _G.enemycolor
    local v2 = (math.abs(u12.R - enemycolor.R))
        + math.abs(u12.G - enemycolor.G)
        + (math.abs(u12.B - enemycolor.B))

    if not (v1 < 0.15) and not (v2 < 0.15) then
        return u12
    end

    return u17
end

function TextChatService.OnIncomingMessage(a1) -- Line: 21; upvalues: LocalPlayer (val), u12 (val), u17 (val)
    local v1, v2

    if not a1.TextSource then
        return
    end

    local v3 = game.Players:FindFirstChild(a1.TextSource.Name)

    if not v3 then
        return
    end

    local v4 = Instance.new("TextChatMessageProperties")
    local Attribute = v3:GetAttribute("tag")
    local Attribute_2 = v3:GetAttribute("zonky") and not v3:GetAttribute("plaintag")

    if not Attribute then
        v1 = ""
    else
        local format = string.format
        v1 = format("<b><font color=\"rgb(%s)\">[%s]</font></b> ", if not Attribute_2 then "175, 175, 175" else "255, 75, 75", Attribute)
            or ""
    end

    if v3 ~= LocalPlayer then
        v2 = if v3.Team ~= LocalPlayer.Team then
            "#" .. _G.enemycolor:ToHex()
        else
            "#" .. _G.allycolor:ToHex()
    else
        local allycolor = _G.allycolor
        local v5 = (math.abs(u12.R - allycolor.R))
            + math.abs(u12.G - allycolor.G)
            + math.abs(u12.B - allycolor.B)
        local enemycolor = _G.enemycolor
        local v6 = (math.abs(u12.R - enemycolor.R))
            + math.abs(u12.G - enemycolor.G)
            + (math.abs(u12.B - enemycolor.B))
        v2 = "#" .. (if v5 < 0.15 then u17 else if not (v6 < 0.15) then u12 else u17):ToHex()
    end

    v4.PrefixText = v1 .. string.format("<font color='%s'><b>%s:</b></font>", v2, v3.DisplayName)

    return v4
end