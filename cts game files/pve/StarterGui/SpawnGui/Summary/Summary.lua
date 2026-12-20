-- Script path: game:GetService("StarterGui").SpawnGui.Summary.Summary
-- Decompile time: 9.57 ms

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

shared.capsAdjust = 0
local u8 = {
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
    -- Line: 19
    -- upvalues: u8 (val), LocalPlayer (val), Parent (val)
    local v1, v2

    if not a1 then
        local v3
        Parent.Visible = false
        local SpawnGui_3 = LocalPlayer.PlayerGui.SpawnGui
        local Visible = SpawnGui_3.Commands.custom.Header.Visible

        for k2, v in pairs(u8) do
            if not v:find("slot") then
                if not SpawnGui_3:FindFirstChild(v) or v == "Summary" then
                    if v == "Commands" and Visible then
                        v3 = SpawnGui_3:FindFirstChild(v)
                        v3.Visible = true
                    end
                elseif v ~= "Commands" or v == "Commands" and Visible then
                    v3 = SpawnGui_3:FindFirstChild(v)
                    v3.Visible = true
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
                if j.Name == "MapBG"
                    or j.Name == "MapBGDetail" and shared.mapPrespawn ~= false then
                    j.Visible = true
                end
            end
        until LocalPlayer.PlayerGui.GameGui.MapBG.Visible

        LocalPlayer.PlayerGui.SpawnGui.Return.AnchorPoint = Vector2.new(0, 0.5)
        LocalPlayer.PlayerGui.SpawnGui.Return.Position = UDim2.new(0.863, 0, 0.146, 0)

        return
    end

    wait(0.5)

    local u234 = false

    for k5, k6 in pairs(u8) do
        if (LocalPlayer.PlayerGui:WaitForChild("SpawnGui")):FindFirstChild(k6) then
            v1 = (LocalPlayer.PlayerGui:WaitForChild("SpawnGui")):FindFirstChild(k6)
            v1.Visible = false
        end
    end

    task.spawn(function() -- Line: 31; upvalues: LocalPlayer (upval)
        while true do
            task.wait()

            if not game.ReplicatedStorage.Intermission.Value then
                break
            end

            for k2, v in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
                if v.Name == "MapBG" or v.Name == "DailyQuest" or v.Name == "MapBGDetail" then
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
    local u183 = nil
    local _next_3 = next
    local Children_5, Children_6 = LocalPlayer.PlayerGui.GameGui.Leaderboard.Friendly.ScrollingFrame:GetChildren()

    for k9, i5 in _next_3, Children_5, Children_6 do
        if i5:IsA("Frame") then
            if i5.LayoutOrder <= LayoutOrder then
                LayoutOrder = i5.LayoutOrder
                u183 = i5
            end

            v2 = i5:Clone()
            v2.Frame.Folder.C.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.K.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.D.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.A.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.DisplayName.TextXAlignment = Enum.TextXAlignment.Left
            v2.Frame.OriginalName.TextXAlignment = Enum.TextXAlignment.Left
            v2.Parent = Parent.Friendly.ScrollingFrame
        end
    end

    local _next_4 = next
    local Children_7, Children_8 = LocalPlayer.PlayerGui.GameGui.Leaderboard.Enemy.ScrollingFrame:GetChildren()

    for k10, i6 in _next_4, Children_7, Children_8 do
        if i6:IsA("Frame") then
            if i6.LayoutOrder <= LayoutOrder then
                LayoutOrder = i6.LayoutOrder
                u183 = i6
            end

            v2 = i6:Clone()
            v2.Frame.Folder.C.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.K.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.D.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.Folder.A.Size = UDim2.new(1, 0, 0.4, 0)
            v2.Frame.DisplayName.TextXAlignment = Enum.TextXAlignment.Right
            v2.Frame.OriginalName.TextXAlignment = Enum.TextXAlignment.Right
            v2.Parent = Parent.Enemy.ScrollingFrame
        end
    end

    task.defer(function() -- Line: 91; upvalues: u183 (ref), u234 (ref), Parent (upval)
        local u38 = game.Players:FindFirstChild(u183.Name)

        if not u38 and u183.Name:find("BOT__") then
            u234 = true
            u38 = {
                Name = u183.Name:gsub("__", " "),
                DisplayName = u183.Name:gsub("__", " "),
                UserId = u183:GetAttribute("userid"),
                attributes = {zonky = true, Server = true, BOT = true},
            }

            function u38.GetAttribute(a1, a2) -- Line: 104; upvalues: u38 (ref)
                return u38.attributes[a2]
            end
        end

        local v1 = if not u234 then "" else "[BOT]"

        if u38 and u38:GetAttribute("tag") then
            v1 = v1
                .. ("<b><font color=\"rgb(%*)\">[%*]</font></b> "):format(if not u38:GetAttribute("zonky") then "175, 175, 175" else "255, 75, 75", (u38:GetAttribute("tag")))
        end

        Parent.MVPFrame.MVP.DisplayName.Text = v1 .. u38.DisplayName
        Parent.MVPFrame.MVP.OriginalName.Text = if not u234 then "@" .. u38.Name else ""
        Parent.MVPFrame.MVP.Image = game.Players:GetUserThumbnailAsync(u38.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

        return nil
    end)
end)