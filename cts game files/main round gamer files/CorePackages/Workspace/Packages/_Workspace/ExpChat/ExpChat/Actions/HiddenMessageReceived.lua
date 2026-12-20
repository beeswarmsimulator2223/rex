-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.HiddenMessageReceived
-- Decompile time: 0.51 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 12; types: a1: userdata
        return {userMessageIntent = a1}
    end
)