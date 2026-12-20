-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.CalloutScoring
-- Decompile time: 3.61 ms

require(script.Parent.ItemAnchors)

local ItemVisibility = require(script.Parent.ItemVisibility)
local u10 = {purchasable = 3, resale = 3, owned = 2, unavailable = 1}

return {
    APPEAR_WEIGHT = 0.45,
    KEEP_WEIGHT = 0.3,
    PIN_WEIGHT = 0.15,
    viewCoverage = function(a1) -- Line: 37; upvalues: ItemVisibility (val); types: a1: table
        local facingWeight, identity, v1, v2, v3
        local v4 = 0

        for i = 0, 71 do
            v1 = i / 72 * 2 * 3.141592653589793
            v2 = Vector3.new(math.sin(v1), 0, -(math.cos(v1)))
            v3 = 0

            for j, k in a1 do
                facingWeight = ItemVisibility.facingWeight
                identity = CFrame.identity
                v3 = math.max(v3, (facingWeight(k, identity, v2, (Vector3.new(0, 0, 0)))))
            end

            if v3 >= 0.6 then
                v4 = v4 + 1
            end
        end

        return v4 / 72
    end,
    priceRanks = function(a1) -- Line: 54; types: a1: table
        local v1 = {}
        local v2 = {}

        for i, j in a1 do
            if not v2[j] then
                v2[j] = true
                table.insert(v1, j)
            end
        end

        table.sort(v1)

        local v3 = {}

        for k, n in v1 do
            v3[n] = k - 1
        end

        local v4 = {}

        for m, i5 in a1 do
            v4[m] = v3[i5]
        end

        return v4
    end,
    score = function(a1, a2, a3, a4) -- Line: 75; upvalues: u10 (val); types: a1: number, a2: string, a3: number, a4: number
        local v1 = a1 * ((1 - a3) * 0.8 + 1)
        return u10[a2] * 10000 + a4 * 2 + v1
    end,
    isLastResort = function(a1) -- Line: 80; types: a1: string
        return a1 == "unavailable"
    end,
    isEligible = function(a1, a2, a3) -- Line: 84; types: a1: number, a2: boolean, a3: boolean
        if a3 then
            return a1 > 0.15
        end

        return (if not a2 then 0.45 else 0.3) <= a1
    end,
}