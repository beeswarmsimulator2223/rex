-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Actions.CurrentExperienceInviteReceived
-- Decompile time: 0.53 ms

return require((script:FindFirstAncestor("RoduxSquads")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 7; types: a1: string, a2: string, a3: string, a4: boolean
        return {
            payload = {
                experienceInviteId = a1,
                membershipEntityId = a2,
                notificationId = a3,
                isInviter = a4,
            },
        }
    end
)