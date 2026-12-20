-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.grid
-- Decompile time: 7.11 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Layout.LayoutRuntime)

local Types = require(ViewRecycler.Core.Types)
local staticParts = require(ViewRecycler.Core.Layout.staticParts)

return function(a1)
    -- Line: 26
    -- upvalues: Types (val), DataSourceChangeType (val), staticParts (val)
    -- types: a1: table
    assert(0 < a1.itemLength, "Layout.grid: itemLength must be positive")
    assert(a1.crossAxisCount ~= nil ~= (a1.crossAxisItemLength ~= nil), "Layout.grid: provide exactly one of crossAxisCount or crossAxisItemLength")

    local itemLength = a1.itemLength
    local u30 = a1.spacing or 0
    local u32 = a1.paddingBefore or 0
    local u34 = a1.paddingAfter or 0
    local u35 = itemLength + u30
    local u37 = a1.crossAxisCount or 1
    local u38 = 0

    local function rowCount() -- Line: 42; upvalues: u38 (ref), u37 (ref)
        return (math.ceil(u38 / u37))
    end

    return {
        getItemCount = function() -- Line: 46; upvalues: u38 (ref)
            return u38
        end,
        getContentLength = function() -- Line: 50; upvalues: u38 (ref), u37 (ref), u32 (val), itemLength (val), u30 (val), u34 (val)
            local v1 = math.ceil(u38 / u37)

            if v1 == 0 then
                return 0
            end

            return u32 + v1 * itemLength + (v1 - 1) * u30 + u34
        end,
        getIntersectingIndexRange = function(a1, a2)
            -- Line: 68
            -- upvalues: u38 (ref), Types (upval), u32 (val), u35 (val), itemLength (val), u37 (ref)
            -- types: a1: number, a2: number
            if u38 ~= 0 and not (a2 <= a1) then
                local v1 = 1
                local v2 = a1 - u32

                if v2 > 0 then
                    v1 = v2 // u35 + 1

                    if u32 + (v1 - 1) * u35 + itemLength <= a1 then
                        v1 = v1 + 1
                    end
                end

                local v3 = a2 - u32

                if v3 <= 0 then
                    return Types.EMPTY_INDEX_RANGE
                end

                local v4 = v3 // u35 + 1

                if a2 <= u32 + (v4 - 1) * u35 then
                    v4 = v4 - 1
                end

                v1 = math.max(1, v1)
                v4 = math.min(math.ceil(u38 / u37), v4)

                if v4 < v1 then
                    return Types.EMPTY_INDEX_RANGE
                end

                return {
                    firstIndex = (v1 - 1) * u37 + 1,
                    lastIndex = math.min(u38, v4 * u37),
                }
            end

            return Types.EMPTY_INDEX_RANGE
        end,
        expandIndexRange = function(a1, a2, a3) -- Line: 104; upvalues: u37 (ref), u38 (ref); types: a2: number, a3: number?
            local v1 = (a1.firstIndex - 1) // u37 + 1
            local v2 = (a1.lastIndex - 1) // u37 + 1
            v1 = math.max(1, v1 - a2)
            v2 = math.min(math.ceil(u38 / u37), v2 + (a3 or a2))

            return {
                firstIndex = (v1 - 1) * u37 + 1,
                lastIndex = math.min(u38, v2 * u37),
            }
        end,
        getItemLayout = function(a1) -- Line: 58; upvalues: u37 (ref), u32 (val), u35 (val), itemLength (val); types: a1: number
            return {
                startOffset = u32 + ((a1 - 1) // u37 + 1 - 1) * u35,
                length = itemLength,
                crossAxisIndex = (a1 - 1) % u37 + 1,
                crossAxisCount = u37,
            }
        end,
        updateItemMeasurement = staticParts.updateItemMeasurementNoop,
        requiresItemMeasurement = staticParts.requiresItemMeasurementFalse,
        applyDataSourceChange = function(a1) -- Line: 116; upvalues: u38 (ref), DataSourceChangeType (upval)
            local v1 = u38

            if a1.type == DataSourceChangeType.Reset then
                u38 = #a1.keys
            elseif a1.type == DataSourceChangeType.Insert then
                u38 = u38 + #a1.keys
            elseif a1.type == DataSourceChangeType.Remove then
                u38 = u38 - #a1.keys
            end

            return u38 ~= v1
        end,
        setViewportCrossAxisLength = function(a1_2) -- Line: 128; upvalues: a1 (val), u37 (ref); types: a1_2: number
            if a1.crossAxisItemLength == nil then
                return false
            end

            local v1 = math.max(1, a1_2 // a1.crossAxisItemLength)

            if v1 == u37 then
                return false
            end

            u37 = v1

            return true
        end,
        destroy = staticParts.noop,
    }
end