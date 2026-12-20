-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Flags
-- Decompile time: 1.30 ms

local Parent = script:FindFirstAncestor("Markdown").Parent
local SafeFlags = require(Parent.SafeFlags)
local v1 = {
    FFlagMarkdownUseRobloxProfileParser = SafeFlags.createGetFFlag("MarkdownUseRobloxProfileParser")(),
    FFlagMarkdownDefaultRobloxProfile = SafeFlags.createGetFFlag("MarkdownDefaultRobloxProfile")(),
    FFlagMarkdownCommonMarkTables = SafeFlags.createGetFFlag("MarkdownCommonMarkTables")(),
    FFlagMarkdownFormattingTags = SafeFlags.createGetFFlag("MarkdownFormattingTags")(),
}
local u26 = {}
u26.FFlagMarkdownRecycledInlineLayout = SafeFlags.createGetFFlag("MarkdownRecycledInlineLayout")()
local v2 = {
    __index = function(a1, a2) -- Line: 29; upvalues: u26 (val), Parent (val)
        local v1 = u26[a2]

        if v1 == nil then
            return nil
        end

        if v1 and not require(Parent.RecycledInlineLayout).isSupported then
            warn((("Markdown: %* reads as off: RecycledInlineLayout needs FFlagViewRecyclerReact08."):format(a2)))

            v1 = false
        end

        rawset(a1, a2, v1)

        return v1
    end,
}

setmetatable(v1, v2)

return v1