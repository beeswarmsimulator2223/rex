-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.handleChannelWelcomeMessage
-- Decompile time: 1.45 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Set = require(Parent.llama).Set
local getOtherDisplayNameInWhisperChannel = require(ExpChat.getOtherDisplayNameInWhisperChannel)
local u13 = {}

return function(a1, a2)
    -- Line: 14
    -- upvalues: Set (val), u13 (ref), getOtherDisplayNameInWhisperChannel (val)
    -- types: a1: userdata, a2: userdata
    if a1.TextChannel
        and string.find(a1.TextChannel.Name, "^RBXWhisper")
        and not Set.has(u13, a1.TextChannel) then
        local v1 = getOtherDisplayNameInWhisperChannel(a1.TextChannel, a2)

        if v1 then
            u13 = Set.add(u13, a1.TextChannel)
            return {
                key = "CoreScripts.TextChat.Notification.WhisperChat.Created",
                metadata = "Roblox.Whisper.Welcome.Sent",
                args = {RBX_NAME = v1},
            }
        end
    end

    return nil
end