-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.extractCommentsFromPage
-- Decompile time: 1.20 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.MomentsTypes)

local convertApiCommentToComment = require(DataHydration.Moments.Util.convertApiCommentToComment)

return function(a1) -- Line: 11; upvalues: convertApiCommentToComment (val)
    local v1 = {}

    if type(a1) == "table" and type(a1.comments) == "table" then
        local v2

        for i, j in a1.comments do
            v2 = convertApiCommentToComment(j)

            if v2 ~= nil then
                v1[v2.commentId] = v2
            end
        end

        return v1
    end

    return v1
end