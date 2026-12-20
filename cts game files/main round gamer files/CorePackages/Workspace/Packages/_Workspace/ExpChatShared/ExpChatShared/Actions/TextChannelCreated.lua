-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.TextChannelCreated
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: userdata
        return {textChannel = a1}
    end
)