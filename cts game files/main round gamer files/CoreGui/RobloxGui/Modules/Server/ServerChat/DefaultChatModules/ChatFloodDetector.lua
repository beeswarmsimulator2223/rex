-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.ChatFloodDetector
-- Decompile time: 3.69 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local v1 = false
local success, err = pcall(function() -- Line: 11
    return UserSettings():IsUserFeatureEnabled("UserAddChatThrottlingToAllChannels")
end)

if success then
    v1 = err
end

local u23 = true

if v1 then
    u23 = false
end

local u24 = {}
local u25 = {}
local u30 = nil

pcall(function() -- Line: 33; upvalues: u30 (ref)
    u30 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u30 == nil then
    u30 = {}
end

if not u30.FormatMessageToSend or not u30.LocalizeFormattedMessage then
    function u30.FormatMessageToSend(a1, a2, a3) -- Line: 37
        return a3
    end
end

local function EnterTimeIntoLog(a1) -- Line: 40
    table.insert(a1, (tick()) + 15)
end

return function(a1) -- Line: 44; upvalues: u25 (val), u24 (val), u23 (ref), u30 (ref), ChatConstants (val)
    local LowPriority = ChatConstants.LowPriority
    a1:RegisterProcessCommandsFunction(
        "flood_detection",
        function(a1_2, a2, a3) -- Line: 45; upvalues: u25 (upval), a1 (val), u24 (upval), u23 (upval), u30 (upval)
            local v1, v2

            if u25[a1_2] then
                return false
            end

            local Speaker = a1:GetSpeaker(a1_2)

            if not Speaker or not Speaker:GetPlayer() then
                return false
            end

            if not u24[a1_2] then
                u24[a1_2] = {}
            end

            if not u23 then
                v1 = u24[a1_2]
            else
                if not u24[a1_2][a3] then
                    v2 = u24[a1_2]
                    v2[a3] = {}
                end

                v1 = u24[a1_2][a3]
            end

            v2 = tick()

            while #v1 > 0 do
                if not (v1[1] < v2) then
                    break
                end

                table.remove(v1, 1)
            end

            if #v1 < 7 then
                table.insert(v1, (tick()) + 15)
                return false
            end

            local v3 = math.ceil(v1[1] - v2)
            Speaker:SendSystemMessage(u30:FormatMessageToSend("GameChat_ChatFloodDetector_MessageDisplaySeconds", string.format("You must wait %d %s before sending another message!", v3, if not (v3 > 1) then "second" else "seconds"), "RBX_NUMBER", (tostring(v3))), a3)

            return true
        end,
        LowPriority
    )

    a1.SpeakerRemoved:connect(function(a1) -- Line: 102; upvalues: u24 (upval)
        u24[a1] = nil
    end)
end