-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Utils
-- Decompile time: 14.51 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Constants = require(script.Parent.Constants)
local u15 = {}
u15.__index = u15

function u15.new() -- Line: 20; upvalues: u15 (val)
    return (setmetatable(
        {listeners = {}},
        u15
    ))
end

function u15.addListener(a1, a2, a3) -- Line: 28; types: a1: table, a2: string, a3: function
    if not a1.listeners[a2] then
        a1.listeners[a2] = {}
    end

    table.insert(a1.listeners[a2], a3)
end

function u15.removeListener(a1, a2, a3) -- Line: 35; types: a1: table, a2: string, a3: function
    local v1 = a1.listeners[a2]

    if not v1 then
        return
    end

    local v2 = table.find(v1, a3)

    if v2 then
        table.remove(v1, v2)

        if #v1 == 0 then
            a1.listeners[a2] = nil
        end
    end
end

function u15.removeAllListeners(a1) -- Line: 50
    table.clear(a1.listeners)
end

function u15.emit(a1, a2, ...) -- Line: 54; types: a1: table, a2: string
    local v1 = a1.listeners[a2]

    if not v1 then
        return
    end

    for i, j in (table.clone(v1)) do
        pcall(
            function(...) -- Line: 62; upvalues: j (val)
                j(...)
                return nil
            end,
            ...
        )
    end
end

return {
    jsonDecode = function(a1) -- Line: 69; upvalues: HttpService (val)
        local success, err = pcall(function() -- Line: 70; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONDecode(a1)
        end)

        if success and err then
            return err
        end

        return {}
    end,
    EventEmitter = u15,
    shorten = function(a1) -- Line: 80
        return "..." .. string.sub(tostring(a1), -4)
    end,
    avoidEmitting = function(a1) -- Line: 84; types: a1: userdata
        a1.DescendantAdded:Connect(function(a1) -- Line: 85; types: a1: userdata
            if a1:HasTag("RbxDefaultVoiceEmitter") then
                task.defer(function() -- Line: 88; upvalues: a1 (val)
                    a1:Destroy()
                end)
            end
        end)

        for i, j in a1:GetDescendants() do
            if j:HasTag("RbxDefaultVoiceEmitter") then
                task.defer(function() -- Line: 88; upvalues: j (val)
                    j:Destroy()
                end)
            end
        end
    end,
    destroyDefaultEmitter = function(a1) -- Line: 99; upvalues: Players (val); types: a1: userdata
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return
        end

        local Character = LocalPlayer.Character

        if not Character then
            return
        end

        if a1:IsDescendantOf(Character) then
            task.defer(function() -- Line: 110; upvalues: a1 (val)
                a1:Destroy()
            end)
        end
    end,
    canFindVoiceChatAudioDeviceInputByTag = function(a1) -- Line: 119; types: a1: userdata
        return a1.EnableDefaultVoice == true
    end,
    isVoiceChatAudioDeviceInput = function(a1) -- Line: 125; upvalues: Constants (val); types: a1: userdata
        return a1:HasTag(Constants.VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG)
    end,
    findVoiceChatAudioDeviceInput = function(a1) -- Line: 129; upvalues: Constants (val); types: a1: userdata
        local VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG

        for i, j in a1:GetChildren() do
            if j:IsA("AudioDeviceInput") then
                VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG = Constants.VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG

                if j:HasTag(VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG) then
                    return j
                end
            end
        end

        return nil
    end,
    bind = function(a1, a2) -- Line: 138
        return function(...) -- Line: 139; upvalues: a1 (val), a2 (val)
            return a1[a2](a1, ...)
        end
    end,
}