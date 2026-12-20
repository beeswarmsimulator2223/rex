-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.Viewport
-- Decompile time: 15.30 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")

require(ViewRecycler.Core.Layout)

local ReachedThreshold = require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)
local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)
local Types = require(ViewRecycler.Core.Types)
local u43 = table.freeze({firstIndex = 1, lastIndex = 0})

local function resolveOverscan(a1) -- Line: 51; types: a1: number?
    local v1 = a1 or 1
    local v2 = false

    if v1 >= 0 then
        v2 = v1 % 1 == 0
    end

    assert(v2, "Virtualizer: overscan must be a non-negative integer")

    return v1
end

local function validateAlignment(a1) -- Line: 57; upvalues: ScrollAlignment (val)
    local v1 = true

    if a1 ~= ScrollAlignment.Start then
        v1 = true

        if a1 ~= ScrollAlignment.Center then
            v1 = a1 == ScrollAlignment.End
        end
    end

    assert(v1, "Virtualizer: invalid content alignment")
end

local function validateInset(a1) -- Line: 64; types: a1: number
    local v1 = false

    if a1 >= 0 then
        v1 = a1 < (1 / 0)
    end

    assert(v1, "Virtualizer: content insets must be finite non-negative numbers")
end

local function sameRange(a1, a2) -- Line: 68
    local v1 = false

    if a1.firstIndex == a2.firstIndex then
        v1 = a1.lastIndex == a2.lastIndex
    end

    return v1
end

