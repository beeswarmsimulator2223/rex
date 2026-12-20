-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.sampleWindow
-- Decompile time: 9.21 ms

local v1 = {}

local function isNaN(a1) -- Line: 65; types: a1: number
    return a1 ~= a1
end

function v1.estimateVelocity(a1) -- Line: 74; types: a1: table
    local v1 = #a1

    if v1 < 2 then
        return 0
    end

    local v2 = a1[1]
    local v3 = a1[v1]
    local v4 = v3.time - v2.time

    if not (v4 <= 0) then
        local v5 = v4 ~= v4

        if not v5 then
            v5 = (v3.position - v2.position) / v4

            if v5 ~= v5 then
                return 0
            end

            return v5
        end
    end

    return 0
end

function v1.planTargets(a1, a2, a3, a4) -- Line: 97; types: a1: number, a2: number, a3: table, a4: table
    local granularity = a4.granularity

    if not (a1 ~= a1)
        and not (granularity <= 0)
        and #a4.bands ~= 0
        and not (a4.maxSamples <= 0) then
        local v1 = a4.maxLeadFraction * (a3.max - a3.min)
        local u47 = math.round((a1 + (math.clamp((if not (a2 ~= a2) then a2 else 0) * a4.predictionLead, -v1, v1))) / granularity)

        local function strideForDistance(a1) -- Line: 111; upvalues: a4 (val); types: a1: number
            for i, j in a4.bands do
                if a1 <= j.radius + 1e-09 then
                    return j.stride
                end
            end

            return nil
        end

        local v2 = math.floor(a4.bands[#a4.bands].radius / granularity + 1e-09)
        local u58 = {}
        local u59 = {}

        local function consider(a1)
            -- Line: 126
            -- upvalues: u58 (val), a4 (val), granularity (val), u47 (val), a3 (val), u59 (val)
            -- types: a1: number
            local stride

            if a4.maxSamples <= #u58 then
                return
            end

            local v1 = (math.abs(a1)) * granularity

            for i, j in a4.bands do
                if v1 <= j.radius + 1e-09 then
                    stride = j.stride

                    if stride ~= nil and a1 % stride == 0 then
                        v1 = (u47 + a1) * granularity

                        if not (v1 < a3.min) and not (a3.max < v1) and not u59[v1] then
                            u59[v1] = true
                            table.insert(u58, v1)

                            return
                        end

                        return
                    end

                    return
                end
            end

            stride = nil

            if stride ~= nil and a1 % stride == 0 then
                v1 = (u47 + a1) * granularity

                if not (v1 < a3.min) and not (a3.max < v1) and not u59[v1] then
                    u59[v1] = true
                    table.insert(u58, v1)
                end
            end
        end

        if not (a4.maxSamples <= #u58) then
            local stride
            local v3 = granularity * 0

            for i, j in a4.bands do
                if v3 <= j.radius + 1e-09 then
                    stride = j.stride

                    if stride ~= nil and 0 % stride == 0 then
                        v3 = (u47 + 0) * granularity

                        if not (v3 < a3.min) and not (a3.max < v3) and not u59[v3] then
                            u59[v3] = true
                            table.insert(u58, v3)
                        end
                    end

                    for k = 1, v2 do
                        if a4.maxSamples <= #u58 then
                            break
                        end

                        consider(k)
                        consider(-k)
                    end

                    table.sort(u58)

                    return u58
                end
            end

            stride = nil

            if stride ~= nil and 0 % stride == 0 then
                v3 = (u47 + 0) * granularity

                if not (v3 < a3.min) and not (a3.max < v3) and not u59[v3] then
                    u59[v3] = true
                    table.insert(u58, v3)
                end
            end
        end

        for n = 1, v2 do
            if a4.maxSamples <= #u58 then
                break
            end

            consider(n)
            consider(-n)
        end

        table.sort(u58)

        return u58
    end

    return {}
end

function v1.diff(a1, a2) -- Line: 160; types: a1: table, a2: table
    local v1 = {}
    local v2 = {}

    for i, j in a1 do
        v1[j] = true

        if not a2[j] then
            table.insert(v2, j)
        end
    end

    local v3 = {}

    for k in a2 do
        if not v1[k] then
            table.insert(v3, k)
        end
    end

    table.sort(v3)

    return {fetch = v2, evict = v3}
end

function v1.selectFrameTime(a1, a2) -- Line: 185; types: a1: number, a2: table
    local v1
    local v2 = nil
    local v3 = (1 / 0)

    for i, j in a2 do
        v1 = math.abs(j - a1)

        if v1 < v3 then
            v3 = v1
            v2 = j
        end
    end

    return v2
end

v1.defaultConfig = {
    granularity = 0.2,
    predictionLead = 0.4,
    maxLeadFraction = 0.2,
    maxSamples = 40,
    bands = {{radius = 1, stride = 1}, {radius = 3, stride = 3}, {radius = 8, stride = 8}},
}

return v1