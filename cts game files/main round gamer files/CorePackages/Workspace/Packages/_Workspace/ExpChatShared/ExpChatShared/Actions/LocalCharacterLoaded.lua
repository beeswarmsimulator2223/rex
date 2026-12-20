-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.LocalCharacterLoaded
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: userdata
        return {character = a1}
    end
)