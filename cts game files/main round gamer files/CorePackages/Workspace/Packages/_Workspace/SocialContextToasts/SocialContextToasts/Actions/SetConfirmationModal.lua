-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.Actions.SetConfirmationModal
-- Decompile time: 0.86 ms

return require((script:FindFirstAncestor("SocialContextToasts")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 5
        return {isConfirmationModalOpen = a1, closeCallback = a2}
    end
)