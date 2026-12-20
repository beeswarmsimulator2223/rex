-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.unreadGameDots
-- Decompile time: 2.86 ms

require(script.Parent.types)
return {
    hasReasons = function(a1) -- Line: 41
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1.reasonsVersion ~= nil then
                v1 = 1 <= a1.reasonsVersion
            end
        end

        return v1
    end,
    hasRating = function(a1) -- Line: 6
        local v1 = false

        if a1.reasons ~= nil then
            v1 = table.find(a1.reasons, "content_rating") ~= nil
        end

        return v1
    end,
    showsDot = function(a1, a2, a3) -- Line: 13; types: a2: boolean, a3: boolean
        local reasons = a1.reasons

        if reasons == nil then
            return not a2
        end

        local v1 = nil
        local v2 = nil
        local v3, v4 = a3, a2

        for i, j in reasons, v1, v2 do
            if j ~= "content_rating" then
                if not v4 then
                    return true
                end
            elseif v3 then
                return true
            end
        end

        return false
    end,
    anyShowsDot = function(a1, a2, a3) -- Line: 30; types: a1: table, a2: string?, a3: boolean
        local reasons, v1, v2, v3, v4, v5
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            v5 = j.universeId == a2
            reasons = j.reasons

            if reasons ~= nil then
                v1 = nil
                v2 = nil

                for k, n in reasons, v1, v2 do
                    if n ~= "content_rating" then
                        if v5 then
                            continue
                        else
                            v4 = true
                        end
                    elseif not v3 then
                        continue
                    else
                        v4 = true
                    end

                    if not v4 then
                        break
                    end

                    return true
                end

                v4 = false
            else
                v4 = not v5
            end

            if v4 then
                return true
            end
        end

        return false
    end,
}