-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Actions.CurrentSquadUpdated
-- Decompile time: 0.34 ms

return require((script:FindFirstAncestor("RoduxSquads")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = {squad = a1}}
    end
)