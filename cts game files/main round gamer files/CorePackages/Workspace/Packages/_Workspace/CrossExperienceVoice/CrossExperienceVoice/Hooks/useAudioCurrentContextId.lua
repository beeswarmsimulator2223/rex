-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperienceVoice.CrossExperienceVoice.Hooks.useAudioCurrentContextId
-- Decompile time: 2.11 ms

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local React = (require(CrossExperienceVoice.dependencies)).React
local default = require(CrossExperienceVoice.CrossExperienceVoiceManager).default
local u15 = default:getAudioFocusService()

return function() -- Line: 8; upvalues: React (val), u15 (val), default (val)
    local v1, u4 = React.useState(-1)

    if u15 then
        React.useEffect(
            function() -- Line: 12; upvalues: u4 (val), default (upval), u15 (upval)
                u4(default:getCurrentAudioContext())

                u15.OnContextRegistered:Connect(function() -- Line: 15; upvalues: u4 (upval), default (upval)
                    u4(default:getCurrentAudioContext())
                end)

                u15.OnContextUnregistered:Connect(function() -- Line: 19; upvalues: u4 (upval), default (upval)
                    u4(default:getCurrentAudioContext())
                end)

                u15.OnDeafenVoiceAudio:Connect(function(a1) -- Line: 23; upvalues: u4 (upval), default (upval)
                    u4(default:getCurrentAudioContext())
                end)

                u15.OnUndeafenVoiceAudio:Connect(function(a1) -- Line: 27; upvalues: u4 (upval), default (upval)
                    u4(default:getCurrentAudioContext())
                end)
            end,
            {}
        )
    end

    return v1
end