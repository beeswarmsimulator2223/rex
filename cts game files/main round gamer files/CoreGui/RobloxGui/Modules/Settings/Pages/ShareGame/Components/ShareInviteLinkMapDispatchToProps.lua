-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareInviteLinkMapDispatchToProps
-- Decompile time: 2.22 ms

local CorePackages = game:GetService("CorePackages")
local ReducerDependencies = require(CorePackages.Workspace.Packages.NotificationsCommon).ReducerDependencies
local ShareLinksNetworking = ReducerDependencies.ShareLinksNetworking
local ShareLinksRodux = ReducerDependencies.ShareLinksRodux

return function(a1) -- Line: 7; upvalues: ShareLinksNetworking (val), ShareLinksRodux (val)
    return {
        fetchShareInviteLink = function() -- Line: 9; upvalues: a1 (val), ShareLinksNetworking (upval), ShareLinksRodux (upval)
            a1(
                ShareLinksNetworking.GenerateLink.API({
                    linkType = ShareLinksRodux.Enums.LinkType.ExperienceInvite.rawValue(),
                })
            )
        end,
    }
end