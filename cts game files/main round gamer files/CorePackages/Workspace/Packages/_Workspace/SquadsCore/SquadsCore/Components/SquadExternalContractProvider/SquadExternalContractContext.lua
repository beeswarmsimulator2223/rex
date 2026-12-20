-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext
-- Decompile time: 4.52 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local SquadRootViewType = require(SquadsCore.Enums.SquadRootViewType)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)

require(SquadsCore.Enums.SquadExperienceInviteSource)

return (React.createContext({
    closeSquadPrompt = function() -- Line: 57
    end,
    createConversation = function(a1, a2, a3, a4) -- Line: 58; upvalues: Promise (val); types: a4: string?
        return function(a1) -- Line: 64; upvalues: Promise (upval)
            return Promise.reject("No createConversation function supplied.")
        end
    end,
    createFriendConversation = function(a1, a2) -- Line: 68; types: a1: string
    end,
    createExperienceInvite = if not SharedFlags.FFlagEnableSquadRegroupExperimentation then
        nil
    else
        function(a1, a2) -- Line: 70; upvalues: Promise (val); types: a1: string
            return function(a1) -- Line: 71; upvalues: Promise (upval)
                return Promise.reject("No createExperienceInvite function supplied.")
            end
        end,
    disableSquadTopBanner = function(a1, a2) -- Line: 76; types: a1: string, a2: boolean
    end,
    fetchParentChannelDetails = function(a1, a2) -- Line: 77
        return nil
    end,
    fireSquadAnalytics = function(a1, a2) -- Line: 80
        return a1, a2
    end,
    inviteToParentChannel = function(a1, a2, a3) -- Line: 83
        return nil
    end,
    navigateIntoSquadLobby = function(a1, a2) -- Line: 86
    end,
    removeUserFromParentChannel = function(a1, a2, a3) -- Line: 87
        return nil
    end,
    setSquadPrompt = function(a1, a2) -- Line: 90
    end,
    showSearchOverlay = function(a1, a2) -- Line: 91
    end,
    squadLocation = SquadLocationEnum.Unknown,
    updateSquadViewFlags = function(a1, a2) -- Line: 93
    end,
    useGetConversationFromId = function(a1) -- Line: 94; types: a1: string
        return nil
    end,
    useIsChatEnabled = function() -- Line: 97
        return false
    end,
    useIsLoadingChatSettings = function() -- Line: 100
        return false
    end,
    useParentChannelHasGroupUp = function(a1) -- Line: 103; types: a1: string
        return false
    end,
    useParentChannelHasSquadAccess = function(a1) -- Line: 106; types: a1: string
        return false
    end,
    useParentChannelIsPartyVoiceEligible = function(a1) -- Line: 109; types: a1: string
        return nil
    end,
    useParentChannelTitleSelector = function(a1) -- Line: 112; types: a1: string
        return ""
    end,
    useSquadRootView = function() -- Line: 115; upvalues: SquadRootViewType (val)
        return SquadRootViewType.None
    end,
    useSquadTopBannerDisabled = function() -- Line: 118
        return false
    end,
    useSquadViewFlags = function() -- Line: 121
        return 0
    end,
    shouldShowOSAForConversation = function() -- Line: 124
        return false
    end,
}))