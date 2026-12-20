-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.isDictationSupported
-- Decompile time: 1.47 ms

local u0 = nil
return function() -- Line: 6; upvalues: u0 (ref)
    local err_2, success_2

    if u0 ~= nil then
        return u0
    end

    if game:GetService("Players").LocalPlayer == nil then
        return false
    end

    if game.PlaceId ~= 0 then
        success_2, err_2 = pcall(Instance.new, "AudioSpeechToText")

        if success_2 then
            err_2:Destroy()
        end

        u0 = success_2

        return success_2
    end

    local success, err = pcall(function() -- Line: 14
        return game:GetEngineFeature("SpeechToTextOutsideExperience")
    end)

    if success and err == true then
        success_2, err_2 = pcall(Instance.new, "AudioSpeechToText")

        if success_2 then
            err_2:Destroy()
        end

        u0 = success_2

        return success_2
    end

    u0 = false

    return false
end