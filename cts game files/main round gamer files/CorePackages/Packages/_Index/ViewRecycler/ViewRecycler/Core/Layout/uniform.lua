-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.uniform
-- Decompile time: 2.66 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Layout.LayoutRuntime)

local Types = require(ViewRecycler.Core.Types)
local staticParts = require(ViewRecycler.Core.Layout.staticParts)

return function(a1)
    -- Line: 21
    -- upvalues: Types (val), DataSourceChangeType (val), staticParts (val)
    -- types: a1: table
    assert(0 < a1.itemLength, "Layout.uniform: itemLength must be positive")

    local itemLength = a1.itemLength
    local u12 = a1.spacing or 0
    local u14 = a1.paddingBefore or 0
    local u16 = a1.paddingAfter or 0
    local u17 = itemLength + u12
    local u18 = 0

    return {
        getItemCount = function() -- Line: 32; upvalues: u18 (ref)
            return u18
        end,
        getContentLength = function() -- Line: 36; upvalues: u18 (ref), u14 (val), itemLength (val), u12 (val), u16 (val)
            if u18 == 0 then
                return 0
            end

            return u14 + u18 * itemLength + (u18 - 1) * u12 + u16
        end,
        getIntersectingIndexRange = function(a1, a2)
            -- Line: 59
            -- upvalues: u18 (ref), Types (upval), u14 (val), u17 (val), itemLength (val)
            -- types: a1: number, a2: number
            if u18 ~= 0 and not (a2 <= a1) then
                local v1 = 1
                local v2 = a1 - u14

                if v2 > 0 then
                    v1 = v2 // u17 + 1

                    if u14 + (v1 - 1) * u17 + itemLength <= a1 then
                        v1 = v1 + 1
                    end
                end

                local v3 = a2 - u14

                if v3 <= 0 then
                    return Types.EMPTY_INDEX_RANGE
                end

                local v4 = v3 // u17 + 1

                if a2 <= u14 + (v4 - 1) * u17 then
                    v4 = v4 - 1
                end

                v1 = math.max(1, v1)
                v4 = math.min(u18, v4)

                if v4 < v1 then
                    return Types.EMPTY_INDEX_RANGE
                end

                return {firstIndex = v1, lastIndex = v4}
            end

            return Types.EMPTY_INDEX_RANGE
        end,
        expandIndexRange = function(a1, a2, a3) -- Line: 112; upvalues: staticParts (upval), u18 (ref)
            return staticParts.expandItemRange(a1, a2, a3 or a2, u18)
        end,
        getItemLayout = function(a1) -- Line: 43; upvalues: u14 (val), u17 (val), itemLength (val); types: a1: number
            return {startOffset = u14 + (a1 - 1) * u17, length = itemLength}
        end,
        getItemLayouts = function(a1, a2, a3)
            -- Line: 50
            -- upvalues: u14 (val), u17 (val), itemLength (val)
            -- types: a1: number, a2: number, a3: table
            local v1

            for i = a1, a2 do
                v1 = i - a1 + 1
                a3[v1] = {startOffset = u14 + (i - 1) * u17, length = itemLength}
            end
        end,
        updateItemMeasurement = staticParts.updateItemMeasurementNoop,
        requiresItemMeasurement = staticParts.requiresItemMeasurementFalse,
        applyDataSourceChange = function(a1) -- Line: 95; upvalues: u18 (ref), DataSourceChangeType (upval)
            local v1 = u18

            if a1.type == DataSourceChangeType.Reset then
                u18 = #a1.keys
            elseif a1.type == DataSourceChangeType.Insert then
                u18 = u18 + #a1.keys
            elseif a1.type == DataSourceChangeType.Remove then
                u18 = u18 - #a1.keys
            end

            return u18 ~= v1
        end,
        setViewportCrossAxisLength = staticParts.geometryUnchanged,
        destroy = staticParts.noop,
    }
end