-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ConfigurationObjectsLoaded
-- Decompile time: 2.25 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13
        local v1 = {}
        local bubbleChatSettings = a1.bubbleChatSettings or {}
        v1.bubbleChatSettings = bubbleChatSettings
        local chatWindowSettings = a1.chatWindowSettings or {}
        v1.chatWindowSettings = chatWindowSettings
        local chatInputBarSettings = a1.chatInputBarSettings or {}
        v1.chatInputBarSettings = chatInputBarSettings
        local channelTabsSettings = a1.channelTabsSettings or {}
        v1.channelTabsSettings = channelTabsSettings

        return v1
    end
)