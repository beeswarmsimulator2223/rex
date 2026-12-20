-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Hooks.useIsAnyOtherUserPartyVoiceEligible
-- Decompile time: 2.62 ms

local Players = game:GetService("Players")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local useCurrentSquadSelector = dependencies.Hooks.useCurrentSquadSelector
local GetFFlagEnablePartyVoiceOnlyForEligibleUsers = (require(Parent.SquadsCore.Flags)).GetFFlagEnablePartyVoiceOnlyForEligibleUsers
local GetFStringPartyVoiceEligibilityAllowList = require(Parent.SquadsCore.Flags).GetFStringPartyVoiceEligibilityAllowList

function getIsUserWhitelisted(a1)
    -- Line: 18
    -- upvalues: GetFStringPartyVoiceEligibilityAllowList (val)
    -- types: a1: number
    for i in GetFStringPartyVoiceEligibilityAllowList():gmatch("%d+") do
        if tonumber(i) == a1 then
            return true
        end
    end

    return false
end

function useIsAnyOtherUserPartyVoiceEligible()
    -- Line: 27
    -- upvalues: Players (val), useCurrentSquadSelector (val), React (val)
    local UserId

    if not Players.LocalPlayer then
        UserId = 0
    else
        UserId = Players.LocalPlayer.UserId

        if not UserId then
            UserId = 0
        end
    end

    local u7 = useCurrentSquadSelector()
    local v1 = {u7}
    local u13 = React.useMemo(
        function() -- Line: 30; upvalues: u7 (val)
            if u7 then
                return u7.members
            end

            return {}
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 37; upvalues: UserId (val), u13 (val)
            if UserId ~= 0 then
                for i, v in ipairs(u13) do
                    if v.userId ~= UserId then
                        if not v.partyVoiceEligible and not getIsUserWhitelisted(v.userId) then
                            continue
                        end

                        return true
                    end
                end
            end

            return false
        end,
        {UserId, u13}
    )
end

if not GetFFlagEnablePartyVoiceOnlyForEligibleUsers() then
    return function() -- Line: 55
        return true
    end
end

return useIsAnyOtherUserPartyVoiceEligible