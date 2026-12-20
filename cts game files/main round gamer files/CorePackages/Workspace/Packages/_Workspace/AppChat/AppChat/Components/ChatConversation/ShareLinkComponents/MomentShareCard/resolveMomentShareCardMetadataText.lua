-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.resolveMomentShareCardMetadataText
-- Decompile time: 2.52 ms

local function nonEmpty(a1) -- Line: 1; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

return function(a1, a2, a3) -- Line: 5; types: a1: string?, a2: string?, a3: string?
    local v1 = if a1 == nil then nil else if a1 == "" then nil else a1

    if not v1 then
        v1 = if a2 == nil then nil else if a2 == "" then nil else a2

        if not v1 then
            if a3 ~= nil and a3 ~= "" then
                return a3
            end

            v1 = nil
        end
    end

    return v1
end