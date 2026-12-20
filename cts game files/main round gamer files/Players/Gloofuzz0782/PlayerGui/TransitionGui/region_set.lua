-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.TransitionGui.TextLabel.region_set
-- Decompile time: 5.29 ms

local LocalPlayer = game.Players.LocalPlayer
shared.clientCustomServer = false
local u11 = (require(game.ReplicatedStorage.RegionsMS)).getRegions()
shared.CustomServerClient = false
local Parent = script.Parent
local u16 = ""

local function serverUptime() -- Line: 9
    local Attribute = workspace:GetAttribute("server_start")

    if type(Attribute) == "number" and Attribute > 0 then
        return workspace:GetServerTimeNow() - Attribute
    end

    return workspace.DistributedGameTime
end

local function fmtUptime() -- Line: 16
    local Attribute = workspace:GetAttribute("server_start")
    local v1 = math.max(0, (math.floor(if type(Attribute) ~= "number" then workspace.DistributedGameTime else if not (Attribute > 0) then workspace.DistributedGameTime else workspace:GetServerTimeNow() - Attribute)))

    return string.format("UPTIME: %02d:%02d", math.floor(v1 / 3600), (math.floor(v1 % 3600 / 60)))
end

local function render() -- Line: 21; upvalues: Parent (val), u16 (ref)
    local Attribute = workspace:GetAttribute("server_start")
    local v1 = math.max(0, (math.floor(if type(Attribute) ~= "number" then workspace.DistributedGameTime else if not (Attribute > 0) then workspace.DistributedGameTime else workspace:GetServerTimeNow() - Attribute)))
    local v2 = string.format("UPTIME: %02d:%02d", math.floor(v1 / 3600), (math.floor(v1 % 3600 / 60)))

    Parent:SetAttribute("uptime", v2)
    Parent:SetAttribute("info", u16)

    local v3 = u16 ~= ""
        and v2 .. (if not Parent:GetAttribute("stack") then "  |  " else "\n") .. u16
        or v2
    Parent.Text = v3
end

;(Parent:GetAttributeChangedSignal("stack")):Connect(render)

task.spawn(function() -- Line: 29; upvalues: render (val)
    while script do
        if not script.Parent then
            break
        end

        render()
        task.wait(1)
    end
end)

game.ReplicatedStorage.serverid.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: u16 (ref), u11 (val), LocalPlayer (val), render (val)
    local v1 = "Tier " .. tostring(a4)
    u16 = string.sub(a1, 1, 8)
    shared.clientCustomServer = a3
    local Emoji = if typeof(a2) ~= "table" then "Waiting..." else u11[a2.countryCode].Emoji

    if not a3 then
        LocalPlayer.PlayerGui.SpawnGui.Commands.Visible = false
        local _next_3 = next
        local Children_5, Children_6 = LocalPlayer.PlayerGui.SpawnGui.Commands.custom:GetChildren()

        for k, v in _next_3, Children_5, Children_6 do
            if v:IsA("TextLabel") then
                v.Visible = false
            end
        end

        u16 = v1 .. ": " .. (string.sub(a1, 1, 8)) .. " " .. Emoji
    else
        shared.CustomServerClient = true
        LocalPlayer.PlayerGui.SpawnGui.Commands.Visible = true
        local _next = next
        local Children, Children_2 = LocalPlayer.PlayerGui.SpawnGui.Commands.normal:GetChildren()

        for k2, i in _next, Children, Children_2 do
            if i:IsA("TextLabel") then
                i.Visible = false
            end
        end

        local _next_2 = next
        local Children_3, Children_4 = LocalPlayer.PlayerGui.SpawnGui.Commands.custom:GetChildren()

        for k3, j in _next_2, Children_3, Children_4 do
            if j:IsA("TextLabel") then
                j.Visible = true
            end
        end

        u16 = "CUSTOM: " .. (string.sub(a1, 1, 8)) .. " " .. Emoji
    end

    render()
end)