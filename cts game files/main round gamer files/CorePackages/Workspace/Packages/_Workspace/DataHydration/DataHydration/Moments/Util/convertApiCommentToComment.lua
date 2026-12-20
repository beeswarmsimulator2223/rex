-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.convertApiCommentToComment
-- Decompile time: 5.25 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local isCanonicalNonzeroUuid = require(script.Parent.isCanonicalNonzeroUuid)

local function decodeReactions(a1) -- Line: 13; upvalues: isCanonicalNonzeroUuid (val)
    if type(a1) == "table" and type(a1.counts) == "table" then
        local v1 = {}
        local v2 = {}
        local v3 = #a1.counts
        local v4 = 0

        for i, j in a1.counts do
            if type(i) == "number"
                and i % 1 == 0
                and not (i < 1)
                and not (v3 < i)
                and type(j) == "table"
                and isCanonicalNonzeroUuid(j.emoteId)
                and type(j.count) == "number"
                and not (j.count < 0)
                and j.count % 1 == 0
                and v2[j.emoteId] == nil then
                v4 = v4 + 1
                v2[j.emoteId] = j.count

                table.insert(
                    v1,
                    {emoteId = j.emoteId, count = j.count}
                )
                continue
            end

            return nil
        end

        if v4 ~= v3 then
            return nil
        end

        if a1.userReaction == nil then
            return {counts = v1, userReaction = nil}
        end

        if type(a1.userReaction) == "table"
            and isCanonicalNonzeroUuid(a1.userReaction.emoteId)
            and not ((v2[a1.userReaction.emoteId] or 0) <= 0) then
            return {counts = v1, userReaction = {emoteId = a1.userReaction.emoteId}}
        end

        return nil
    end

    return nil
end

return function(a1) -- Line: 69; upvalues: decodeReactions (val)
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.commentId) == "string" and a1.commentId ~= "" then
        if type(a1.feedItemId) == "string" and a1.feedItemId ~= "" then
            if type(a1.authorUserId) == "string" and a1.authorUserId ~= "" then
                if type(a1.text) ~= "string" then
                    return nil
                end

                if type(a1.createdAt) == "string" and a1.createdAt ~= "" then
                    if a1.isAuthoredByViewer ~= nil and type(a1.isAuthoredByViewer) ~= "boolean" then
                        return nil
                    end

                    local v1 = {
                        status = "Active",
                        commentId = a1.commentId,
                        feedItemId = a1.feedItemId,
                    }
                    v1.author = {userId = a1.authorUserId}
                    v1.text = a1.text
                    v1.translatedText = if type(a1.translatedText) ~= "string" then
                        nil
                    else
                        if a1.translatedText == "" then
                            nil
                        else
                            if a1.translatedText == a1.text then nil else a1.translatedText
                    v1.createdAt = a1.createdAt
                    v1.isAuthoredByViewer = a1.isAuthoredByViewer == true
                    v1.reactions = if a1.reactions ~= nil then
                        decodeReactions(a1.reactions)
                    else
                        nil

                    return v1
                end

                return nil
            end

            return nil
        end

        return nil
    end

    return nil
end