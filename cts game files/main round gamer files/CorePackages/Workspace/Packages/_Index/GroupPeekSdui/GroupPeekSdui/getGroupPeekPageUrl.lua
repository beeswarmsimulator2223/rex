-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.getGroupPeekPageUrl
-- Decompile time: 0.62 ms

local Parent = script:FindFirstAncestor("GroupPeekSdui").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = (require(Parent.Http)).Url

return function(a1) -- Line: 7; upvalues: UrlBuilder (val), Url (val); types: a1: string
    return UrlBuilder.new({path = "v1/groups/{groupId}/pages/peek", base = Url.GROUPS_URL})({groupId = a1})
end