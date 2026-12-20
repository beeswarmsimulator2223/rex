-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Flags
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("MarkdownCore")).Parent
local SafeFlags = require(Parent.SafeFlags)

return {
    FFlagMarkdownAssistantParity = SafeFlags.createGetFFlag("MarkdownAssistantParity")(),
    FFlagMarkdownTables = SafeFlags.createGetFFlag("MarkdownTables2")(),
    FFlagMarkdownTagFallbacks = SafeFlags.createGetFFlag("MarkdownTagFallbacks2")(),
}