-- Script path: game:GetService("StarterGui").Other.waiting.waiting_handler
-- Decompile time: 3.21 ms

game:GetService("ReplicatedStorage")

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Other = LocalPlayer.PlayerGui:WaitForChild("Other")
local v1 = Other:WaitForChild("modifiers")
local play = Other:WaitForChild("play")
local waiting = Other:WaitForChild("waiting")
local v2 = (play:WaitForChild("options")):WaitForChild("friends")
local overview = ((play:WaitForChild("display")):WaitForChild("pages")):WaitForChild("overview")
local Parent = script.Parent
local v3 = false

while task.wait() do
    if workspace:GetAttribute("game_ready") then
        Parent.Visible = false
        play.Visible = false
        v1.Visible = false

        return
    end

    if LocalPlayer:GetAttribute("creator") then
        if not v2.Visible then
            for k, v in pairs(CollectionService:GetTagged("friends_ui")) do
                v.Visible = true
            end

            overview.Visible = false
        end

        waiting.Visible = false

        if not v3 then
            v3 = true
            play.Visible = false
            v1.Visible = true
        end
    else
        waiting.Visible = false
        play.Visible = true
        v1.Visible = false

        for k2, i in pairs(CollectionService:GetTagged("friends_ui")) do
            i.Visible = false
        end

        overview.Visible = true
    end

    if workspace:GetAttribute("forcemodifiers") then
        v1.Visible = false
        play.Visible = true
    end
end