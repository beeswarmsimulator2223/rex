-- Script path: game:GetService("StarterGui").Other.map.map_select
-- Decompile time: 7.67 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TweenService")
game:GetService("TeleportService")
game:GetService("RunService")

local change_map = ReplicatedStorage:WaitForChild("change_map")
require(ReplicatedStorage:WaitForChild("material_imgs"))
require(ReplicatedStorage:WaitForChild("material_colors"))

local challenge_modifier_req = require(ReplicatedStorage:WaitForChild("challenge_modifier_req"))
require(ReplicatedStorage:WaitForChild("challenge_colors"))

local PlayerGui = Players.LocalPlayer.PlayerGui
local v1 = PlayerGui:WaitForChild("Other"):WaitForChild("map"):WaitForChild("continue")
local Parent = script.Parent
local challenge_maps = require(ReplicatedStorage:WaitForChild("challenge_maps"))

require(ReplicatedStorage:WaitForChild("modifier_data"))
ReplicatedStorage:WaitForChild("get_modifiers")

local options = Parent:WaitForChild("options")
local u94 = options:WaitForChild("template")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")

TweenInfo.new(0.85, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

local u129 = {}

function clear() -- Line: 39; upvalues: u129 (ref), options (val), u94 (val)
    for k2, v in pairs(u129) do
        v:Disconnect()
    end

    u129 = {}

    for k3, i in pairs(options:GetChildren()) do
        if i:IsA("TextButton") and i ~= u94 then
            i:Destroy()
        end
    end
end

local function comma_value(a1) -- Line: 54
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

function create(a1)
    -- Line: 69
    -- upvalues: challenge_modifier_req (val), challenge_maps (val), options (val), u94 (val), change_map (val)
    -- upvalues: Parent (val), Notification (val), Notifications (val), u129 (ref)
    if not workspace:GetAttribute("challenge") then
        repeat
            task.wait()
        until workspace:GetAttribute("challenge")
    end

    local min = challenge_modifier_req[workspace:GetAttribute("challenge") or "Challenge1"].min

    if not a1 then
        local v1, v2

        for k2, v in pairs(challenge_maps) do
            if k2 == workspace:GetAttribute("challenge") then
                options.UIGridLayout.CellSize = UDim2.new(1 / #v, -15, 1, 0)

                for k3, i in pairs(v) do
                    v2 = u94:Clone()
                    v2.n.Text = i and i.map_name_dis or "Default"
                    v2.img.Image = i and i.img or ""
                    v2.Parent = options
                    v2.Visible = true
                    v1 = v2.MouseButton1Click:Connect(function()
                        -- Line: 97
                        -- upvalues: change_map (upval), i (val), Parent (upval), Notification (upval)
                        -- upvalues: Notifications (upval)
                        if (change_map:InvokeServer(i and i.map_base_name or "Default")) then
                            Parent.Visible = false
                            return
                        end

                        Parent.Visible = false
                        Notification.newnotification.New(
                            Notifications,
                            "Failed to change challenge map! Please report this if it persists!",
                            false,
                            {TextColor3 = Color3.fromRGB(255, 176, 97)}
                        )
                    end)

                    table.insert(u129, v1)
                end
            end
        end
    end
end

v1.MouseButton1Click:Connect(function() -- Line: 116; upvalues: Parent (val)
    Parent.Visible = false
end)

script.open.Value.MouseButton1Click:Connect(function() -- Line: 120; upvalues: u94 (val)
    u94.Visible = false
    clear()
    create()
end)

u94.Visible = false
clear()
create()

while task.wait(0.1) do
    if workspace:GetAttribute("game_ready") then
        break
    end

    if workspace:GetAttribute("challenge") then
        create(true)
    end
end