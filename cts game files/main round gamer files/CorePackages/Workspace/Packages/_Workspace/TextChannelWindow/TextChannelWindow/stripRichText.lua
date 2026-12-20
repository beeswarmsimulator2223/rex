-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.stripRichText
-- Decompile time: 0.63 ms

local unescapeRichText = require(script.Parent.unescapeRichText)
return function(a1) -- Line: 4; upvalues: unescapeRichText (val); types: a1: string
    return unescapeRichText((string.gsub(a1, "<[^>]*>", "")))
end