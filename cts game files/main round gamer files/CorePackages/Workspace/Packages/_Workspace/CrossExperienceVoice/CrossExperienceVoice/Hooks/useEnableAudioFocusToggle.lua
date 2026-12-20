-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useEnableAudioFocusToggle
-- Decompile time: 4.88 ms

local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local dependencies = require(CrossExperienceVoice.dependencies)
local SharedFlags = dependencies.SharedFlags
local u15 = SharedFlags.GetFFlagEnableCrossExperienceVoiceCaptureMute()
local u17 = SharedFlags.GetFFlagEnableVoiceChatMuteForVideoCaptures()
local CaptureService = if not u17 then nil else game:GetService("CaptureService")
local React = dependencies.React
local Cryo = dependencies.Cryo

local function useIsCapturingVideo() -- Line: 18; upvalues: React (val), CaptureService (val)
    local v1, u10 = React.useState(CaptureService and CaptureService:IsCapturingVideo())
    React.useEffect(
        function() -- Line: 21; upvalues: CaptureService (upval), u10 (val)
            if not CaptureService then
                return
            end

            local u6 = CaptureService.VideoCaptureInProgress:Connect(function(a1)
                -- Line: 26
                -- upvalues: u10 (upval)
                -- types: a1: boolean
                u10(a1)
            end)

            return function() -- Line: 30; upvalues: CaptureService (upval), u6 (val)
                if CaptureService then
                    u6:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end

return function()
    -- Line: 40
    -- upvalues: React (val), u15 (val), u17 (val), useIsCapturingVideo (val), Cryo (val), EngineFeature (val)
    local u3, u4 = React.useState({})
    local v1 = false

    if u15 and u17 then
        v1 = useIsCapturingVideo()
    end

    local v2 = {u3}
    local u18 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u3 (val), Cryo (upval), u4 (val)
            if not u3[a1] then
                u4(
                    (Cryo.Dictionary.join(
                        u3,
                        {[a1] = true}
                    ))
                )
            end
        end,
        v2
    )
    local v3 = {u3}
    local u24 = React.useCallback(
        function(a1) -- Line: 57; upvalues: u3 (val), Cryo (upval), u4 (val)
            if u3[a1] then
                u4(
                    (Cryo.Dictionary.join(
                        u3,
                        {[a1] = nil}
                    ))
                )
            end
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 66; upvalues: EngineFeature (upval), u4 (val), u18 (val), u24 (val)
            if not EngineFeature then
                return
            end

            local success, err = pcall(function() -- Line: 71
                return game:GetService("AudioFocusService")
            end)

            if success and err then
                local v1 = {}

                for k, v in pairs((err:GetRegisteredContexts())) do
                    v1[k] = true
                end

                u4(v1)

                local u30 = err.OnContextRegistered:Connect(u18)
                local u35 = err.OnContextUnregistered:Connect(u24)

                return function() -- Line: 88; upvalues: u30 (val), u35 (val)
                    if u30 then
                        u30:Disconnect()
                    end

                    if u35 then
                        u35:Disconnect()
                    end
                end
            end
        end,
        {}
    )

    return u3[1] and u3[2] and not v1
end