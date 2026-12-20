-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.FillRateHelper
-- Decompile time: 8.69 ms

local Parent_3 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_3.LuauPolyfill)
local console = LuauPolyfill.console
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local u10 = {}
u10.__index = u10

function u10.new() -- Line: 34; upvalues: u10 (val)
    local v1 = setmetatable(
        {},
        u10
    )
    v1.any_blank_count = 0
    v1.any_blank_ms = 0
    v1.any_blank_speed_sum = 0
    v1.mostly_blank_count = 0
    v1.mostly_blank_ms = 0
    v1.pixels_blank = 0
    v1.pixels_sampled = 0
    v1.pixels_scrolled = 0
    v1.total_time_spent = 0
    v1.sample_count = 0

    return v1
end

local u12 = {}
local u13 = 10
local u14 = nil
local u15 = {}
u15.__index = u15

function u15.new(a1) -- Line: 98; upvalues: u15 (val), u10 (val), u14 (ref); types: a1: function
    local v1 = setmetatable(
        {},
        u15
    )
    v1._anyBlankStartTime = nil
    v1._enabled = false
    v1._info = u10.new()
    v1._mostlyBlankStartTime = nil
    v1._samplesStartTime = nil
    v1._getFrameMetrics = a1

    if not u14 then
        v1._enabled = math.random() < 0
    else
        local v2 = u14
        v1._enabled = math.random() < v2
    end

    v1:_resetData()

    return v1
end

function u15.addListener(a1)
    -- Line: 115
    -- upvalues: u14 (ref), console (val), u12 (ref), Array (val)
    -- types: a1: function
    if u14 == nil then
        console.warn("Call `FillRateHelper.setSampleRate` before `addListener`.")
    end

    table.insert(u12, a1)

    return {
        remove = function() -- Line: 121; upvalues: u12 (upval), Array (upval), a1 (val)
            local v1 = u12
            u12 = Array.filter(
                v1,
                function(a1_2) -- Line: 122; upvalues: a1 (upval)
                    return a1 ~= a1_2
                end
            )
        end,
    }
end

function u15.setSampleRate(a1) -- Line: 129; upvalues: u14 (ref); types: a1: number
    u14 = a1
end

function u15.setMinSampleCount(a1) -- Line: 133; upvalues: u13 (ref); types: a1: number
    u13 = a1
end

function u15.activate(a1) -- Line: 137
    if a1._enabled and a1._samplesStartTime == nil then
        a1._samplesStartTime = os.clock()
    end
end

function u15:deactivateAndFlush()
    -- Line: 146
    -- upvalues: u13 (ref), Object (val), Array (val), u12 (ref)
    -- types: self: table
    if not self._enabled then
        return
    end

    local _samplesStartTime = self._samplesStartTime

    if _samplesStartTime == nil then
        return
    end

    if self._info.sample_count < u13 then
        self:_resetData()
        return
    end

    local u17 = Object.assign(
        {},
        self._info,
        {total_time_spent = os.clock() - _samplesStartTime}
    )
    Array.forEach(
        u12,
        function(a1) -- Line: 179; upvalues: u17 (val)
            return a1(u17)
        end
    )

    self:_resetData()
end

function u15.computeBlankness(a1, a2, a3, a4) -- Line: 185; types: a1: table, a2: table, a3: table, a4: table
    if a1._enabled and a2.getItemCount(a2.data) ~= 0 and a1._samplesStartTime ~= nil then
        local v1
        local dOffset = a4.dOffset
        local offset = a4.offset
        local velocity = a4.velocity
        local visibleLength = a4.visibleLength
        local _info = a1._info
        _info.sample_count = _info.sample_count + 1
        local _info_2 = a1._info
        _info_2.pixels_sampled = _info_2.pixels_sampled + math.round(visibleLength)
        local _info_3 = a1._info
        _info_3.pixels_scrolled = _info_3.pixels_scrolled
            + math.round((math.abs(dOffset or 0)))
        local v2 = math.round((math.abs(velocity or 0)) * 1000)
        local v3 = os.clock() * 1000

        if a1._anyBlankStartTime ~= nil then
            local _info_4 = a1._info
            _info_4.any_blank_ms = _info_4.any_blank_ms + (v3 - a1._anyBlankStartTime)
        end

        a1._anyBlankStartTime = nil

        if a1._mostlyBlankStartTime ~= nil then
            local _info_5 = a1._info
            _info_5.mostly_blank_ms = _info_5.mostly_blank_ms + (v3 - a1._mostlyBlankStartTime)
        end

        a1._mostlyBlankStartTime = nil
        local v4 = 0
        local first = a3.first
        local v5 = a1._getFrameMetrics(first)
        local v6 = a3

        while first <= v6.last do
            if v5 and v5.inLayout then
                break
            end

            v5 = v7._getFrameMetrics(first)
            first = first + 1
        end

        if v5 and first > 1 then
            v4 = math.min(visibleLength, (math.max(0, v5.offset - offset)))
        end

        local v8 = 0
        local last = v6.last
        local v9 = v7._getFrameMetrics(last)

        while v6.first <= last do
            if v9 and v9.inLayout then
                break
            end

            v9 = v7._getFrameMetrics(last)
            last = last - 1
        end

        if v9 and last < v10.getItemCount(v10.data) then
            v1 = v9.offset + v9.length
            v8 = math.min(visibleLength, (math.max(0, offset + visibleLength - v1)))
        end

        v1 = math.round(v4 + v8)
        local v11 = v1 / visibleLength

        if not (v11 > 0) then
            if v2 < 0.01 or (math.abs(dOffset or 0)) < 1 then
                v7:deactivateAndFlush()
            end

            return v11
        end

        v7._anyBlankStartTime = v3
        local _info_6 = v7._info
        _info_6.any_blank_speed_sum = _info_6.any_blank_speed_sum + v2
        local _info_7 = v7._info
        _info_7.any_blank_count = _info_7.any_blank_count + 1
        local _info_8 = v7._info
        _info_8.pixels_blank = _info_8.pixels_blank + v1

        if not (v11 > 0.5) then
            return v11
        end

        v7._mostlyBlankStartTime = v3
        local _info_9 = v7._info
        _info_9.mostly_blank_count = _info_9.mostly_blank_count + 1

        return v11
    end

    return 0
end

function u15.enabled(a1) -- Line: 271
    return a1._enabled
end

function u15:_resetData() -- Line: 275; upvalues: u10 (val)
    self._anyBlankStartTime = nil
    self._info = u10.new()
    self._mostlyBlankStartTime = nil
    self._samplesStartTime = nil
end

return u15