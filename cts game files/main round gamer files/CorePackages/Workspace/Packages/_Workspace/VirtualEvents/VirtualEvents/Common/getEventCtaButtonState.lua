-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getEventCtaButtonState
-- Decompile time: 2.62 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local PlayButtonStates = require(VirtualEvents.Parent.GamePlayButton).PlayButtonStates

return function(a1) -- Line: 14; upvalues: PlayButtonStates (val)
    local v1 = true

    if a1.playButtonState ~= PlayButtonStates.Playable then
        v1 = a1.playButtonState == PlayButtonStates.PlayableWithParty
    end

    local playabilityStatus = a1.playabilityStatus and a1.playabilityStatus.isPlayable

    return {isJoinEventDisabled = not v1, isRsvpDisabled = not playabilityStatus}
end