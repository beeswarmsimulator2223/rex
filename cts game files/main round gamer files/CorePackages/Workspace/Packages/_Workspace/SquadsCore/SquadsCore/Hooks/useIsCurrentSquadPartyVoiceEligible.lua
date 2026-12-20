-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useIsCurrentSquadPartyVoiceEligible
-- Decompile time: 1.34 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local useCurrentSquadParentChannelId = require(SquadsCore.Hooks.useCurrentSquadParentChannelId)
local React = require(Parent.React)
local GetFFlagEnablePartyVoiceOnlyForUnfilteredThreads = require(SquadsCore.Flags.GetFFlagEnablePartyVoiceOnlyForUnfilteredThreads)

function useIsCurrentSquadPartyVoiceEligible()
    -- Line: 13
    -- upvalues: React (val), SquadExternalContractContext (val), useCurrentSquadParentChannelId (val)
    return (React.useContext(SquadExternalContractContext)).useParentChannelIsPartyVoiceEligible(useCurrentSquadParentChannelId() or "")
end

if not GetFFlagEnablePartyVoiceOnlyForUnfilteredThreads() then
    return function() -- Line: 22
        return true
    end
end

return useIsCurrentSquadPartyVoiceEligible