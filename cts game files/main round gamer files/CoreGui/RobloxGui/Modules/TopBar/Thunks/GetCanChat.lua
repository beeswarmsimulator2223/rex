-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Thunks.GetCanChat
-- Decompile time: 2.49 ms

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent.Parent
local SetCanChat = require(Parent.Actions.SetCanChat)

if require(Parent.Flags.FFlagTopBarDeprecateChatRodux) then
    return nil
end

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

return function(a1)
    -- Line: 26
    -- upvalues: RunService (val), Chat (val), LocalPlayer (ref), SetCanChat (val), ChatSelector (val)
    coroutine.wrap(function()
        -- Line: 27
        -- upvalues: RunService (upval), Chat (upval), LocalPlayer (upval), a1 (val), SetCanChat (upval)
        -- upvalues: ChatSelector (upval)
        local v1 = true

        if not RunService:IsStudio() then
            local success, err = pcall(function() -- Line: 30; upvalues: Chat (upval), LocalPlayer (upval)
                return Chat:CanUserChatAsync(LocalPlayer.UserId)
            end)
            v1 = success and err
        end

        a1:dispatch((SetCanChat(v1)))

        if not v1 then
            ChatSelector:SetVisible(false)
        end
    end)()
end