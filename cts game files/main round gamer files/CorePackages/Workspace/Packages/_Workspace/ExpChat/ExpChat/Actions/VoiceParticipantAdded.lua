-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.VoiceParticipantAdded
-- Decompile time: 0.58 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {userId = tostring(a1)}
    end
)