-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentTile.truncateWithEllipsis
-- Decompile time: 0.77 ms

return function(a1, a2) -- Line: 3; types: a1: string, a2: number
    local v1 = utf8.offset(a1, a2 + 1)

    if v1 ~= nil and v1 <= #a1 then
        return (string.sub(a1, 1, v1 - 1)) .. "…"
    end

    return a1
end