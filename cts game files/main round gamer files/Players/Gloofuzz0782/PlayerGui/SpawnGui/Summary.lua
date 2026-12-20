-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.SpawnGui.Summary.Summary
-- Decompile time: 10.80 ms

local LocalPlayer = game.Players.LocalPlayer
local Parent = script.Parent

function comma_value(a1) -- Line: 4
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

local u6 = nil

function findmapbg() -- Line: 17; upvalues: u6 (ref), LocalPlayer (val)
    if u6 and u6.Parent then
        return u6
    end

    local spawn_room = workspace:FindFirstChild("spawn_room")
    u6 = LocalPlayer.PlayerGui:FindFirstChild("MapBG", true)
        or spawn_room and spawn_room:FindFirstChild("MapBG", true)

    return u6
end

shared.capsAdjust = 0

game.ReplicatedStorage.SummaryRE.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6)
    -- Line: 31
    -- upvalues: Parent (val)
    local v1

    if a4 == "Draw" then
        Parent.Header.TextColor3 = Color3.fromRGB(200, 200, 200)
        Parent.Header.Text = "Round Summary: Draw!"
    elseif a4 ~= true then
        Parent.Header.TextColor3 = Color3.fromRGB(255, 70, 70)
        Parent.Header.Text = "Round Summary: Defeat!"
    else
        Parent.Header.TextColor3 = Color3.fromRGB(17, 140, 79)
        Parent.Header.Text = "Round Summary: Victory!"
    end

    if Parent.Rewards:FindFirstChild("Cash2") then
        Parent.Rewards.Cash2:Destroy()
    end

    if Parent.Rewards:FindFirstChild("XP2") then
        Parent.Rewards.XP2:Destroy()
    end

    if Parent.Rewards:FindFirstChild("wb") then
        Parent.Rewards.wb:Destroy()
    end

    if _G.closesettings then
        _G.closesettings()
    end

    if not a5 then
        v1 = a5 or {}
        v1.maincurr = 0
        v1.xp = 0
    elseif a5.maincurr then
        v1 = a5
    else
        v1 = a5 or {}
        v1.maincurr = 0
        v1.xp = 0
    end

    Parent.Rewards.Cash.Text = ("+%* 💴"):format(if not workspace:GetAttribute("custom") then comma_value((math.floor(v1.maincurr + a6[1]))) else "0")
    Parent.Rewards.XP.Text = ("+%* XP"):format(if not workspace:GetAttribute("custom") then comma_value((math.floor(v1.xp + a6[2]))) else "0")

    wait(0.5)
end)

