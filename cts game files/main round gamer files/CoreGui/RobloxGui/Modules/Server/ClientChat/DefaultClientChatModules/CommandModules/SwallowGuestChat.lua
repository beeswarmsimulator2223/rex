-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.SwallowGuestChat
-- Decompile time: 1.68 ms

local Util = require(script.Parent:WaitForChild("Util"))
local RunService = game:GetService("RunService")
local u17 = nil

pcall(function() -- Line: 12; upvalues: u17 (ref)
    u17 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u17 == nil then
    u17 = {}

    function u17.Get(a1, a2, a3) -- Line: 13
        return a3
    end
end

function ProcessMessage(a1, a2, a3) -- Line: 15; upvalues: RunService (val), Util (val), u17 (ref)
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if LocalPlayer and LocalPlayer.UserId < 0 and not RunService:IsStudio() then
        local CurrentChannel = a2:GetCurrentChannel()

        if CurrentChannel then
            Util:SendSystemMessageToSelf(
                u17:Get("GameChat_SwallowGuestChat_Message", "Create a free account to get access to chat permissions!"),
                CurrentChannel,
                {}
            )
        end

        return true
    end

    return false
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage

return v1