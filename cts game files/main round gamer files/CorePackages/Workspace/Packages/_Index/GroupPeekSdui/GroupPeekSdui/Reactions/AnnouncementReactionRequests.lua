-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.Reactions.AnnouncementReactionRequests
-- Decompile time: 0.78 ms

local GroupPeekSdui = script:FindFirstAncestor("GroupPeekSdui")
local Parent = GroupPeekSdui.Parent
local HttpClient = require(Parent.HttpClient)
local getAnnouncementReactionUrl = require(GroupPeekSdui.Reactions.getAnnouncementReactionUrl)

local function requestAnnouncementReaction(a1, a2, a3)
    -- Line: 11
    -- upvalues: HttpClient (val), getAnnouncementReactionUrl (val)
    -- types: a2: string
    return HttpClient.asPromise(
        HttpClient.fetch({
            retry = false,
            method = a2,
            url = getAnnouncementReactionUrl(a1),
            body = {},
            analyticsKey = "groups.announcement-reaction." .. string.lower(a2),
            network = a3,
            decode = function(a1) -- Line: 23
                return nil
            end,
        })
    )
end

return {
    addAnnouncementReaction = function(a1, a2) -- Line: 29; upvalues: requestAnnouncementReaction (val)
        return requestAnnouncementReaction(a1, "POST", a2)
    end,
    removeAnnouncementReaction = function(a1, a2) -- Line: 33; upvalues: requestAnnouncementReaction (val)
        return requestAnnouncementReaction(a1, "DELETE", a2)
    end,
}