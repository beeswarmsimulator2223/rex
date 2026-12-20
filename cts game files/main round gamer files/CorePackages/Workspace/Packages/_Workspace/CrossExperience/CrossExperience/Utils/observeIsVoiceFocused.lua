-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.observeIsVoiceFocused
-- Decompile time: 1.06 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local Constants = require(CrossExperience.Constants)
local observeCurrentContextId = require(CrossExperience.Utils.observeCurrentContextId)

return function(a1) -- Line: 6; upvalues: observeCurrentContextId (val), Constants (val); types: a1: function
    local u1 = nil
    observeCurrentContextId(function(a1_2) -- Line: 8; upvalues: Constants (upval), u1 (ref), a1 (val)
        local v1 = a1_2 == Constants.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID

        if v1 ~= u1 then
            a1(v1)
        end
    end)
end