return function(a1)
    -- Line: 72
    -- upvalues: ScrollAlignment (val), ReachedThreshold (val), u43 (val), Types (val), FFlagViewRecyclerReact084 (val)
    -- upvalues: FFlagViewRecyclerReact08 (val)
    -- types: a1: table
    local layout = a1.layout
    local u3 = a1.overscan or 1
    local v1 = false

    if u3 >= 0 then
        v1 = u3 % 1 == 0
    end

    assert(v1, "Virtualizer: overscan must be a non-negative integer")

    local contentAlignment = a1.contentAlignment

    if not contentAlignment then
        contentAlignment = ScrollAlignment.Start
    end

    local endThreshold = a1.endThreshold
    v1 = contentAlignment
    local v2 = true

    if v1 ~= ScrollAlignment.Start then
        v2 = true

        if v1 ~= ScrollAlignment.Center then
            v2 = v1 == ScrollAlignment.End
        end
    end

    assert(v2, "Virtualizer: invalid content alignment")

    if endThreshold ~= nil then
        ReachedThreshold.validate(endThreshold, "Virtualizer: end threshold")
    end

    local u41 = 0
    local u42 = 0
    local u43_2 = 0
    local u44 = 0
    local u45 = 0
    local u46 = 0
    local u47 = 0
    local u48 = u43
    local u49 = u43

    local function metrics()
        -- Line: 91
        -- upvalues: layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref), ScrollAlignment (upval)
        local v1 = layout.getContentLength()
        local v2 = math.max(0, u44 - u41 - u42 - v1)
        local v3 = if contentAlignment ~= ScrollAlignment.End then
            if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
        else
            v2

        return u41 + v1 + u42, u41 + v3
    end

    local v3 = layout.getContentLength()
    local v4 = math.max(0, u44 - u41 - u42 - v3)
    local v5 = if contentAlignment ~= ScrollAlignment.End then
        if contentAlignment ~= ScrollAlignment.Center then 0 else v4 / 2
    else
        v4
    u46 = u41 + v3 + u42
    u47 = u41 + v5

    return {
        setLayout = function(a1)
            -- Line: 125
            -- upvalues: layout (ref), u46 (ref), u47 (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref)
            -- upvalues: ScrollAlignment (upval)
            local v1 = a1.getContentLength()
            local v2 = math.max(0, u44 - u41 - u42 - v1)
            local v3 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
            else
                v2
            local v4 = u41 + v1 + u42
            local v5 = u41 + v3
            u46 = v4
            u47 = v5
        end,
        getLayout = function() -- Line: 129; upvalues: layout (ref)
            return layout
        end,
        setScrollOffset = function(a1) -- Line: 132; upvalues: u43_2 (ref)
            if u43_2 == a1 then
                return false
            end

            u43_2 = a1

            return true
        end,
        scrollTo = function(a1)
            -- Line: 110
            -- upvalues: u43_2 (ref), layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref)
            -- upvalues: ScrollAlignment (upval)
            -- types: a1: number
            assert((math.abs(a1)) < (1 / 0), "Virtualizer: scroll offset must be finite")

            local v1 = layout.getContentLength()
            local v2 = math.max(0, u44 - u41 - u42 - v1)
            local v3 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
            else
                v2
            local v4 = u41 + v1 + u42
            local v5 = u41 + v3
            u43_2 = math.clamp(a1, 0, (math.max(0, v4 - u44)))

            return u43_2
        end,
        clamp = function(a1)
            -- Line: 105
            -- upvalues: layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref), ScrollAlignment (upval)
            -- types: a1: number
            local v1 = layout.getContentLength()
            local v2 = math.max(0, u44 - u41 - u42 - v1)
            local v3 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
            else
                v2
            local v4 = u41 + v1 + u42
            local v5 = u41 + v3

            return (math.clamp(a1, 0, (math.max(0, v4 - u44))))
        end,
        setSize = function(a1, a2)
            -- Line: 141
            -- upvalues: u44 (ref), u45 (ref), u46 (ref), u47 (ref), layout (ref), u41 (ref), u42 (ref)
            -- upvalues: contentAlignment (ref), ScrollAlignment (upval)
            if u44 == a1 and u45 == a2 then
                return false
            end

            u45 = a2
            local v1 = layout.getContentLength()
            local v2 = math.max(0, a1 - u41 - u42 - v1)
            local v3 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
            else
                v2
            local v4 = u41 + v1 + u42
            local v5 = u41 + v3
            u46 = v4
            u47 = v5

            return true
        end,
        setOverscan = function(a1) -- Line: 150; upvalues: u3 (ref)
            local v1 = a1 or 1
            local v2 = false

            if v1 >= 0 then
                v2 = v1 % 1 == 0
            end

            assert(v2, "Virtualizer: overscan must be a non-negative integer")

            u3 = v1
        end,
        setContentAlignment = function(a1)
            -- Line: 153
            -- upvalues: ScrollAlignment (upval), contentAlignment (ref), u46 (ref), u47 (ref), layout (ref), u44 (ref)
            -- upvalues: u41 (ref), u42 (ref)
            local Start = a1 or ScrollAlignment.Start
            local v1 = true

            if Start ~= ScrollAlignment.Start then
                v1 = true

                if Start ~= ScrollAlignment.Center then
                    v1 = Start == ScrollAlignment.End
                end
            end

            assert(v1, "Virtualizer: invalid content alignment")

            if contentAlignment == Start then
                return false
            end

            contentAlignment = Start
            local v2 = layout.getContentLength()
            local v3 = math.max(0, u44 - u41 - u42 - v2)
            local v4 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v3 / 2
            else
                v3
            local v5 = u41 + v2 + u42
            v1 = u41 + v4
            u46 = v5
            u47 = v1

            return true
        end,
        getContentAlignment = function() -- Line: 163; upvalues: contentAlignment (ref)
            return contentAlignment
        end,
        setInsets = function(a1, a2)
            -- Line: 166
            -- upvalues: u41 (ref), u42 (ref), u46 (ref), u47 (ref), layout (ref), u44 (ref), contentAlignment (ref)
            -- upvalues: ScrollAlignment (upval)
            local v1 = false

            if a1 >= 0 then
                v1 = a1 < (1 / 0)
            end

            assert(v1, "Virtualizer: content insets must be finite non-negative numbers")

            v1 = false

            if a2 >= 0 then
                v1 = a2 < (1 / 0)
            end

            assert(v1, "Virtualizer: content insets must be finite non-negative numbers")

            if u41 == a1 and u42 == a2 then
                return false
            end

            u41 = a1
            u42 = a2
            local v2 = layout.getContentLength()
            local v3 = math.max(0, u44 - u41 - u42 - v2)
            local v4 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v3 / 2
            else
                v3
            local v5 = u41 + v2 + u42
            v1 = u41 + v4
            u46 = v5
            u47 = v1

            return true
        end,
        setEndThreshold = function(a1) -- Line: 177; upvalues: ReachedThreshold (upval), endThreshold (ref)
            if a1 ~= nil then
                ReachedThreshold.validate(a1, "Virtualizer: end threshold")
            end

            endThreshold = a1
        end,
        refresh = function()
            -- Line: 101
            -- upvalues: u46 (ref), u47 (ref), layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref)
            -- upvalues: ScrollAlignment (upval)
            local v1 = layout.getContentLength()
            local v2 = math.max(0, u44 - u41 - u42 - v1)
            local v3 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v2 / 2
            else
                v2
            local v4 = u41 + v1 + u42
            local v5 = u41 + v3
            u46 = v4
            u47 = v5
        end,
        updateRanges = function()
            -- Line: 185
            -- upvalues: u43_2 (ref), u44 (ref), u41 (ref), u47 (ref), u42 (ref), layout (ref), Types (upval)
            -- upvalues: u43 (upval), u3 (ref), u48 (ref), u49 (ref)
            local v1 = u43_2
            local v2 = u43_2 + u44
            local v3 = v1 + u41 - u47
            local v4 = math.max(v3, v2 - u42 - u47)
            local v5 = layout.getIntersectingIndexRange(v3, v4)
            v1 = if not Types.isIndexRangeEmpty(v5) then
                layout.expandIndexRange(v5, u3, u3)
            else
                u43
            v4 = u48
            v3 = false

            if v4.firstIndex == v5.firstIndex then
                v3 = v4.lastIndex == v5.lastIndex
            end

            v2 = not v3
            local v6 = u49
            v4 = false

            if v6.firstIndex == v1.firstIndex then
                v4 = v6.lastIndex == v1.lastIndex
            end

            v3 = not v4

            if v2 then
                u48 = table.freeze({firstIndex = v5.firstIndex, lastIndex = v5.lastIndex})
            end

            if v3 then
                u49 = table.freeze({firstIndex = v1.firstIndex, lastIndex = v1.lastIndex})
            end

            return v2, v3
        end,
        getScrollOffset = function() -- Line: 200; upvalues: u43_2 (ref)
            return u43_2
        end,
        getLength = function() -- Line: 203; upvalues: u44 (ref)
            return u44
        end,
        getCrossAxisLength = function() -- Line: 206; upvalues: u45 (ref)
            return u45
        end,
        getContentLength = function() -- Line: 209; upvalues: u46 (ref)
            return u46
        end,
        getContentStartOffset = function() -- Line: 212; upvalues: u47 (ref)
            return u47
        end,
        getVisibleRange = function() -- Line: 215; upvalues: u48 (ref)
            return u48
        end,
        getMountedRange = function() -- Line: 218; upvalues: u49 (ref)
            return u49
        end,
        visibleRangeAt = function(a1, a2)
            -- Line: 116
            -- upvalues: u41 (ref), u47 (ref), u42 (ref), layout (ref)
            -- types: a1: number, a2: number
            local v1 = a1 + u41 - u47
            return layout.getIntersectingIndexRange(v1, (math.max(v1, a2 - u42 - u47)))
        end,
        placedItemLayout = function(a1) -- Line: 222; upvalues: layout (ref), u47 (ref)
            local v1 = layout.getItemLayout(a1)
            return {
                startOffset = v1.startOffset + u47,
                length = v1.length,
                crossAxisIndex = v1.crossAxisIndex,
                crossAxisCount = v1.crossAxisCount,
            }
        end,
        offsetForItem = function(a1, a2)
            -- Line: 231
            -- upvalues: layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref), ScrollAlignment (upval)
            local v1 = layout.getItemCount()

            if v1 == 0 then
                return 0
            end

            local v2 = layout.getItemLayout((math.clamp(a1, 1, v1)))
            local v3 = layout.getContentLength()
            local v4 = math.max(0, u44 - u41 - u42 - v3)
            local v5 = if contentAlignment ~= ScrollAlignment.End then
                if contentAlignment ~= ScrollAlignment.Center then 0 else v4 / 2
            else
                v4
            local v6 = u41 + v3 + u42
            local v7 = u41 + v5

            return (math.clamp(if a2 == ScrollAlignment.Center then v7 + v2.startOffset + v2.length / 2 - u41 - (math.max(0, u44 - u41 - u42)) / 2 else if a2 ~= ScrollAlignment.End then v7 + v2.startOffset - u41 else v7 + v2.startOffset + v2.length - u44 + u42, 0, (math.max(0, v6 - u44))))
        end,
        scrollState = function(a1)
            -- Line: 251
            -- upvalues: u46 (ref), u44 (ref), u43_2 (ref), ReachedThreshold (upval), endThreshold (ref)
            local v1 = math.max(0, u46 - u44 - u43_2)
            local v2 = u43_2 <= 0
            local v3 = v1 <= ReachedThreshold.resolve(endThreshold, u44, 1)

            if a1 ~= nil
                and a1.scrollOffset == u43_2
                and a1.viewportLength == u44
                and a1.contentLength == u46
                and a1.distanceFromEnd == v1
                and a1.atStart == v2
                and a1.atEnd == v3 then
                return a1
            end

            return table.freeze({
                scrollOffset = u43_2,
                viewportLength = u44,
                contentLength = u46,
                distanceFromEnd = v1,
                atStart = v2,
                atEnd = v3,
            })
        end,
        scrollBy = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function(a1)
                    -- Line: 280
                    -- upvalues: u43_2 (ref), layout (ref), u44 (ref), u41 (ref), u42 (ref), contentAlignment (ref)
                    -- upvalues: ScrollAlignment (upval)
                    assert((math.abs(a1)) < (1 / 0), "Virtualizer: scroll delta must be finite")

                    local v1 = u43_2 + a1
                    assert((math.abs(v1)) < (1 / 0), "Virtualizer: scroll offset must be finite")

                    local v2 = layout.getContentLength()
                    local v3 = math.max(0, u44 - u41 - u42 - v2)
                    local v4 = if contentAlignment ~= ScrollAlignment.End then
                        if contentAlignment ~= ScrollAlignment.Center then 0 else v3 / 2
                    else
                        v3
                    local v5 = u41 + v2 + u42
                    local v6 = u41 + v4
                    u43_2 = math.clamp(v1, 0, (math.max(0, v5 - u44)))

                    return u43_2
                end
            else
                nil
        else
            nil,
    }
end