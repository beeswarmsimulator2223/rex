-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.isWhitespaceOnly
-- Decompile time: 0.27 ms

return function(a1) -- Line: 1; types: a1: string
    return string.find(a1, "%S") == nil
end