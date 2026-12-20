-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Actions.NavigateIntoChat
-- Decompile time: 0.77 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {screen = a1.screen, params = a1.params}
    end
)