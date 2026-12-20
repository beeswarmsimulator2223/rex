-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.OutgoingMessageSent
-- Decompile time: 0.51 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 13; types: a1: userdata, a2: string?, a3: boolean?
        return {textChatMessage = a1, channelNameOverride = a2, isUniverseChat = a3}
    end
)