-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.IncomingBubbleChatMessageReceived
-- Decompile time: 0.61 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 19; types: a1: table
        return {bubbleChatMessageTable = a1}
    end
)