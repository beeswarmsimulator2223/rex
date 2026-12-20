-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.create
-- Decompile time: 3.58 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)

require(ViewRecycler.Core.Layout.LayoutRuntime)

local Types = require(ViewRecycler.Core.Types)
local staticParts = require(ViewRecycler.Core.Layout.staticParts)

return function(a1)
    -- Line: 17
    -- upvalues: Types (val), DataSourceChangeType (val), staticParts (val)
    -- types: a1: table
    local getItemLayout = a1.getItemLayout
    local u2 = 0

    return {
        getItemCount = function() -- Line: 21; upvalues: u2 (ref)
            return u2
        end,
        getContentLength = function() -- Line: 25; upvalues: u2 (ref), getItemLayout (val)
            if u2 == 0 then
                return 0
            end

            local v1 = getItemLayout(u2)

            return v1.startOffset + v1.length
        end,
        getIntersectingIndexRange = function(a1, a2)
            -- Line: 33
            -- upvalues: u2 (ref), Types (upval), getItemLayout (val)
            -- types: a1: number, a2: number
            if u2 ~= 0 and not (a2 <= a1) then
                local v1, v2, v3
                local v4 = 1
                local v5 = u2
                local v6, v7 = a1, a2

                while v4 < v5 do
                    v1 = (v4 + v5) // 2
                    v2 = getItemLayout(v1)

                    if not (v6 < v2.startOffset + v2.length) then
                        v4 = v1 + 1
                    else
                        v5 = v1
                    end
                end

                v1 = v4
                v2 = getItemLayout(v1)

                if v2.startOffset + v2.length <= v6 then
                    return Types.EMPTY_INDEX_RANGE
                end

                v4 = 1
                v5 = u2

                while v4 < v5 do
                    v3 = (v4 + v5 + 1) // 2

                    if not (getItemLayout(v3).startOffset < v7) then
                        v5 = v3 - 1
                    else
                        v4 = v3
                    end
                end

                v3 = v4

                if not (v7 <= getItemLayout(v3).startOffset) and not (v3 < v1) then
                    return {firstIndex = v1, lastIndex = v3}
                end

                return Types.EMPTY_INDEX_RANGE
            end

            return Types.EMPTY_INDEX_RANGE
        end,
        expandIndexRange = function(a1, a2, a3) -- Line: 90; upvalues: staticParts (upval), u2 (ref)
            return staticParts.expandItemRange(a1, a2, a3 or a2, u2)
        end,
        getItemLayout = getItemLayout,
        updateItemMeasurement = staticParts.updateItemMeasurementNoop,
        requiresItemMeasurement = staticParts.requiresItemMeasurementFalse,
        applyDataSourceChange = function(a1) -- Line: 73; upvalues: DataSourceChangeType (upval), u2 (ref)
            if a1.type == DataSourceChangeType.Reset then
                u2 = #a1.keys
            elseif a1.type == DataSourceChangeType.Insert then
                u2 = u2 + #a1.keys
            elseif a1.type == DataSourceChangeType.Remove then
                u2 = u2 - #a1.keys
            end

            return true
        end,
        setViewportCrossAxisLength = staticParts.geometryUnchanged,
        destroy = staticParts.noop,
    }
end