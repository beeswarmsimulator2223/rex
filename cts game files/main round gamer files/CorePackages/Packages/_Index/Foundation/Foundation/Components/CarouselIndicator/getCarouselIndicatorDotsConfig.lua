-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CarouselIndicator.getCarouselIndicatorDotsConfig
-- Decompile time: 2.75 ms

local function getOverflowWindowStart(a1) -- Line: 16; types: a1: number
    return (math.max(a1 - 2, 1))
end

local function getDefaultDots(a1, a2, a3) -- Line: 20; types: a1: number, a2: number, a3: number
    local v1 = {}

    for i = 1, a2 do
        table.insert(
            v1,
            {isActive = i == a1, page = i, size = v2}
        )
    end

    return v1
end

local function getOverflowDots(a1, a2, a3, a4, a5)
    -- Line: 34
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    local v1 = {}
    local v2 = a1

    for i = a3, (math.min(a1 + 2, a2)) do
        table.insert(
            v1,
            {
                isActive = i == v2,
                page = i,
                size = if math.abs(i - v2) ~= 2 then v3 else v4,
            }
        )
    end

    return v1
end

return function(a1, a2, a3, a4)
    -- Line: 55
    -- upvalues: getOverflowDots (val), getDefaultDots (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1, v2
    local v3 = math.max(math.floor(a4), 1)
    local v4 = math.clamp(math.floor(a3), 1, v3)
    local v5 = math.min(v3, 5)
    local v6 = v4 - (if not (v3 > 5) then 1 else math.max(v4 - 2, 1)) + 1
    local v7 = if not v1 then
        getDefaultDots(v4, v5, a1)
    else
        getOverflowDots(v4, v3, v2, a1, a2)

    return {activeVisibleIndex = v6, page = v4, dots = v7, count = v3}
end