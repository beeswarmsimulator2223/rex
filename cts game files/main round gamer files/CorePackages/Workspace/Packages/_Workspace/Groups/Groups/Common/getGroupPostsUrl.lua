-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.getGroupPostsUrl
-- Decompile time: 1.14 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local FFlagEnableGroupWebViewAppParam = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local constants = require(Groups.Common.constants)
local u20 = UrlBuilder_3.fromString("www:communities/{groupId}#!/forums/{category}")

return function(a1, a2)
    -- Line: 12
    -- upvalues: u20 (val), FFlagEnableGroupWebViewAppParam (val), constants (val)
    -- types: a1: string, a2: string
    local v1 = u20({groupId = a1, category = ("category-%*"):format(a2)})

    if FFlagEnableGroupWebViewAppParam then
        return v1 .. constants.WEB_APP_VIEW_PARAM
    end

    return v1
end