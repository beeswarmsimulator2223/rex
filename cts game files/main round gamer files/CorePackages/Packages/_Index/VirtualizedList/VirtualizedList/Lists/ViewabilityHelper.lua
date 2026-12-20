-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.ViewabilityHelper
-- Decompile time: 9.16 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local Object = LuauPolyfill.Object
local console = LuauPolyfill.console
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local invariant = require(Parent_2.jsUtils.invariant)
local _isEntirelyVisible = nil
local _getPixelsVisible = nil
local _isViewable = nil
local u21 = {}
u21.__index = u21

function u21.new(a1) -- Line: 146; upvalues: u21 (val), Set (val), Map (val); types: a1: table?
    local v1 = setmetatable(
        {},
        u21
    )

    if a1 == nil then
        a1 = {viewAreaCoveragePercentThreshold = 0}
    end

    v1._hasInteracted = false
    v1._timers = Set.new()
    v1._viewableIndices = {}
    v1._viewableItems = Map.new()
    v1._config = a1

    return v1
end

function u21.dispose(a1) -- Line: 159; upvalues: clearTimeout (val)
    a1._timers:forEach(function(a1) -- Line: 163; upvalues: clearTimeout (upval)
        clearTimeout(a1)
    end)
end

function u21:computeViewableItems(a2, a3, a4, a5, a6)
    -- Line: 168
    -- upvalues: invariant (val), console (val), _isViewable (ref)
    -- types: self: table, a2: number, a3: number, a4: number, a5: function
    local v1, v2, v3, v4, v5
    local itemVisiblePercentThreshold = self._config.itemVisiblePercentThreshold
    local viewAreaCoveragePercentThreshold = self._config.viewAreaCoveragePercentThreshold
    local v6 = if not (viewAreaCoveragePercentThreshold ~= nil) then
        itemVisiblePercentThreshold
    else
        viewAreaCoveragePercentThreshold
    local v7 = false

    if v6 ~= nil then
        v7 = itemVisiblePercentThreshold ~= nil ~= (viewAreaCoveragePercentThreshold ~= nil)
    end

    invariant(v7, "Must set exactly one of itemVisiblePercentThreshold or viewAreaCoveragePercentThreshold")

    local v8 = {}

    if a2 == 0 then
        return v8
    end

    v7 = 0
    local v9 = if not a6 then {first = 1, last = a2} else a6
    local first = v9.first
    local last = v9.last

    if a2 < last then
        console.warn("Invalid render range computing viewability { renderRange = " .. (tostring(a6)) .. ", itemCount = " .. (tostring(a2)) .. " }")
        return {}
    end

    v9 = first
    local v10, v11, v12 = a5, a3, a4

    while v9 <= last do
        v1 = v9
        v2 = v10(v1)

        if v2 then
            v3 = v2.offset - v11
            v4 = v3 + v2.length

            if v3 < v12 and v4 > 0 then
                v7 = v1

                if _isViewable(v5, v6, v3, v4, v12, v2.length) then
                    table.insert(v8, v1)
                end

                v9 = v9 + 1
                continue
            end

            if v7 >= 1 then
                break
            end
        end

        v9 = v9 + 1
    end

    return v8
end

function u21.onUpdate(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 245
    -- upvalues: Array (val), setTimeout (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: function, a6: function, a7: function
    if a1._config.waitForInteraction and not a1._hasInteracted then
        return
    end

    if a2 ~= 0 and a5(1) then
        local u29 = {}

        if a2 then
            u29 = a1:computeViewableItems(a2, a3, a4, a5, a8)
        end

        if #a1._viewableIndices == #u29
            and Array.every(
                a1._viewableIndices,
                function(a1, a2) -- Line: 273; upvalues: u29 (ref)
                    local v1

                    if a1 == u29[a2] then
                        v1 = true
                    else
                        v1 = false
                    end

                    return v1
                end
            ) then
            return
        end

        a1._viewableIndices = u29

        if not a1._config.minimumViewTime then
            a1:_onUpdateSync(u29, a7, a6)
        else
            local u44 = nil
            u44 = setTimeout(
                function() -- Line: 284; upvalues: a1 (val), u44 (ref), u29 (ref), a7 (val), a6 (val)
                    a1._timers:delete(u44)
                    a1:_onUpdateSync(u29, a7, a6)
                end,
                a1._config.minimumViewTime
            )

            a1._timers:add(u44)
        end
    end
end

function u21.resetViewableIndices(a1) -- Line: 300
    a1._viewableIndices = {}
end

function u21.recordInteraction(a1) -- Line: 304
    a1._hasInteracted = true
end

function u21:_onUpdateSync(a2, a3, a4) -- Line: 308; upvalues: Array (val), Map (val), Object (val)
    local v1 = Array.filter(
        a2,
        function(a1) -- Line: 310; upvalues: Array (upval), self (val)
            return Array.includes(self._viewableIndices, a1)
        end
    )
    local _viewableItems = self._viewableItems
    local v2 = Map.new(
        Array.map(
            v1,
            function(a1) -- Line: 314; upvalues: a4 (val)
                local v1 = a4(a1, true)
                return {v1.key, v1}
            end
        )
    )
    local v3 = {}

    for i, v in ipairs(v2:keys()) do
        if not _viewableItems:has(v) then
            table.insert(v3, (v2:get(v)))
        end
    end

    for i2, i3 in ipairs(_viewableItems:keys()) do
        if not v2:has(i3) then
            table.insert(
                v3,
                (Object.assign(
                    {},
                    _viewableItems:get(i3),
                    {isViewable = false}
                ))
            )
        end
    end

    if #v3 > 0 then
        self._viewableItems = v2
        a3({
            viewableItems = Array.from(v2:values()),
            changed = v3,
            viewabilityConfig = self._config,
        })
    end
end

function _isViewable(a1, a2, a3, a4, a5, a6)
    -- Line: 340
    -- upvalues: _isEntirelyVisible (ref), _getPixelsVisible (ref)
    -- types: a1: boolean, a2: number, a3: number, a4: number, a5: number, a6: number
    if _isEntirelyVisible(a3, a4, a5) then
        return true
    end

    local v1 = _getPixelsVisible(a3, a4, a5)
    local v2 = if not a1 then v1 / a6 else v1 / a5

    return a2 <= 100 * v2
end

function _getPixelsVisible(a1, a2, a3) -- Line: 357; types: a1: number, a2: number, a3: number
    return (math.max(0, (math.min(a2, a3)) - math.max(a1, 0)))
end

function _isEntirelyVisible(a1, a2, a3) -- Line: 362; types: a1: number, a2: number, a3: number
    local v1 = false

    if a1 >= 0 then
        v1 = false

        if a2 <= a3 then
            v1 = a1 < a2
        end
    end

    return v1
end

return u21