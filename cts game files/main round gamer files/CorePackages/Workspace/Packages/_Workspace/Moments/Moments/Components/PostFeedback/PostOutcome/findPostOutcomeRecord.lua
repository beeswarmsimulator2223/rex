-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.findPostOutcomeRecord
-- Decompile time: 2.09 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.DataHydration.MomentsStoreTypes)

return function(a1, a2) -- Line: 10; types: a1: table, a2: string
    local v1 = false

    for i, j in a1 do
        if j.correlationId == a2 then
            return j, true
        end

        if j.correlationId ~= nil then
            v1 = true
        end
    end

    if v1 then
        return nil, false
    end

    local v2 = nil
    local v3 = 0
    local v4 = nil
    local v5 = 0

    for k, n in a1 do
        if n.status ~= "Moderated" then
            if n.publishedMoment == nil then
                v2 = n
                v3 = v3 + 1
            else
                v4 = n
                v5 = v5 + 1
            end
        end
    end

    if v3 == 1 then
        return v2, false
    end

    if v3 == 0 and v5 == 1 then
        return v4, false
    end

    return nil, false
end