-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.inviteFriendsBesideSideSheet
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
require(Parent.Signals)

local function getInviteFriendsIntegrationId() -- Line: 8; upvalues: Parent (val)
    return require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends
end

local function getSideSheetStore() -- Line: 12; upvalues: Parent (val)
    return require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false)
end

return {
    getInviteFriendsAreaBesideSideSheet = function(a1) -- Line: 22; upvalues: Parent (val)
        return require(Parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends, a1)
    end,
    isInviteFriendsClaimedBesideSideSheet = function() -- Line: 16; upvalues: Parent (val)
        return (require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).getWindowShownBesideSideSheet(false))
            == require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends
    end,
    releaseInviteFriendsBesideSideSheet = function() -- Line: 29; upvalues: Parent (val)
        local InviteClosed = (require(Parent.InExperienceSideSheetStore.AnalyticsConstants)).Source.InviteClosed
        require(Parent.InExperienceSideSheetStore.releaseWindowBesideSideSheet)(require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends, InviteClosed)
    end,
    dropInviteFriendsClaimBesideSideSheet = function() -- Line: 36; upvalues: Parent (val)
        if (require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).getWindowShownBesideSideSheet(false))
            == require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends then
            require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).setWindowShownBesideSideSheet(nil)
        end
    end,
}