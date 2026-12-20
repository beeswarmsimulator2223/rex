-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Reducers.userMessages
-- Decompile time: 2.72 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local AddMessage = require(script.Parent.Parent.Actions.AddMessage)
local RemoveMessage = require(script.Parent.Parent.Actions.RemoveMessage)
local PlayerRemoved = require(RobloxGui.Modules.VoiceChat.Actions.PlayerRemoved)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddMessage.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
    local v1 = a1[a2.message.userId] or {}
    local join = Cryo.Dictionary.join
    local v2 = {}
    v2[a2.message.userId] = (Cryo.List.join(
        v1,
        {a2.message.id}
    ))

    return join(a1, v2)
end

v1[RemoveMessage.name] = function(a1, a2) -- Line: 26; upvalues: Cryo (val)
    local v1
    local v2 = a1[a2.message.userId]

    if not v2 then
        return a1
    end

    if #v2 == 1 and v2[1] == a2.message.id then
        local join = Cryo.Dictionary.join
        v1 = {}
        v1[a2.message.userId] = Cryo.None

        return join(a1, v1)
    end

    local join_2 = Cryo.Dictionary.join
    v1 = {}
    v1[a2.message.userId] = (Cryo.List.filter(
        v2,
        function(a1) -- Line: 36; upvalues: a2 (val)
            return a1 ~= a2.message.id
        end
    ))

    return join_2(a1, v1)
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 46; upvalues: Cryo (val)
    if not a1[a2.userId] then
        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {}
    v1[a2.userId] = Cryo.None

    return join(a1, v1)
end

return (createReducer(
    {},
    v1
))