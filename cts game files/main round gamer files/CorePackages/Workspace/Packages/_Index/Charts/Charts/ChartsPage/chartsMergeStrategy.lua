-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.chartsMergeStrategy
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("Charts").Parent
local FFlagSduiChartsRequestPlaceholders = (require(Parent.SharedFlags)).FFlagSduiChartsRequestPlaceholders

require(Parent.SduiSharedUtilities)

local function hasAnyOverlap(a1, a2) -- Line: 10; types: a1: table?, a2: table
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = {}

        for i, j in a1 do
            v1[j] = true
        end

        for k, n in a2 do
            if v1[n] then
                return true
            end
        end

        return false
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 41
    -- upvalues: FFlagSduiChartsRequestPlaceholders (val), hasAnyOverlap (val)
    -- types: a1: table
    if FFlagSduiChartsRequestPlaceholders and #a1 == 1 and a1[1] == "entry_order" then
        if hasAnyOverlap(a3, a2) then
            return "replace"
        end

        return "append"
    end

    return nil
end