-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.isVoiceFocused
-- Decompile time: 2.09 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Constants = require(CrossExperience.Constants)
local u8 = nil
local u9 = false

local function v1() -- Line: 7; upvalues: u9 (ref), u8 (ref)
    if not u9 then
        local success, err = pcall(function() -- Line: 9
            return game:GetService("AudioFocusService")
        end)

        if success and err then
            u8 = err
        end

        u9 = true
    end

    return u8
end

return function() -- Line: 20; upvalues: u9 (ref), u8 (ref), Constants (val)
    if not u9 then
        local success, err = pcall(function() -- Line: 9
            return game:GetService("AudioFocusService")
        end)

        if success and err then
            u8 = err
        end

        u9 = true
    end

    local v1 = u8

    if not v1 then
        return false
    end

    return (v1:GetFocusedContextId()) == Constants.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID
end