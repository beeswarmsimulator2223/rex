-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.ChatInputBarActivatedWhisperMode
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a1: string, a2: userdata
        return {channelName = a1, textChannel = a2}
    end
)