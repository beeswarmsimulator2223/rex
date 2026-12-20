-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isGlobalChatMessage
-- Decompile time: 0.57 ms

return function(a1) -- Line: 8; types: a1: table
    local v1 = true

    if a1.isUniverseChat ~= true then
        v1 = a1.channelNameOverride == "RBXGlobal"
    end

    return v1
end