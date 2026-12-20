-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareInviteLinkMapStateToProps
-- Decompile time: 0.63 ms

local CorePackages = game:GetService("CorePackages")
local ReducerDependencies = require(CorePackages.Workspace.Packages.NotificationsCommon).ReducerDependencies
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux

return function(a1) -- Line: 8; upvalues: ShareLinksNetworking (val), ShareLinksRodux (val)
    return {
        shareInviteLink = a1.ShareLinks.Invites.ShareInviteLink,
        fetchShareInviteLinkNetworkStatus = ShareLinksNetworking.GenerateLink.getStatus(
            a1,
            {
                linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
            }
        ),
    }
end