-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Linker.getLinkType
-- Decompile time: 1.02 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local LinkType = require(InlineRichText.Enums.LinkType)
local default = (require(Parent.LinkingProtocol)).LinkingProtocol.default
local u15 = {}
local v1 = {
    isLinkType = function(a1) -- Line: 11; types: a1: string
        return string.match(a1, "^https://") ~= nil
    end,
    type = LinkType.Http,
}
local v2 = {
    isLinkType = function(a1) -- Line: 18; upvalues: default (val); types: a1: string
        local v1, v2 = default:isURLRegistered(a1):await()
        return v1 and v2
    end,
    type = LinkType.LinkingProtocolRegistered,
}
local v3 = {
    isLinkType = function(a1) -- Line: 26; types: a1: string
        return true
    end,
    type = LinkType.Default,
}
u15[1] = v1
u15[2] = v2
u15[3] = v3

return function(a1) -- Line: 33; upvalues: u15 (val), LinkType (val); types: a1: string
    for i, j in u15 do
        if j.isLinkType(a1) then
            return j.type
        end
    end

    return LinkType.Default
end