-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.MarkChannelUnreadForIncomingMessage
-- Decompile time: 0.73 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 14; types: a1: userdata, a2: boolean, a3: string?, a4: boolean?
        return {
            textChatMessage = a1,
            isSenderLocalPlayer = a2,
            channelNameOverride = a3,
            isUniverseChat = a4,
        }
    end
)