-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Reducers.chatSettings
-- Decompile time: 2.78 ms

local deepCopy, mergeInto
local CorePackages = game:GetService("CorePackages")

require(CorePackages.Packages.Cryo)

local Rodux = require(CorePackages.Packages.Rodux)
local UpdateChatSettings = require(script.Parent.Parent.Actions.UpdateChatSettings)
local ChatSettings = require(script.Parent.Parent.ChatSettings)

function deepCopy(a1) -- Line: 9; upvalues: deepCopy (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = (deepCopy(v))
    end

    return v1
end

function mergeInto(a1, a2) -- Line: 22; upvalues: mergeInto (val)
    for k, v in pairs(a2) do
        if type(v) ~= "table" then
            a1[k] = v
        elseif a1[k] then
            mergeInto(a1[k], v)
        end
    end
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[UpdateChatSettings.name] = function(a1, a2)
    -- Line: 33
    -- upvalues: deepCopy (val), ChatSettings (val), mergeInto (val)
    local v1 = deepCopy(ChatSettings)
    mergeInto(v1, a2.settings)

    local UserSpecificSettings = a2.settings.UserSpecificSettings

    if UserSpecificSettings then
        local v2

        for k, v in pairs(UserSpecificSettings) do
            v2 = deepCopy(ChatSettings)
            v2.UserSpecificSettings = nil

            mergeInto(v2, v)

            v1.UserSpecificSettings[k] = v2
        end
    end

    return v1
end

return (createReducer(ChatSettings, v1))