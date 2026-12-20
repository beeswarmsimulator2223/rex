-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.SwitchChannel
-- Decompile time: 2.60 ms

local Util = require(script.Parent:WaitForChild("Util"))
local u14 = nil

pcall(function() -- Line: 10; upvalues: u14 (ref)
    u14 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u14 == nil then
    u14 = {
        Get = function(a1, a2, a3) -- Line: 11
            return a3
        end,
    }
end

function ProcessMessage(a1, a2, a3) -- Line: 13; upvalues: Util (val), u14 (ref)
    if string.sub(a1, 1, 3):lower() ~= "/c " then
        return false
    end

    local v1 = string.sub(a1, 4)
    local Channel = a2:GetChannel(v1)

    if not Channel then
        local CurrentChannel = a2:GetCurrentChannel()

        if CurrentChannel then
            Util:SendSystemMessageToSelf(
                string.gsub(
                    u14:Get(
                        "GameChat_SwitchChannel_NotInChannel",
                        string.format("You are not in channel: '%s'", v1),
                        {RBX_NAME = v1}
                    ),
                    "{RBX_NAME}",
                    v1
                ),
                CurrentChannel,
                {ChatColor = Color3.fromRGB(245, 50, 50)}
            )
        end
    else
        a2:SwitchCurrentChannel(v1)

        if not a3.ShowChannelsBar and a2:GetCurrentChannel() then
            Util:SendSystemMessageToSelf(
                string.gsub(
                    u14:Get(
                        "GameChat_SwitchChannel_NowInChannel",
                        string.format("You are now chatting in channel: '%s'", v1),
                        {RBX_NAME = v1}
                    ),
                    "{RBX_NAME}",
                    v1
                ),
                Channel,
                {}
            )
        end
    end

    return true
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage

return v1