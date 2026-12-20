-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.isMessagePreviewable
-- Decompile time: 0.35 ms

return function(a1) -- Line: 7; types: a1: table
    if a1.isPreviewable ~= nil then
        return a1.isPreviewable
    end

    if a1.is_previewable ~= nil then
        return a1.is_previewable
    end

    return false
end