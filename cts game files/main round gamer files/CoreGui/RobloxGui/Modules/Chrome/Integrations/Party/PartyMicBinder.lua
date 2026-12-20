-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.PartyMicBinder
-- Decompile time: 2.10 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local EngineFeature = game:GetEngineFeature("AudioFocusManagement")
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local Service = if not require(CorePackages.Workspace.Packages.Chrome).Enabled() then
    nil
else
    require(Chrome.Service)
local Constants = require(Chrome.Integrations.Party.Constants)
local useIsVoiceFocused = CrossExperienceVoice.Hooks.useIsVoiceFocused
local useIsVoiceConnected = CrossExperienceVoice.Hooks.useIsVoiceConnected

return function()
    -- Line: 15
    -- upvalues: useIsVoiceFocused (val), useIsVoiceConnected (val), React (val), Service (val), Constants (val)
    -- upvalues: EngineFeature (val)
    local u1 = useIsVoiceFocused()
    local u3 = useIsVoiceConnected()
    local u8 = React.useMemo(
        function() -- Line: 18; upvalues: Service (upval), Constants (upval)
            if Service then
                return (Service:integrations())[Constants.TOGGLE_MIC_INTEGRATION_ID]
            end

            return nil
        end,
        {}
    )
    local v1 = {u3, u1, u8}

    React.useEffect(
        function() -- Line: 25; upvalues: u8 (val), u3 (val), u1 (val), EngineFeature (upval)
            if u8 then
                if u3 then
                    if not u1 and EngineFeature then
                        u8.availability:unavailable()
                        return
                    end

                    u8.availability:available()

                    return
                end

                u8.availability:unavailable()
            end
        end,
        v1
    )

    return nil
end