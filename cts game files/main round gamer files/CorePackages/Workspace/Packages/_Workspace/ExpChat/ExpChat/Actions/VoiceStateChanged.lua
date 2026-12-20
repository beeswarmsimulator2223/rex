-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.VoiceStateChanged
-- Decompile time: 0.57 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 13; types: a2: string
        return {userId = tostring(a1), newState = a2}
    end
)