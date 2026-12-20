-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.PlayerRemoved
-- Decompile time: 0.56 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {userId = tostring(a1)}
    end
)