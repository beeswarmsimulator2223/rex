-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.getTextLengthIfValidUtf8
-- Decompile time: 0.28 ms

return function(a1) -- Line: 4; types: a1: string
    if utf8.len(a1) == nil then
        return nil
    end

    return utf8.len(utf8.nfcnormalize(a1))
end