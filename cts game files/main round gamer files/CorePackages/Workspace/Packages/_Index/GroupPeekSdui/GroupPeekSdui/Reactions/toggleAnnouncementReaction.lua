-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.Reactions.toggleAnnouncementReaction
-- Decompile time: 0.86 ms

local GroupPeekSdui = script:FindFirstAncestor("GroupPeekSdui")
local Parent = GroupPeekSdui.Parent
local Promise = require(Parent.Promise)

require(Parent.SduiSharedContent)

local AnnouncementReactionRequests = require(GroupPeekSdui.Reactions.AnnouncementReactionRequests)

return function(a1) -- Line: 11; upvalues: Promise (val), AnnouncementReactionRequests (val)
    local v1 = string.split(a1.entityId, "/")

    if #v1 == 3 and table.find(v1, "") == nil then
        local v2 = {
            groupId = v1[1],
            announcementId = v1[2],
            messageId = v1[3],
            emoteId = a1.emoteId,
        }

        if a1.shouldAdd then
            return (AnnouncementReactionRequests.addAnnouncementReaction(v2))
        end

        return (AnnouncementReactionRequests.removeAnnouncementReaction(v2))
    end

    return Promise.reject((("entityId must be groupId/announcementId/messageId: %*"):format(a1.entityId)))
end