-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Rodux.RemoveSduiRootConfig
-- Decompile time: 0.54 ms

return require((script:FindFirstAncestor("ServerDrivenUi")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: string
        return {feedStoreKey = a1}
    end
)