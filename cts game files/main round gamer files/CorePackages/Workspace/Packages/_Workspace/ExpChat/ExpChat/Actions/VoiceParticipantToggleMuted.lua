-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.VoiceParticipantToggleMuted
-- Decompile time: 0.64 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a2: boolean
        return {userId = tostring(a1), isMuted = a2}
    end
)