-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Hooks.useSquadUserDropdownMenuButtons
-- Decompile time: 4.92 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local CrossExperienceVoice = require(Parent.CrossExperienceVoice)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local SharedFlags = dependencies.SharedFlags
local isPresenceJoinable = require(Squads.Common.isPresenceJoinable)
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local Constants = require(Parent.SquadsCore.Constants)
local Hooks = require(Parent.SquadsCore.Hooks)
local useIsLocalPlayerPartyVoiceEligible = Hooks.useIsLocalPlayerPartyVoiceEligible
local useIsUserPartyVoiceEligible = Hooks.useIsUserPartyVoiceEligible
local useIsCurrentSquadPartyVoiceEligible = Hooks.useIsCurrentSquadPartyVoiceEligible
local useBackgroundExperience = CrossExperienceVoice.Hooks.useBackgroundExperience
local useCurrentSquadParentChannelId = Hooks.useCurrentSquadParentChannelId
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice

return function(a1, a2)
    -- Line: 24
    -- upvalues: useLocalUserId (val), GetFFlagEnableCrossExpVoice (val), useBackgroundExperience (val), React (val)
    -- upvalues: useIsLocalPlayerPartyVoiceEligible (val), useIsUserPartyVoiceEligible (val)
    -- upvalues: useIsCurrentSquadPartyVoiceEligible (val), SquadExternalContractContext (val)
    -- upvalues: useCurrentSquadParentChannelId (val), useGetPresenceByUserId (val), isPresenceJoinable (val)
    -- upvalues: Constants (val)
    -- types: a2: boolean
    local u3 = useLocalUserId()
    local u11 = (tostring(u3)) == tostring(a1)
    local u32 = nil
    local u50 = false
    local u63 = false

    if GetFFlagEnableCrossExpVoice() then
        local v1 = if not a1 then nil else tonumber(a1)
        local u25 = useBackgroundExperience()
        local v2 = {u25}
        u32 = React.useMemo(
            function() -- Line: 37; upvalues: u25 (ref)
                if u25 then
                    return u25.voiceChannelId
                end

                return nil
            end,
            v2
        )

        if v1 then
            local v3 = useIsLocalPlayerPartyVoiceEligible()
            local v4 = useIsUserPartyVoiceEligible(v1)
            u50 = useIsCurrentSquadPartyVoiceEligible() == true and v3 and not v4
            u63 = v3 and v2 and v4 and not u11
        end
    end

    local u72 = (React.useContext(SquadExternalContractContext)).useGetConversationFromId((useCurrentSquadParentChannelId()) or "")
    local u82 = useGetPresenceByUserId((tostring(a1)))

    return (React.useMemo(
        function()
            -- Line: 63
            -- upvalues: u50 (ref), isPresenceJoinable (upval), u82 (val), u72 (val), Constants (upval), u3 (val)
            -- upvalues: a2 (val), u32 (ref), u11 (val), u63 (ref)
            local v1 = {VoiceIneligibleButton = u50, JoinButton = isPresenceJoinable(u82)}
            local v2 = u72

            if v2 then
                v2 = false

                if u72.type == Constants.CONVERSATION_CHANNEL_GROUP_TYPE then
                    v2 = u72.initiator == u3
                end
            end

            v1.RemoveUserButton = v2
            v1.ViewProfileButton = not a2
            v1.ReportButton = u32 and not u11
            v1.MuteVoiceButton = u63
            v2 = {}

            for i, j in v1 do
                if j then
                    table.insert(v2, i)
                end
            end

            return v2
        end,
        {u50, a2, u32, u11, u82, u72, u3, u63}
    ))
end