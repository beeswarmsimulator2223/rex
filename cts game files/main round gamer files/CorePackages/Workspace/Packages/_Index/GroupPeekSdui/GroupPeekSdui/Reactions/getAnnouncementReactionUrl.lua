-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.Reactions.getAnnouncementReactionUrl
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("GroupPeekSdui").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = (require(Parent.Http)).Url

return function(a1) -- Line: 14; upvalues: UrlBuilder (val), Url (val); types: a1: table
    return UrlBuilder.new({
        path = "v1/groups/{groupId}/announcements/{announcementId}/messages/{messageId}/reactions/{emoteId}",
        base = Url.GROUPS_URL,
    })(a1)
end