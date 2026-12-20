-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.LocalPlayerPartyVoiceEligibleBinder
-- Decompile time: 1.54 ms

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local React = require(Parent.React)
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local useIsLocalPlayerPartyVoiceEligible = require(script.Parent.Parent.Hooks.useIsLocalPlayerPartyVoiceEligible)
local useIsBackgroundDMActive = CrossExperienceVoice.Hooks.useIsBackgroundDMActive

return function(a1)
    -- Line: 14
    -- upvalues: useIsLocalPlayerPartyVoiceEligible (val), useIsBackgroundDMActive (val), React (val)
    -- types: a1: table
    local u2 = useIsLocalPlayerPartyVoiceEligible()
    local u4 = useIsBackgroundDMActive()
    local v1 = {u2, u4}

    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), u2 (val), u4 (val)
            a1.onChange(u2 and u4)
        end,
        v1
    )

    return nil
end