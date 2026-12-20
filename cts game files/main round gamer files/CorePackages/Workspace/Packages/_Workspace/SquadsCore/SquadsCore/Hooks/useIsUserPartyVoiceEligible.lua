-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useIsUserPartyVoiceEligible
-- Decompile time: 3.07 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local useCurrentSquadMember = require(script.Parent.useCurrentSquadMember)
local React = require(Parent.React)

require(Parent.RoduxSquads)

local GetFFlagEnablePartyVoiceOnlyForEligibleUsers = require(SquadsCore.Flags.GetFFlagEnablePartyVoiceOnlyForEligibleUsers)
local GetFStringPartyVoiceEligibilityAllowList = require(SquadsCore.Flags.GetFStringPartyVoiceEligibilityAllowList)

function getIsUserWhitelisted(a1)
    -- Line: 15
    -- upvalues: GetFStringPartyVoiceEligibilityAllowList (val)
    -- types: a1: number
    for i in GetFStringPartyVoiceEligibilityAllowList():gmatch("%d+") do
        if tonumber(i) == a1 then
            return true
        end
    end

    return false
end

function useIsUserPartyVoiceEligible(a1)
    -- Line: 24
    -- upvalues: useCurrentSquadMember (val), React (val)
    -- types: a1: number
    local u3 = useCurrentSquadMember(a1)
    local v1 = {u3}
    local v2 = React.useMemo(
        function() -- Line: 27; upvalues: u3 (val)
            return u3 and u3.partyVoiceEligible == true
        end,
        v1
    )
    local v3 = {a1}
    local v4 = React.useMemo(
        function() -- Line: 31; upvalues: a1 (val)
            return getIsUserWhitelisted(a1)
        end,
        v3
    )

    return v2 or v4
end

if not GetFFlagEnablePartyVoiceOnlyForEligibleUsers() then
    return function(a1) -- Line: 40; types: a1: number
        return true
    end
end

return useIsUserPartyVoiceEligible