local u18 = {
    "slot1",
    "slot2",
    "slot3",
    "slot4",
    "slot5",
    "TextLabel",
    "GameOptions",
    "GameOptionsBG",
    "GraphicsOptions",
    "GraphicsOptionsBG",
    "Commands",
    "EntireBG",
}
;(game.ReplicatedStorage:WaitForChild("Intermission")).Changed:Connect(function(a1)
    -- Line: 76
    -- upvalues: Parent (val), u18 (val), LocalPlayer (val)
    local v1, v2

    if a1 then
        local Children_5, Children_6, _next_4, v3, v4
        wait(0.5)

        Parent.Visible = true
        local u140 = false

        for k5, k6 in pairs(u18) do
            if (LocalPlayer.PlayerGui:WaitForChild("SpawnGui")):FindFirstChild(k6) then
                v4 = (LocalPlayer.PlayerGui:WaitForChild("SpawnGui")):FindFirstChild(k6)
                v4.Visible = false
            end
        end

        task.spawn(function() -- Line: 89; upvalues: LocalPlayer (upval)
            while true do
                task.wait()

                if not game.ReplicatedStorage.Intermission.Value then
                    break
                end

                for k2, v in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
                    if v.Name == "MapBG"
                        or v.Name == "dailyquest"
                        or v.Name == "MapBGDetail" then
                        v.Visible = false
                    end
                end

                if not game.ReplicatedStorage.Intermission then
                    return
                end
            end
        end)

        LocalPlayer.PlayerGui.SpawnGui.Return.AnchorPoint = Vector2.new(0.5, 0.5)
        LocalPlayer.PlayerGui.SpawnGui.Return.Position = UDim2.new(0.5, 0, 0.95, 0)
        local _next = next
        local Children, Children_2 = Parent.Friendly.ScrollingFrame:GetChildren()

        for k7, n in _next, Children, Children_2 do
            if n:IsA("Frame") then
                n:Destroy()
            end
        end

        local _next_2 = next
        local Children_3, Children_4 = Parent.Enemy.ScrollingFrame:GetChildren()

        for k8, m in _next_2, Children_3, Children_4 do
            if m:IsA("Frame") then
                m:Destroy()
            end
        end

        local LayoutOrder = 0
        local u132 = nil
        local contents = LocalPlayer.PlayerGui.GameGui.leaderboard.main.contents
        local _next_3 = next
        local v5 = {
            {contents.ally.list, Parent.Friendly.ScrollingFrame},
            {contents.enemy.list, Parent.Enemy.ScrollingFrame},
        }
        v4 = nil

        for k9, i5 in _next_3, v5, v4 do
            _next_4 = next
            Children_5, Children_6 = i5[1]:GetChildren()

            for k10, i6 in _next_4, Children_5, Children_6 do
                if i6:IsA("Frame") and i6.Name ~= "template" then
                    if i6.LayoutOrder <= LayoutOrder then
                        LayoutOrder = i6.LayoutOrder
                        u132 = i6
                    end

                    v3 = i6:Clone()
                    v3.Parent = i5[2]
                end
            end
        end

        task.defer(function() -- Line: 130; upvalues: u132 (ref), u140 (ref), Parent (upval)
            local u38 = game.Players:FindFirstChild(u132.Name)

            if not u38 and u132.Name:find("BOT__") then
                u140 = true
                u38 = {
                    Name = u132.Name:gsub("__", " "),
                    DisplayName = u132.Name:gsub("__", " "),
                    UserId = u132:GetAttribute("userid"),
                    attributes = {zonky = true, Server = true, BOT = true},
                }

                function u38.GetAttribute(a1, a2) -- Line: 143; upvalues: u38 (ref)
                    return u38.attributes[a2]
                end
            end

            local v1 = if not u140 then "" else "[BOT]"

            if u38 and u38:GetAttribute("tag") then
                v1 = v1
                    .. ("<b><font color=\"rgb(%*)\">[%*]</font></b> "):format(if not u38:GetAttribute("zonky") then "175, 175, 175" else "255, 75, 75", (u38:GetAttribute("tag")))
            end

            Parent.MVPFrame.MVP.DisplayName.Text = v1 .. u38.DisplayName
            Parent.MVPFrame.MVP.OriginalName.Text = if not u140 then "@" .. u38.Name else ""
            Parent.MVPFrame.MVP.Image = game.Players:GetUserThumbnailAsync(u38.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

            return nil
        end)

        return
    end

    Parent.Visible = false
    local SpawnGui_3 = LocalPlayer.PlayerGui.SpawnGui
    local Visible = SpawnGui_3.Commands.custom.Header.Visible

    for k2, v in pairs(u18) do
        if not v:find("slot") then
            if not SpawnGui_3:FindFirstChild(v) or v == "Summary" then
                if v == "Commands" and Visible then
                    v2 = SpawnGui_3:FindFirstChild(v)
                    v2.Visible = true
                end
            elseif v ~= "Commands" or v == "Commands" and Visible then
                v2 = SpawnGui_3:FindFirstChild(v)
                v2.Visible = true
            end
        end
    end

    for k3, i in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
        if i.Name == "MapBG" or i.Name == "MapBGDetail" and shared.mapPrespawn ~= false then
            i.Visible = true
        end
    end

    repeat
        task.wait(0.1)

        for k4, j in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
            if j.Name == "MapBG" or j.Name == "MapBGDetail" and shared.mapPrespawn ~= false then
                j.Visible = true
            end
        end

        v1 = findmapbg()
    until v1 == nil or v1.Visible

    LocalPlayer.PlayerGui.SpawnGui.Return.AnchorPoint = Vector2.new(0, 0.5)
    LocalPlayer.PlayerGui.SpawnGui.Return.Position = UDim2.new(0.863, 0, 0.146, 0)
end)