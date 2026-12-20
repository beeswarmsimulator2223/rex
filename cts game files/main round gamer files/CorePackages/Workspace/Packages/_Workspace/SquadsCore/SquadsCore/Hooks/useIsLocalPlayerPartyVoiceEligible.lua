-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useIsLocalPlayerPartyVoiceEligible
-- Decompile time: 2.79 ms

local Parent = (script:FindFirstAncestor("SquadsCore")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useIsUserPartyVoiceEligible = require(script.Parent.useIsUserPartyVoiceEligible)

function useIsLocalPlayerPartyVoiceEligible()
    -- Line: 9
    -- upvalues: useSelector (val), useIsUserPartyVoiceEligible (val)
    local v1 = useSelector(function(a1) -- Line: 10
        if a1 and a1.LocalUserId then
            return tonumber(a1.LocalUserId) or 0
        end

        return 0
    end)
    local v2 = false

    if v1 == 0 then
        v2 = true
    end

    return useIsUserPartyVoiceEligible(v1), v2
end

return useIsLocalPlayerPartyVoiceEligible