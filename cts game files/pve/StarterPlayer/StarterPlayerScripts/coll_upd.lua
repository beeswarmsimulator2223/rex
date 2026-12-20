-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.coll_upd
-- Decompile time: 1.43 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

;(ReplicatedStorage:WaitForChild("bot_collision_upd")).OnClientEvent:Connect(function(a1)
    -- Line: 8
    -- upvalues: LocalPlayer (val)
    task.delay(
        1,
        function() -- Line: 9; upvalues: a1 (val), LocalPlayer (upval)
            repeat
                task.wait(1)
            until a1:GetAttribute("team") ~= nil

            debug.profilebegin("bot_collision_upd")

            if (a1:GetAttribute("team")) == LocalPlayer.Team.Name then
                for k, v in pairs(a1:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.CollisionGroup = "ALLY_BOT"
                    end
                end
            end

            debug.profileend()
        end
    )
end)