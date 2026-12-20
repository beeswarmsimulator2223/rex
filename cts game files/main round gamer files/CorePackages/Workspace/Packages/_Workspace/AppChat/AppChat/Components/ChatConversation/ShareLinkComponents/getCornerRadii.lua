-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.getCornerRadii
-- Decompile time: 0.62 ms

return function(a1, a2) -- Line: 15; types: a1: table, a2: number
    return {
        topLeft = if not a1.topLeft then 0 else a2,
        topRight = if not a1.topRight then 0 else a2,
        bottomLeft = if not a1.bottomLeft then 0 else a2,
        bottomRight = if not a1.bottomRight then 0 else a2,
    }
end