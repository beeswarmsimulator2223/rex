-- Script path: game:GetService("Chat").ChatModules.ChatFloodDetector
-- Decompile time: 4.23 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local u15 = require(ClientChatModules:WaitForChild("ChatConstants"))
local v1 = false
local success, err = pcall(function() -- Line: 6
    return UserSettings():IsUserFeatureEnabled("UserAddChatThrottlingToAllChannels")
end)

if success then
    v1 = err
end

local u24 = true

if v1 then
    u24 = false
end

local u25 = {}
local u26 = {}
local u31 = nil

pcall(function() -- Line: 27; upvalues: u31 (ref)
    u31 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u31 == nil then
    u31 = {}
end

if not u31.FormatMessageToSend or not u31.LocalizeFormattedMessage then
    function u31.FormatMessageToSend(a1, a2, a3) -- Line: 31
        return a3
    end
end

local function EnterTimeIntoLog(a1) -- Line: 34
    table.insert(a1, (tick()) + 15)
end

return function(a1) -- Line: 38; upvalues: u26 (val), u25 (val), u24 (ref), u31 (ref), u15 (val)
    local LowPriority = u15.LowPriority
    a1:RegisterProcessCommandsFunction(
        "flood_detection",
        function(a1_2, a2, a3) -- Line: 39; upvalues: u26 (upval), a1 (val), u25 (upval), u24 (upval), u31 (upval)
            local v1, v2

            if u26[a1_2] then
                return false
            end

            local Speaker = a1:GetSpeaker(a1_2)

            if not Speaker or not Speaker:GetPlayer() then
                return false
            end

            if not u25[a1_2] then
                u25[a1_2] = {}
            end

            if not u24 then
                v1 = u25[a1_2]
            else
                if not u25[a1_2][a3] then
                    v2 = u25[a1_2]
                    v2[a3] = {}
                end

                v1 = u25[a1_2][a3]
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
            Speaker:SendSystemMessage(u31:FormatMessageToSend("GameChat_ChatFloodDetector_MessageDisplaySeconds", string.format("You must wait %d %s before sending another message!", v3, if not (v3 > 1) then "second" else "seconds"), "RBX_NUMBER", (tostring(v3))), a3)

            return true
        end,
        LowPriority
    )

    a1.SpeakerRemoved:connect(function(a1) -- Line: 96; upvalues: u25 (upval)
        u25[a1] = nil
    end)
end