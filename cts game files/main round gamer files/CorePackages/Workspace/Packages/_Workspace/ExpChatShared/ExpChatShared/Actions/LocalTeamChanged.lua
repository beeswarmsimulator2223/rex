-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.LocalTeamChanged
-- Decompile time: 0.56 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: userdata
        return {team = a1}
    end
)