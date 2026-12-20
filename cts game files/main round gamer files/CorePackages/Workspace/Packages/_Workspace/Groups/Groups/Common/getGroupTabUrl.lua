-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.getGroupTabUrl
-- Decompile time: 1.50 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FFlagEnableGroupWebViewAppParam = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local constants = require(Groups.Common.constants)
local u20 = UrlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local u23 = UrlBuilder.fromString("www:communities/{groupId}")

return function(a1, a2)
    -- Line: 11
    -- upvalues: u20 (val), FFlagEnableGroupWebViewAppParam (val), constants (val), u23 (val)
    -- types: a1: string, a2: string?
    if not a2 then
        return u23({groupId = a1})
    end

    local v1 = u20({groupId = a1, tab = a2})

    if FFlagEnableGroupWebViewAppParam then
        return v1 .. constants.WEB_APP_VIEW_PARAM
    end

    return v1
end