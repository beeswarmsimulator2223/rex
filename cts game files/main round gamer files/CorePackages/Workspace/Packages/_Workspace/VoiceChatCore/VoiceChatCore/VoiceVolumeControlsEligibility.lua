-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.VoiceVolumeControlsEligibility
-- Decompile time: 3.12 ms

local VoiceChatService = game:GetService("VoiceChatService")
local EngineFeature = game:GetEngineFeature("VoiceVolumeControlsEnableCreatorVoiceVolumeOptOut")
local EngineFeature_2 = game:GetEngineFeature("VoiceVolumeControlsCreatorVoiceVolumeOptOutDefaultBehaviorIsEnabled")

local function resolveEnableVoiceVolumeControls(a1) -- Line: 10; upvalues: EngineFeature_2 (val)
    if a1 == Enum.RolloutState.Enabled then
        return true
    end

    if a1 == Enum.RolloutState.Disabled then
        return false
    end

    return EngineFeature_2
end

return {
    isCreatorVoiceVolumeControlsEnabled = function() -- Line: 20; upvalues: EngineFeature (val), VoiceChatService (val), EngineFeature_2 (val)
        if not EngineFeature then
            return true
        end

        local EnableVoiceVolumeControls = VoiceChatService.EnableVoiceVolumeControls

        if EnableVoiceVolumeControls == Enum.RolloutState.Enabled then
            return true
        end

        if EnableVoiceVolumeControls == Enum.RolloutState.Disabled then
            return false
        end

        return EngineFeature_2
    end,
    isVoiceChatVolumeSliderVisible = function(a1, a2)
        -- Line: 28
        -- upvalues: EngineFeature (val), VoiceChatService (val), EngineFeature_2 (val)
        -- types: a1: boolean, a2: boolean
        local v1 = a1

        if v1 then
            v1 = a2

            if v1 then
                if EngineFeature then
                    local EnableVoiceVolumeControls = VoiceChatService.EnableVoiceVolumeControls

                    if EnableVoiceVolumeControls == Enum.RolloutState.Enabled then
                        return true
                    end

                    if EnableVoiceVolumeControls == Enum.RolloutState.Disabled then
                        return false
                    end

                    return EngineFeature_2
                end

                v1 = true
            end
        end

        return v1
    end,
}