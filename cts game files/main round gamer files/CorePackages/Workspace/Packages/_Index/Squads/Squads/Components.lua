-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components
-- Decompile time: 2.56 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent

return {
    AppSquadEventReceiver = createLazyComponent(function() -- Line: 8
        return (require(script.AppSquadEventReceiver))
    end),
    ScheduledSquadsListSheet = createLazyComponent(function() -- Line: 11
        return (require(script.ScheduledSquads.ScheduledSquadsListSheet))
    end),
    ScheduledSquadsMoreInfoSheet = createLazyComponent(function() -- Line: 14
        return (require(script.ScheduledSquads.ScheduledSquadsMoreInfoSheet))
    end),
    SquadComponentAccessWrapper = createLazyComponent(function() -- Line: 17
        return (require(script.SquadComponentAccessWrapper))
    end),
    SquadInviteFriends = createLazyComponent(function() -- Line: 20
        return (require(script.SquadInviteFriends))
    end),
    SquadJoinButton = createLazyComponent(function() -- Line: 23
        return (require(script.SquadJoinButton))
    end),
    SquadLobby = createLazyComponent(function() -- Line: 26
        return (require(script.SquadLobby))
    end),
    SquadTopBanner = createLazyComponent(function() -- Line: 29
        return (require(script.SquadTopBanner))
    end),
    SquadVoiceAbuseReportScreen = createLazyComponent(function() -- Line: 32
        return (require(script.SquadVoiceAbuseReportScreen))
    end),
}