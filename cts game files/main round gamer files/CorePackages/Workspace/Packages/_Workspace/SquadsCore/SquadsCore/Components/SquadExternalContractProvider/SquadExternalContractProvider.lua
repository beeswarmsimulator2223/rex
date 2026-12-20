-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractProvider
-- Decompile time: 6.60 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadExternalContractContext = require(script.Parent.SquadExternalContractContext)

require(script.Parent.SquadContractType)

local SquadViewFlags = require(script.Parent.SquadViewFlags)
local Analytics = require(SquadsCore.Analytics)

require(SquadsCore.Enums.SquadLocationEnum)
require(SquadsCore.Enums.SquadExperienceInviteSource)

local useCurrentSquadId = require(SquadsCore.Hooks).useCurrentSquadId
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableSquadTopBannerWideMode = SharedFlags.FFlagEnableSquadTopBannerWideMode
local FFlagEnableSquadRegroupExperimentation = SharedFlags.FFlagEnableSquadRegroupExperimentation

return function(a1)
    -- Line: 29
    -- upvalues: React (val), SquadViewFlags (val), FFlagEnableSquadTopBannerWideMode (val), Analytics (val)
    -- upvalues: useCurrentSquadId (val), Cryo (val), FFlagEnableSquadRegroupExperimentation (val)
    -- upvalues: SquadExternalContractContext (val)
    -- types: a1: table
    local u5, u6 = React.useState(SquadViewFlags.None)
    local v1 = if not FFlagEnableSquadTopBannerWideMode then
        React.useMemo(
            function() -- Line: 34
                return {
                    disableSquadTopBanner = function(a1, a2) -- Line: 36
                    end,
                    useSquadTopBannerDisabled = function() -- Line: 37
                        return false
                    end,
                }
            end,
            {}
        )
    else
        a1.contract.useSquadTopBannerManager()
    local u21 = React.useMemo(
        Analytics.Analytics,
        {}
    )
    local u23 = useCurrentSquadId()
    local useCallback = React.useCallback
    local v2 = {u23, a1.squadLocation}
    local u32 = {
        closeSquadPrompt = a1.contract.closeSquadPrompt,
        createFriendConversation = a1.contract.createFriendConversation,
        createConversation = a1.contract.createConversation,
        disableSquadTopBanner = v1.disableSquadTopBanner,
        fetchParentChannelDetails = a1.contract.fetchParentChannelDetails,
        fireSquadAnalytics = useCallback(
            function(a1_2, a2) -- Line: 45; upvalues: Cryo (upval), u23 (val), a1 (val), u21 (val)
                u21.fireAnalyticsEvent(
                    a1_2,
                    (Cryo.Dictionary.join(
                        a2,
                        {squadId = u23, squadLocation = a1.squadLocation}
                    ))
                )
            end,
            v2
        ),
        inviteToParentChannel = a1.contract.inviteToParentChannel,
        navigateIntoSquadLobby = a1.contract.navigateIntoSquadLobby,
        removeUserFromParentChannel = a1.contract.removeUserFromParentChannel,
        setSquadPrompt = a1.contract.setSquadPrompt,
        showSearchOverlay = a1.contract.showSearchOverlay,
        squadLocation = a1.squadLocation,
    }
    u32.updateSquadViewFlags = React.useCallback(
        function(a1, a2) -- Line: 68; upvalues: u6 (val); types: a1: number, a2: boolean
            if a2 then
                u6(function(a1_2) -- Line: 70; upvalues: a1 (val)
                    return (bit32.bor(a1_2, a1))
                end)
                return
            end

            u6(function(a1_2) -- Line: 74; upvalues: a1 (val)
                return (bit32.band(a1_2, (bit32.bnot(a1))))
            end)
        end,
        {}
    )
    u32.useGetConversationFromId = a1.contract.useGetConversationFromId
    u32.useIsChatUserMessagesEnabled = a1.contract.useIsChatUserMessagesEnabled
    u32.useParentChannelHasGroupUp = a1.contract.useParentChannelHasGroupUp
    u32.useParentChannelHasSquadAccess = a1.contract.useParentChannelHasSquadAccess
    u32.useParentChannelIsPartyVoiceEligible = a1.contract.useParentChannelIsPartyVoiceEligible
    u32.useParentChannelTitleSelector = a1.contract.useParentChannelTitleSelector
    u32.useSquadRootView = a1.contract.useSquadRootView
    u32.useSquadTopBannerDisabled = v1.useSquadTopBannerDisabled
    u32.useIsChatEnabled = a1.contract.useIsChatEnabled
    u32.useIsLoadingChatSettings = a1.contract.useIsLoadingChatSettings
    local v3 = {u5}
    u32.useSquadViewFlags = React.useCallback(
        function() -- Line: 89; upvalues: u5 (val)
            return u5
        end,
        v3
    )
    u32.shouldShowOSAForConversation = a1.contract.shouldShowOSAForConversation
    u32.showGroupOSADialog = a1.contract.showGroupOSADialog

    if FFlagEnableSquadRegroupExperimentation and a1.contract.createExperienceInvite then
        function u32.createExperienceInvite(a1_2, a2)
            -- Line: 97
            -- upvalues: a1 (val), u32 (val)
            -- types: a1_2: string
            return a1.contract.createExperienceInvite(a1_2, u32, a2)
        end
    end

    return React.createElement(
        SquadExternalContractContext.Provider,
        {value = u32},
        a1.children
    )
end