-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.observeCurrentContextId
-- Decompile time: 2.40 ms

local u0 = nil
local u1 = false

local function v1() -- Line: 3; upvalues: u1 (ref), u0 (ref)
    if not u1 then
        local success, err = pcall(function() -- Line: 5
            return game:GetService("AudioFocusService")
        end)

        if success and err then
            u0 = err
        end

        u1 = true
    end

    return u0
end

return function(a1) -- Line: 16; upvalues: u1 (ref), u0 (ref); types: a1: function
    if not u1 then
        local success, err = pcall(function() -- Line: 5
            return game:GetService("AudioFocusService")
        end)

        if success and err then
            u0 = err
        end

        u1 = true
    end

    local u7 = u0

    if u7 then
        local FocusedContextId = u7:GetFocusedContextId()
        a1(FocusedContextId)

        local function v1() -- Line: 21; upvalues: u7 (val), FocusedContextId (ref), a1 (val)
            local FocusedContextId_2 = u7:GetFocusedContextId()

            if FocusedContextId ~= FocusedContextId_2 then
                a1(FocusedContextId_2)
            end
        end

        u7.OnContextRegistered:Connect(v1)
        u7.OnContextUnregistered:Connect(v1)
        u7.OnDeafenVoiceAudio:Connect(v1)
        u7.OnUndeafenVoiceAudio:Connect(v1)
    end
end