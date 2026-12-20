-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.DevTextBoxEnabledChanged
-- Decompile time: 0.50 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: boolean
        return {enabled = a1}
    end
)