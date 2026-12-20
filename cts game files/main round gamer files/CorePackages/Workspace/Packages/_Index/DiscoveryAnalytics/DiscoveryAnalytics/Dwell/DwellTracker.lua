-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Dwell.DwellTracker
-- Decompile time: 3.97 ms

return {
    new = function(a1) -- Line: 29; types: a1: table
        local u1 = {}
        local u2 = nil

        local function finish(a1, a2, a3, a4) -- Line: 33; types: a1: table, a2: string, a3: number, a4: number
            a1.maxGap = math.max(a1.maxGap, a3 - a1.lastPresent)
            return {view = a1, timestamp = a4, duration = a3 - a1.start, reason = a2}
        end

        return {
            sample = function(a1_2) -- Line: 38; upvalues: a1 (val), u1 (val), u2 (ref); types: a1_2: table
                local maxGap, v1, v2, v3, v4, v5
                local v6 = a1.now()
                local v7 = a1.wallNow()
                local v8 = {}
                local v9 = {}
                local v10 = {}
                local v11 = nil
                local v12 = nil

                for i, j in a1_2, v11, v12 do
                    v1 = a1.getItem(j)

                    if v1 then
                        v2 = a1.identity(v1)

                        if not v8[v2] then
                            v8[v2] = true
                            v3 = u1[v2]

                            if not v3 then
                                v4 = {
                                    count = 1,
                                    maxGap = 0,
                                    item = v1,
                                    cell = j,
                                    uuid = a1.newUuid(),
                                    start = v6,
                                    startTimestamp = v7,
                                    precedingGap = if not u2 then -1 else v6 - u2,
                                    lastPresent = v6,
                                }
                                u1[v2] = v4

                                table.insert(v9, v4)
                            else
                                v3.maxGap = math.max(v3.maxGap, v6 - v3.lastPresent)
                                v3.lastPresent = v6
                                v3.count = v3.count + 1
                                v3.cell = j
                            end
                        end
                    end
                end

                v11 = nil
                v12 = nil

                for k, n in u1, v11, v12 do
                    if not v8[k] then
                        v1 = a1.getItem(n.cell)
                        v2 = if not v1 then
                            "notVisible"
                        else
                            if a1.identity(v1) == k then "notVisible" else "identityChanged"
                        maxGap = n.maxGap
                        v5 = v6 - n.lastPresent
                        n.maxGap = math.max(maxGap, v5)

                        table.insert(
                            v10,
                            {
                                view = n,
                                timestamp = v7,
                                duration = v6 - n.start,
                                reason = v2,
                            }
                        )

                        u1[k] = nil
                    end
                end

                u2 = v6

                if #v10 > 0 then
                    a1.sendEnds(v10)
                end

                if #v9 > 0 then
                    a1.sendStarts(v9)
                end
            end,
            close = function(a1_2) -- Line: 93; upvalues: a1 (val), u1 (val), u2 (ref); types: a1_2: string
                local maxGap, v1
                local v2 = {}
                local v3 = a1.now()
                local v4 = a1.wallNow()

                for i, j in u1 do
                    maxGap = j.maxGap
                    v1 = v3 - j.lastPresent
                    j.maxGap = math.max(maxGap, v1)

                    table.insert(
                        v2,
                        {
                            view = j,
                            timestamp = v4,
                            duration = v3 - j.start,
                            reason = a1_2,
                        }
                    )
                end

                table.clear(u1)

                u2 = nil

                if #v2 > 0 then
                    a1.sendEnds(v2)
                end
            end,
        }
    end,
}