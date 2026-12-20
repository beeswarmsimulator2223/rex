-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ChatLayoutOffsetsChanged
-- Decompile time: 0.60 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 14; types: a1: table
        return {offsets = a1}
    end
)