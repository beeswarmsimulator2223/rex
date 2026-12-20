-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.UserInteraction
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 12; types: a1: string
        return {interaction = a1}
    end
)