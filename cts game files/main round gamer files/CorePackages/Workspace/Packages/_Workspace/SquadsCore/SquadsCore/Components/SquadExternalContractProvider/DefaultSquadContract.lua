-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadExternalContractProvider.DefaultSquadContract
-- Decompile time: 3.25 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Promise = require(Parent.Promise)

require(SquadsCore.Enums.SquadExperienceInviteSource)

local SquadRootViewType = require(SquadsCore.Enums.SquadRootViewType)
require(script.Parent.SquadContractType)

local FFlagEnableSquadRegroupExperimentation = (require(Parent.SharedFlags)).FFlagEnableSquadRegroupExperimentation

return {
    closeSquadPrompt = function() -- Line: 16
    end,
    createConversation = function(a1, a2, a3, a4) -- Line: 19; upvalues: Promise (val); types: a4: string?
        return function(a1) -- Line: 25; upvalues: Promise (upval)
            return Promise.reject("No createConversation function supplied.")
        end
    end,
    createFriendConversation = function(a1, a2) -- Line: 29; types: a1: string
    end,
    createExperienceInvite = if not FFlagEnableSquadRegroupExperimentation then
        nil
    else
        function(a1, a2, a3) -- Line: 33; upvalues: Promise (val); types: a1: string
            return function(a1) -- Line: 34; upvalues: Promise (upval)
                return Promise.reject("No createExperienceInvite function supplied.")
            end
        end,
    fetchParentChannelDetails = function(a1, a2) -- Line: 39
        return nil
    end,
    inviteToParentChannel = function(a1, a2, a3) -- Line: 42
        return function(a1) -- Line: 43
            return nil
        end
    end,
    navigateIntoSquadLobby = function(a1, a2) -- Line: 47
    end,
    removeUserFromParentChannel = function(a1, a2, a3) -- Line: 50
        return function(a1) -- Line: 51
            return nil
        end
    end,
    setSquadPrompt = function(a1, a2) -- Line: 55
    end,
    showSearchOverlay = function(a1, a2) -- Line: 58
    end,
    useIsChatEnabled = function() -- Line: 61
        return false
    end,
    useGetConversationFromId = function(a1) -- Line: 64
        return nil
    end,
    useParentChannelHasGroupUp = function(a1) -- Line: 67
        return false
    end,
    useParentChannelHasSquadAccess = function(a1) -- Line: 70
        return false
    end,
    useParentChannelTitleSelector = function(a1) -- Line: 73
        return ""
    end,
    useParentChannelIsPartyVoiceEligible = function(a1) -- Line: 76
        return nil
    end,
    useSquadRootView = function() -- Line: 79; upvalues: SquadRootViewType (val)
        return SquadRootViewType.None
    end,
    useSquadTopBannerManager = function() -- Line: 82
        return {
            disableSquadTopBanner = function(a1, a2) -- Line: 84
            end,
            useSquadTopBannerDisabled = function() -- Line: 85
                return false
            end,
        }
    end,
    useIsChatUserMessagesEnabled = function() -- Line: 90
        return false
    end,
}