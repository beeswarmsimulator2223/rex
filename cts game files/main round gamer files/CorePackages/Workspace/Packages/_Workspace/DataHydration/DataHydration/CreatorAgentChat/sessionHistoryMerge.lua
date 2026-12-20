-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.sessionHistoryMerge
-- Decompile time: 3.17 ms

require(script.Parent.types)

local function getSequenceId(a1) -- Line: 7
    local sequenceId = a1.sequenceId

    if typeof(sequenceId) == "number" and sequenceId >= 0 then
        return sequenceId
    end

    return nil
end

return {
    mergeHistoryIntoMap = function(a1, a2, a3) -- Line: 12; types: a1: table, a2: table, a3: table
        local sequenceId, v1
        local v2 = nil
        local v3 = nil
        local v4, v5 = a3, a1

        for i, j in a2, v2, v3 do
            sequenceId = j.sequenceId
            v1 = if typeof(sequenceId) ~= "number" then
                nil
            else
                if not (sequenceId >= 0) then nil else sequenceId

            if v1 ~= nil and v4[v1] == nil then
                v5[v1] = j
            end
        end
    end,
    orderMergedHistoryItems = function(a1, a2) -- Line: 25; types: a1: table, a2: table
        local v1 = table.clone(a1)

        for i, j in a2 do
            v1[i] = j
        end

        local v2 = {}

        for k, n in v1 do
            table.insert(v2, n)
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 39
                local sequenceId = a1.sequenceId
                local v1 = (if typeof(sequenceId) ~= "number" then
                    nil
                else
                    if not (sequenceId >= 0) then nil else sequenceId)
                    or -1
                local sequenceId_2 = a2.sequenceId

                return v1
                    < ((if typeof(sequenceId_2) ~= "number" then
                        nil
                    else
                        if not (sequenceId_2 >= 0) then nil else sequenceId_2)
                        or -1)
            end
        )

        return v2
    end,
    ingestOverlayUpdate = function(a1, a2, a3, a4) -- Line: 48; types: a1: table, a2: table, a4: number
        if typeof(a4) == "number" and not (a4 < 0) then
            local v1 = table.clone(a3)
            v1.sequenceId = a4
            a1[a4] = v1

            return true
        end

        return false
    end,
}