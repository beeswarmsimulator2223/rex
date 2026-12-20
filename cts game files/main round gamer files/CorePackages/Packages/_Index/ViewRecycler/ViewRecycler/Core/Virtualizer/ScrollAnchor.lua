-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.ScrollAnchor
-- Decompile time: 37.22 ms

local followedEdge, u70, validate
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScrollPolicy = require(ViewRecycler.Core.Enums.AutoScrollPolicy)
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local Diagnostics = require(ViewRecycler.Core.Diagnostics)

require(ViewRecycler.Core.Virtualizer.ItemSequence)

local ReachedThreshold = require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)
local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)
local Types = require(ViewRecycler.Core.Types)

require(ViewRecycler.Core.Virtualizer.Viewport)

if not FFlagViewRecyclerReact084 then
    u70 = nil
    followedEdge = nil
    validate = nil

    if FFlagViewRecyclerReact08 then
        u70 = 1

        function followedEdge(a1) -- Line: 164; upvalues: AutoScrollPolicy (val), ScrollAlignment (val)
            if a1 == AutoScrollPolicy.WhenAtStart then
                return ScrollAlignment.Start
            end

            if a1 == AutoScrollPolicy.WhenAtEnd then
                return ScrollAlignment.End
            end

            return nil
        end

        function validate(a1)
            -- Line: 173
            -- upvalues: ScrollAlignment (val), followedEdge (ref), ReachedThreshold (val)
            -- types: a1: table
            local initialScrollAlignment = a1.initialScrollAlignment
            local v1 = true

            if initialScrollAlignment ~= nil then
                v1 = true

                if initialScrollAlignment ~= ScrollAlignment.Start then
                    v1 = initialScrollAlignment == ScrollAlignment.End
                end
            end

            assert(v1, "Virtualizer: initialScrollAlignment must be ScrollAlignment.Start or ScrollAlignment.End")

            v1 = true

            if a1.autoScrollOnChange ~= nil then
                v1 = followedEdge(a1.autoScrollOnChange) ~= nil
            end

            assert(v1, "Virtualizer: autoScrollOnChange must be AutoScrollPolicy.WhenAtStart or AutoScrollPolicy.WhenAtEnd")

            if a1.autoScrollThreshold ~= nil then
                ReachedThreshold.validate(a1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
            end
        end
    end
else
    u70 = 1

    function followedEdge(a1) -- Line: 134; upvalues: AutoScrollPolicy (val), ScrollAlignment (val)
        if a1 == AutoScrollPolicy.WhenAtStart then
            return ScrollAlignment.Start
        end

        if a1 == AutoScrollPolicy.WhenAtEnd then
            return ScrollAlignment.End
        end

        return nil
    end

    function validate(a1)
        -- Line: 143
        -- upvalues: ScrollAlignment (val), followedEdge (ref), ReachedThreshold (val)
        -- types: a1: table
        local initialScrollAlignment = a1.initialScrollAlignment
        local v1 = true

        if initialScrollAlignment ~= nil then
            v1 = true

            if initialScrollAlignment ~= ScrollAlignment.Start then
                v1 = initialScrollAlignment == ScrollAlignment.End
            end
        end

        assert(v1, "Virtualizer: initialScrollAlignment must be ScrollAlignment.Start or ScrollAlignment.End")

        v1 = true

        if a1.autoScrollOnChange ~= nil then
            v1 = followedEdge(a1.autoScrollOnChange) ~= nil
        end

        assert(v1, "Virtualizer: autoScrollOnChange must be AutoScrollPolicy.WhenAtStart or AutoScrollPolicy.WhenAtEnd")

        if a1.autoScrollThreshold ~= nil then
            ReachedThreshold.validate(a1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
        end
    end
end

local function projectIndex(a1, a2) -- Line: 192; upvalues: DataSourceChangeType (val); types: a1: number?
    if a1 ~= nil
        and a2.type ~= DataSourceChangeType.Reset
        and a2.type ~= DataSourceChangeType.Reorder then
        if a2.type == DataSourceChangeType.Insert then
            if a2.index <= a1 then
                return a1 + #a2.keys
            end

            return a1
        end

        if a2.type == DataSourceChangeType.Remove then
            if a1 < a2.index then
                return a1
            end

            if a2.index + #a2.keys <= a1 then
                return a1 - #a2.keys
            end

            return nil
        end

        if a2.type == DataSourceChangeType.Move then
            if a1 == a2.fromIndex then
                return a2.toIndex
            end

            if a2.fromIndex < a1 and a1 <= a2.toIndex then
                return a1 - 1
            end

            if a2.toIndex <= a1 and a1 < a2.fromIndex then
                return a1 + 1
            end
        end

        return a1
    end

    return nil
end

return function(a1)
    -- Line: 219
    -- upvalues: FFlagViewRecyclerReact084 (val), validate (ref), FFlagViewRecyclerReact08 (val), ScrollAlignment (val)
    -- upvalues: ReachedThreshold (val), u70 (ref), followedEdge (ref), Types (val), projectIndex (val)
    -- upvalues: Diagnostics (val)
    -- types: a1: table
    local config, distanceFrom, edgeHolds, edgeOffset, followThreshold, hasItems, hold, holdsItemTarget, isLaidOut,
        observe, opensAtInitialEdge, u63, u64, u65
    local viewport = a1.viewport

    if not FFlagViewRecyclerReact084 then
        isLaidOut = nil
        config = nil

        if FFlagViewRecyclerReact08 then
            isLaidOut = a1.isLaidOut
            config = a1.config

            validate(config)
        end
    else
        isLaidOut = a1.isLaidOut
        config = a1.config

        validate(config)
    end

    local u18 = nil
    local u22 = nil

    if not FFlagViewRecyclerReact084 then
        u63 = nil
        u64 = nil
        u65 = nil
        hasItems = nil
        distanceFrom = nil
        edgeOffset = nil
        followThreshold = nil
        hold = nil
        holdsItemTarget = nil
        edgeHolds = nil
        opensAtInitialEdge = nil
        observe = nil

        if FFlagViewRecyclerReact08 then
            u63 = nil
            u64 = false
            u65 = true

            function hasItems() -- Line: 310; upvalues: a1 (val)
                return 0 < a1.getItemSequence().getItemCount()
            end

            function distanceFrom(a1) -- Line: 314; upvalues: viewport (val), ScrollAlignment (upval)
                local v1 = viewport.getScrollOffset()

                if a1 == ScrollAlignment.Start then
                    return v1
                end

                return (math.max(0, (viewport.getContentLength()) - (viewport.getLength()) - v1))
            end

            function edgeOffset(a1) -- Line: 322; upvalues: ScrollAlignment (upval), viewport (val)
                if a1 == ScrollAlignment.Start then
                    return 0
                end

                return (math.max(0, (viewport.getContentLength()) - (viewport.getLength())))
            end

            function followThreshold()
                -- Line: 328
                -- upvalues: ReachedThreshold (upval), config (ref), viewport (val), u70 (upval)
                return ReachedThreshold.resolve(config.autoScrollThreshold, viewport.getLength(), u70)
            end

            function hold(a1) -- Line: 336; upvalues: u64 (ref), u63 (ref)
                u64 = u64 and a1 == u63
                u63 = a1
            end

            function holdsItemTarget() -- Line: 341; upvalues: u18 (ref)
                local v1 = false

                if u18 ~= nil then
                    v1 = u18.kind == "itemTarget"
                end

                return v1
            end

            function edgeHolds() -- Line: 345; upvalues: u63 (ref), holdsItemTarget (ref)
                local v1 = false

                if u63 ~= nil then
                    v1 = not holdsItemTarget()
                end

                return v1
            end

            function opensAtInitialEdge()
                -- Line: 351
                -- upvalues: u65 (ref), config (ref), hasItems (ref), isLaidOut (ref)
                local v1 = u65

                if v1 then
                    v1 = false

                    if config.initialScrollAlignment ~= nil then
                        v1 = hasItems() and isLaidOut()
                    end
                end

                return v1
            end

            function observe()
                -- Line: 355
                -- upvalues: followThreshold (ref), u63 (ref), distanceFrom (ref), followedEdge (upval), config (ref)
                -- upvalues: hold (ref)
                local v1 = followThreshold()
                local v2 = u63

                if v2 ~= nil and distanceFrom(v2) <= v1 then
                    return
                end

                local v3 = followedEdge(config.autoScrollOnChange)
                hold(if v3 == nil then nil else if not (distanceFrom(v3) <= v1) then nil else v3)
            end
        end
    else
        u63 = nil
        u64 = false
        u65 = true
        u22 = false

        function hasItems() -- Line: 248; upvalues: a1 (val)
            return 0 < a1.getItemSequence().getItemCount()
        end

        function distanceFrom(a1) -- Line: 252; upvalues: viewport (val), ScrollAlignment (upval)
            local v1 = viewport.getScrollOffset()

            if a1 == ScrollAlignment.Start then
                return v1
            end

            return (math.max(0, (viewport.getContentLength()) - (viewport.getLength()) - v1))
        end

        function edgeOffset(a1) -- Line: 260; upvalues: ScrollAlignment (upval), viewport (val)
            if a1 == ScrollAlignment.Start then
                return 0
            end

            return (math.max(0, (viewport.getContentLength()) - (viewport.getLength())))
        end

        function followThreshold()
            -- Line: 266
            -- upvalues: ReachedThreshold (upval), config (ref), viewport (val), u70 (upval)
            return ReachedThreshold.resolve(config.autoScrollThreshold, viewport.getLength(), u70)
        end

        function hold(a1) -- Line: 270; upvalues: u64 (ref), u63 (ref)
            u64 = u64 and a1 == u63
            u63 = a1
        end

        function holdsItemTarget() -- Line: 275; upvalues: u18 (ref)
            local v1 = false

            if u18 ~= nil then
                v1 = u18.kind == "itemTarget"
            end

            return v1
        end

        function edgeHolds() -- Line: 279; upvalues: u63 (ref), holdsItemTarget (ref)
            local v1 = false

            if u63 ~= nil then
                v1 = not holdsItemTarget()
            end

            return v1
        end

        function opensAtInitialEdge() -- Line: 285; upvalues: u65 (ref), config (ref), hasItems (ref), isLaidOut (ref)
            local v1 = u65

            if v1 then
                v1 = false

                if config.initialScrollAlignment ~= nil then
                    v1 = hasItems() and isLaidOut()
                end
            end

            return v1
        end

        function observe()
            -- Line: 289
            -- upvalues: followThreshold (ref), u63 (ref), distanceFrom (ref), followedEdge (upval), config (ref)
            -- upvalues: hold (ref)
            local v1 = followThreshold()
            local v2 = u63

            if v2 ~= nil and distanceFrom(v2) <= v1 then
                return
            end

            local v3 = followedEdge(config.autoScrollOnChange)
            hold(if v3 == nil then nil else if not (distanceFrom(v3) <= v1) then nil else v3)
        end
    end

    local function findKeyIndex(a1_2, a2) -- Line: 367; upvalues: a1 (val); types: a1_2: string, a2: number?
        local v1 = a1.getItemSequence()
        local v2 = v1.getItemCount()

        if a2 ~= nil and a2 >= 1 and a2 <= v2 and v1.getItemKey(a2) == a1_2 then
            return a2
        end

        for i = 1, v2 do
            if v1.getItemKey(i) == a1_2 then
                return i
            end
        end

        return nil
    end

    local function captureViewport(a1_2, a2)
        -- Line: 381
        -- upvalues: a1 (val), viewport (val), Types (upval)
        -- types: a1_2: number, a2: number?
        local v1 = a1.getItemSequence()
        local v2 = v1.getItemCount()
        local v3 = viewport.getLength()

        if v2 ~= 0 and not (v3 <= 0) then
            local v4
            local firstIndex = a2

            if firstIndex == nil then
                v4 = viewport.visibleRangeAt(a1_2, a1_2 + v3)

                if Types.isIndexRangeEmpty(v4) then
                    return nil
                end

                firstIndex = v4.firstIndex
                local isItemMeasured = viewport.getLayout().isItemMeasured

                if isItemMeasured ~= nil then
                    for i = v4.firstIndex, (math.min(v4.lastIndex, v2)) do
                        if isItemMeasured(i) then
                            firstIndex = i
                            break
                        end
                    end
                end
            end

            v4 = math.clamp(firstIndex, 1, v2)
            local v5 = viewport.placedItemLayout(v4)

            return {
                kind = "viewport",
                key = v1.getItemKey(v4),
                indexHint = v4,
                viewportCoordinate = v5.startOffset - a1_2,
                itemLength = v5.length,
                scrollOffset = a1_2,
                viewportLength = v3,
            }
        end

        return nil
    end

    local function captureEvidence() -- Line: 422; upvalues: viewport (val), Types (upval), a1 (val)
        local v1
        local v2 = viewport.getScrollOffset()
        local v3 = viewport.getLength()
        local v4 = viewport.getVisibleRange()

        if Types.isIndexRangeEmpty(v4) then
            return nil
        end

        local v5 = a1.getItemSequence()
        local v6 = v5.getItemCount()
        local v7 = {}

        for i = v4.firstIndex, (math.min(v4.lastIndex, v6)) do
            v1 = viewport.placedItemLayout(i)
            table.insert(
                v7,
                {
                    key = v5.getItemKey(i),
                    viewportCoordinate = v1.startOffset - v2,
                    itemLength = v1.length,
                }
            )
        end

        return {scrollOffset = v2, viewportLength = v3, items = v7}
    end

    local function prepareDataChange(a1_2, a2)
        -- Line: 443
        -- upvalues: u18 (ref), projectIndex (upval), findKeyIndex (val), a1 (val)
        -- types: a2: table?
        local v1 = u18

        if v1 == nil then
            return
        end

        local indexHint = v1.indexHint
        local v2 = nil
        local v3 = nil

        for i, j in a1_2.changes, v2, v3 do
            indexHint = projectIndex(indexHint, j)
        end

        v1.indexHint = indexHint

        if v1.kind ~= "itemTarget" and findKeyIndex(v1.key, indexHint) == nil then
            if a2 ~= nil and 0 < a2.viewportLength then
                local key, v4, v5
                v2 = nil
                v3 = nil
                local v6 = a2

                for k, n in a2.items, v2, v3 do
                    key = n.key
                    v4 = a1.getItemSequence()

                    for m = 1, (v4.getItemCount()) do
                        if v4.getItemKey(m) == key then
                            if m == nil then
                                break
                            end

                            u18 = {
                                kind = "viewport",
                                key = n.key,
                                indexHint = v5,
                                viewportCoordinate = n.viewportCoordinate,
                                itemLength = n.itemLength,
                                scrollOffset = v6.scrollOffset,
                                viewportLength = v6.viewportLength,
                            }

                            return
                        end
                    end

                    v5 = nil

                    if v5 ~= nil then
                        u18 = {
                            kind = "viewport",
                            key = n.key,
                            indexHint = v5,
                            viewportCoordinate = n.viewportCoordinate,
                            itemLength = n.itemLength,
                            scrollOffset = v6.scrollOffset,
                            viewportLength = v6.viewportLength,
                        }
                        return
                    end
                end
            end

            u18 = nil
        end
    end

    local function resolve(a1_2)
        -- Line: 478
        -- upvalues: u18 (ref), captureViewport (val), viewport (val), findKeyIndex (val), Diagnostics (upval)
        -- upvalues: FFlagViewRecyclerReact084 (upval), config (ref), FFlagViewRecyclerReact08 (upval), a1 (val)
        -- types: a1_2: table
        local v1, v2, v3, v4, v5
        local v6 = u18

        if v6 == nil then
            u18 = captureViewport(viewport.getScrollOffset(), nil)
            return nil
        end

        local v7 = findKeyIndex(v6.key, v6.indexHint)

        if v7 == nil then
            u18 = captureViewport(viewport.getScrollOffset(), nil)
            return nil
        end

        local source = a1_2.source
        local v8 = viewport.getScrollOffset()

        if v6.kind == "itemTarget" then
            v6.indexHint = v7
            source = Diagnostics.ScrollCorrectionSource.ProgrammaticScroll
            v1 = viewport.offsetForItem(v7, v6.alignment) - v8
            v1 = viewport.clamp(v8 + v1) - v8

            if v6.kind == "viewport" then
                v2 = v8 + (if not ((math.abs(v1)) < 1) then v1 else 0)
                v3 = viewport.placedItemLayout(v7)
                v4 = v3.startOffset - v2
                v5 = viewport.getLength()
                u18 = if not (v4 < v5) or not (0 < v4 + v3.length) then
                    captureViewport(v2, nil)
                else
                    {
                        kind = "viewport",
                        key = v6.key,
                        indexHint = v7,
                        viewportCoordinate = v4,
                        itemLength = v3.length,
                        scrollOffset = v2,
                        viewportLength = v5,
                    }
            end

            if (math.abs(v1)) < 1 then
                return nil
            end

            return {delta = v1, source = source}
        end

        local preserveScrollPositionOnChange = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                a1.shouldPreserveUserPosition()
            else
                config.preserveScrollPositionOnChange
        else
            config.preserveScrollPositionOnChange

        if not preserveScrollPositionOnChange then
            u18 = captureViewport(v8, nil)
            return nil
        end

        v6.indexHint = v7
        v2 = viewport.placedItemLayout(v7).startOffset - v8
        v3 = a1_2.startInsetDelta or 0
        v1 = v2 - v6.viewportCoordinate - v3

        if a1_2.preserveStartAnchor and v8 > 0 then
            v1 = v1 + v3
        end

        v1 = viewport.clamp(v8 + v1) - v8

        if v6.kind == "viewport" then
            v2 = v8 + (if not ((math.abs(v1)) < 1) then v1 else 0)
            v3 = viewport.placedItemLayout(v7)
            v4 = v3.startOffset - v2
            v5 = viewport.getLength()
            u18 = if not (v4 < v5) or not (0 < v4 + v3.length) then
                captureViewport(v2, nil)
            else
                {
                    kind = "viewport",
                    key = v6.key,
                    indexHint = v7,
                    viewportCoordinate = v4,
                    itemLength = v3.length,
                    scrollOffset = v2,
                    viewportLength = v5,
                }
        end

        if (math.abs(v1)) < 1 then
            return nil
        end

        return {delta = v1, source = source}
    end

    return {
        configure = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                nil
            else
                function(a1) -- Line: 559; upvalues: validate (upval), config (ref)
                    validate(a1)

                    config = a1
                end
        else
            function(a1) -- Line: 554; upvalues: validate (upval), config (ref)
                validate(a1)

                config = a1
            end,
        setItemTarget = function(a1_2, a2) -- Line: 564; upvalues: a1 (val), u18 (ref), ScrollAlignment (upval)
            local v1 = a1.getItemSequence()
            local v2 = v1.getItemCount()

            if v2 == 0 then
                u18 = nil
                return
            end

            local v3 = math.clamp(a1_2, 1, v2)
            u18 = {
                kind = "itemTarget",
                key = v1.getItemKey(v3),
                indexHint = v3,
                alignment = a2 or ScrollAlignment.Start,
            }
        end,
        setViewport = function(a1) -- Line: 539; upvalues: u18 (ref), captureViewport (val); types: a1: number
            local v1 = u18

            if v1 ~= nil and v1.kind == "viewport" then
                local v2 = v1.viewportCoordinate - (a1 - v1.scrollOffset)

                if v2 < v1.viewportLength and 0 < v2 + v1.itemLength then
                    v1.viewportCoordinate = v2
                    v1.scrollOffset = a1

                    return
                end
            end

            u18 = captureViewport(a1, nil)
        end,
        observeHost = function(a1)
            -- Line: 580
            -- upvalues: FFlagViewRecyclerReact084 (upval), holdsItemTarget (ref), FFlagViewRecyclerReact08 (upval)
            -- upvalues: u18 (ref), captureViewport (val)
            local v1

            if FFlagViewRecyclerReact084 then
                v1 = not holdsItemTarget()
            elseif not FFlagViewRecyclerReact08 then
                v1 = true

                if u18 ~= nil then
                    v1 = u18.kind == "viewport"
                end
            else
                v1 = not holdsItemTarget()
            end

            if v1 then
                v1 = u18

                if v1 ~= nil and v1.kind == "viewport" then
                    local v2 = v1.viewportCoordinate - (a1 - v1.scrollOffset)

                    if v2 < v1.viewportLength and 0 < v2 + v1.itemLength then
                        v1.viewportCoordinate = v2
                        v1.scrollOffset = a1

                        return
                    end
                end

                u18 = captureViewport(a1, nil)
            end
        end,
        scrolledProgrammatically = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                nil
            else
                function(a1) -- Line: 600; upvalues: u65 (ref), u63 (ref), u64 (ref)
                    u65 = false

                    if a1 ~= nil then
                        u63 = a1
                        u64 = true
                    end
                end
        else
            function(a1) -- Line: 592; upvalues: u65 (ref), u63 (ref), u64 (ref)
                u65 = false

                if a1 ~= nil then
                    u63 = a1
                    u64 = true
                end
            end,
        beginMotion = if not FFlagViewRecyclerReact084 then
            nil
        else
            function()
                -- Line: 609
                -- upvalues: u65 (ref), u63 (ref), u64 (ref), u22 (ref), holdsItemTarget (ref), u18 (ref)
                -- upvalues: captureViewport (val), viewport (val)
                u65 = false
                u63 = nil
                u64 = false
                u22 = true

                if holdsItemTarget() then
                    u18 = captureViewport(viewport.getScrollOffset(), nil)
                end
            end,
        endMotion = if not FFlagViewRecyclerReact084 then
            nil
        else
            function() -- Line: 620; upvalues: u22 (ref)
                u22 = false
            end,
        restore = function(a1, a2) -- Line: 624; upvalues: findKeyIndex (val), u18 (ref), captureViewport (val)
            u18 = captureViewport(a2, if a1.anchorKey ~= nil then findKeyIndex(a1.anchorKey, a1.anchorIndex) else nil)
        end,
        snapshotOffset = function(a1) -- Line: 630; upvalues: findKeyIndex (val), viewport (val)
            if a1.anchorKey ~= nil then
                local v1 = findKeyIndex(a1.anchorKey, a1.anchorIndex)

                if v1 ~= nil then
                    return viewport.placedItemLayout(v1).startOffset + a1.offsetWithinItem
                end
            end

            return a1.fallbackScrollOffset
        end,
        preserve = function(a1, a2)
            -- Line: 639
            -- upvalues: FFlagViewRecyclerReact084 (upval), followedEdge (upval), config (ref), u22 (ref)
            -- upvalues: distanceFrom (ref), followThreshold (ref), FFlagViewRecyclerReact08 (upval)
            -- upvalues: prepareDataChange (val), captureEvidence (val), holdsItemTarget (ref), opensAtInitialEdge (ref)
            -- upvalues: hold (ref), u64 (ref), resolve (val), edgeHolds (ref), viewport (val), u18 (ref)
            -- upvalues: captureViewport (val)
            local dataSourceChange, v1, v2, v3, v4, v5, v6

            if not FFlagViewRecyclerReact084 then
                dataSourceChange = nil
                v1 = nil
                v2 = nil

                if FFlagViewRecyclerReact08 then
                    dataSourceChange = a1.dataSourceChange
                    v1 = followedEdge(config.autoScrollOnChange)
                    v3 = false

                    if dataSourceChange ~= nil then
                        v3 = false

                        if v1 ~= nil then
                            v3 = (distanceFrom(v1)) <= followThreshold()
                        end
                    end

                    v2 = v3
                end
            else
                dataSourceChange = a1.dataSourceChange
                v1 = followedEdge(config.autoScrollOnChange)
                v3 = false

                if dataSourceChange ~= nil then
                    v3 = not u22

                    if v3 then
                        v3 = false

                        if v1 ~= nil then
                            v3 = (distanceFrom(v1)) <= followThreshold()
                        end
                    end
                end

                v2 = v3
            end

            if (if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then a1.dataSourceChange else dataSourceChange
            else
                dataSourceChange)
                ~= nil then
                prepareDataChange(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then a1.dataSourceChange else dataSourceChange else dataSourceChange, (captureEvidence()))
            end

            a2()

            if FFlagViewRecyclerReact084 then
                if dataSourceChange ~= nil and not holdsItemTarget() and not opensAtInitialEdge() then
                    if v2 then
                        hold(v1)
                    elseif not u64 then
                        hold(nil)
                    end
                end

                v3 = resolve(a1)

                if v3 == nil then
                    return v3
                end

                if not edgeHolds() and not opensAtInitialEdge() then
                    return v3
                end

                v4 = viewport.getScrollOffset()
                v5 = u18

                if v5 == nil or v5.kind ~= "viewport" then
                    u18 = captureViewport(v4, nil)
                else
                    v6 = v5.viewportCoordinate - (v4 - v5.scrollOffset)

                    if not (v6 < v5.viewportLength) or not (0 < v6 + v5.itemLength) then
                        u18 = captureViewport(v4, nil)
                    else
                        v5.viewportCoordinate = v6
                        v5.scrollOffset = v4
                    end
                end

                return nil
            end

            if not FFlagViewRecyclerReact08 then
                return (resolve(a1))
            end

            if dataSourceChange ~= nil and not holdsItemTarget() and not opensAtInitialEdge() then
                if v2 then
                    hold(v1)
                elseif not u64 then
                    hold(nil)
                end
            end

            v3 = resolve(a1)

            if v3 == nil then
                return v3
            end

            if not edgeHolds() and not opensAtInitialEdge() then
                return v3
            end

            v4 = viewport.getScrollOffset()
            v5 = u18

            if v5 == nil or v5.kind ~= "viewport" then
                u18 = captureViewport(v4, nil)
            else
                v6 = v5.viewportCoordinate - (v4 - v5.scrollOffset)

                if not (v6 < v5.viewportLength) or not (0 < v6 + v5.itemLength) then
                    u18 = captureViewport(v4, nil)
                else
                    v5.viewportCoordinate = v6
                    v5.scrollOffset = v4
                end
            end

            return nil
        end,
        settle = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                nil
            else
                function(a1, a2)
                    -- Line: 764
                    -- upvalues: u65 (ref), hasItems (ref), isLaidOut (ref), config (ref), hold (ref), edgeOffset (ref)
                    -- upvalues: u63 (ref), edgeHolds (ref), holdsItemTarget (ref), viewport (val), observe (ref)
                    if u65 and hasItems() and isLaidOut() then
                        u65 = false
                        local initialScrollAlignment = config.initialScrollAlignment

                        if initialScrollAlignment ~= nil then
                            hold(initialScrollAlignment)
                            a2(edgeOffset(initialScrollAlignment))

                            return
                        end
                    end

                    local v1 = u63

                    if a1.dataChange ~= nil then
                        if v1 ~= nil and edgeHolds() then
                            a2(edgeOffset(v1))
                        end

                        return
                    end

                    local v2 = isLaidOut()
                    local v3 = nil

                    if a1.contentLengthChanged and v1 ~= nil and edgeHolds() then
                        v3 = edgeOffset(v1)
                    end

                    if a1.replaced then
                        v3 = 0
                    end

                    if a1.viewportChanged then
                        local keptDistanceFromEnd = a1.keptDistanceFromEnd

                        if not v2 or v1 == nil then
                            if keptDistanceFromEnd ~= nil and not holdsItemTarget() then
                                v3 = viewport.getContentLength() - viewport.getLength()
                                    - keptDistanceFromEnd
                            end
                        elseif edgeHolds() then
                            v3 = edgeOffset(v1)
                        elseif keptDistanceFromEnd ~= nil and not holdsItemTarget() then
                            v3 = viewport.getContentLength() - viewport.getLength()
                                - keptDistanceFromEnd
                        end
                    end

                    if v3 ~= nil then
                        a2(v3)
                    end

                    if v2 then
                        if a1.replaced or a1.viewportChanged or a1.scrollMoved then
                            observe()
                        end
                    end
                end
        else
            function(a1, a2)
                -- Line: 720
                -- upvalues: u65 (ref), hasItems (ref), isLaidOut (ref), config (ref), hold (ref), edgeOffset (ref)
                -- upvalues: u63 (ref), edgeHolds (ref), holdsItemTarget (ref), viewport (val), u22 (ref), observe (ref)
                if u65 and hasItems() and isLaidOut() then
                    u65 = false
                    local initialScrollAlignment = config.initialScrollAlignment

                    if initialScrollAlignment ~= nil then
                        hold(initialScrollAlignment)
                        a2(edgeOffset(initialScrollAlignment))

                        return
                    end
                end

                local v1 = u63

                if a1.dataChange ~= nil then
                    if v1 ~= nil and edgeHolds() then
                        a2(edgeOffset(v1))
                    end

                    return
                end

                local v2 = isLaidOut()
                local v3 = nil

                if a1.contentLengthChanged and v1 ~= nil and edgeHolds() then
                    v3 = edgeOffset(v1)
                end

                if a1.replaced then
                    v3 = 0
                end

                if a1.viewportChanged then
                    local keptDistanceFromEnd = a1.keptDistanceFromEnd

                    if not v2 or v1 == nil then
                        if keptDistanceFromEnd ~= nil and not holdsItemTarget() then
                            v3 = viewport.getContentLength() - viewport.getLength()
                                - keptDistanceFromEnd
                        end
                    elseif edgeHolds() then
                        v3 = edgeOffset(v1)
                    elseif keptDistanceFromEnd ~= nil and not holdsItemTarget() then
                        v3 = viewport.getContentLength() - viewport.getLength()
                            - keptDistanceFromEnd
                    end
                end

                if v3 ~= nil then
                    a2(v3)
                end

                if v2 and not u22 then
                    if a1.replaced or a1.viewportChanged or a1.scrollMoved then
                        observe()
                    end
                end
            end,
        getAnchoredItem = function()
            -- Line: 809
            -- upvalues: u18 (ref), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), a1 (val)
            -- upvalues: u63 (ref), viewport (val), ScrollAlignment (upval), config (ref)
            local alignment, freeze_7, indexHint_2, v1, v2
            local v3 = u18

            if FFlagViewRecyclerReact084 then
                v1 = false

                if v3 ~= nil then
                    v1 = v3.kind == "itemTarget"
                end
            elseif not FFlagViewRecyclerReact08 then
                v1 = true

                if v3 ~= nil then
                    v1 = false

                    if v3.kind == "viewport" then
                        v1 = not a1.shouldPreserveUserPosition()
                    end
                end
            else
                v1 = false

                if v3 ~= nil then
                    v1 = v3.kind == "itemTarget"
                end
            end

            if v1 then
                local indexHint

                if not FFlagViewRecyclerReact084 then
                    indexHint = nil

                    if FFlagViewRecyclerReact08 then
                        indexHint = v3.indexHint
                    end
                else
                    indexHint = v3.indexHint
                end

                if FFlagViewRecyclerReact084 then
                    if indexHint == nil then
                        return nil
                    end

                    return (table.freeze({index = indexHint, alignment = v3.alignment}))
                end

                if not FFlagViewRecyclerReact08 or indexHint == nil then
                    return nil
                end

                return (table.freeze({index = indexHint, alignment = v3.alignment}))
            end

            local Start = if not FFlagViewRecyclerReact084 then nil else u63
            local v4 = if not FFlagViewRecyclerReact084 then
                FFlagViewRecyclerReact08
            else
                viewport.getContentLength() <= viewport.getLength()

            if v4 then
                if not FFlagViewRecyclerReact084 then
                    Start = u63

                    if viewport.getContentLength() <= viewport.getLength() then
                        v4 = viewport.getContentAlignment()

                        if v4 == ScrollAlignment.Start then
                            Start = ScrollAlignment.Start
                        elseif v4 == ScrollAlignment.End then
                            Start = ScrollAlignment.End
                        end
                    end

                    if Start ~= nil then
                        local v5 = a1.getItemSequence().getItemCount()

                        if v5 == 0 then
                            return nil
                        end

                        return table.freeze({
                            index = if Start ~= ScrollAlignment.Start then v5 else 1,
                            alignment = Start,
                        })
                    end

                    if v3 ~= nil and config.preserveScrollPositionOnChange then
                        if not FFlagViewRecyclerReact084 then
                            indexHint_2 = v3.indexHint

                            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                                if indexHint_2 == nil then
                                    return nil
                                end

                                return (table.freeze({index = indexHint_2, alignment = ScrollAlignment.Start}))
                            end

                            if indexHint_2 == nil then
                                return nil
                            end

                            freeze_7 = table.freeze
                            v2 = {index = indexHint_2}
                            alignment = if v3.kind ~= "itemTarget" then
                                ScrollAlignment.Start
                            else
                                v3.alignment
                            v2.alignment = alignment

                            return freeze_7(v2)
                        end

                        if Start ~= nil then
                            v4 = a1.getItemSequence().getItemCount()

                            if v4 == 0 then
                                return nil
                            end

                            return table.freeze({
                                index = if Start ~= ScrollAlignment.Start then v4 else 1,
                                alignment = Start,
                            })
                        end

                        if v3 ~= nil and config.preserveScrollPositionOnChange then
                            indexHint_2 = v3.indexHint

                            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                                if indexHint_2 == nil then
                                    return nil
                                end

                                return (table.freeze({index = indexHint_2, alignment = ScrollAlignment.Start}))
                            end

                            if indexHint_2 == nil then
                                return nil
                            end

                            freeze_7 = table.freeze
                            v2 = {index = indexHint_2}
                            alignment = if v3.kind ~= "itemTarget" then
                                ScrollAlignment.Start
                            else
                                v3.alignment
                            v2.alignment = alignment

                            return freeze_7(v2)
                        end

                        return nil
                    end

                    return nil
                else
                    v4 = viewport.getContentAlignment()

                    if v4 == ScrollAlignment.Start then
                        Start = ScrollAlignment.Start
                    elseif v4 == ScrollAlignment.End then
                        Start = ScrollAlignment.End
                    end
                end
            end

            if not FFlagViewRecyclerReact084 then
                indexHint_2 = v3.indexHint

                if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                    if indexHint_2 == nil then
                        return nil
                    end

                    return (table.freeze({index = indexHint_2, alignment = ScrollAlignment.Start}))
                end

                if indexHint_2 == nil then
                    return nil
                end

                freeze_7 = table.freeze
                v2 = {index = indexHint_2}
                alignment = if v3.kind ~= "itemTarget" then
                    ScrollAlignment.Start
                else
                    v3.alignment
                v2.alignment = alignment

                return freeze_7(v2)
            end

            if Start ~= nil then
                v4 = a1.getItemSequence().getItemCount()

                if v4 == 0 then
                    return nil
                end

                return table.freeze({
                    index = if Start ~= ScrollAlignment.Start then v4 else 1,
                    alignment = Start,
                })
            end

            if v3 ~= nil and config.preserveScrollPositionOnChange then
                indexHint_2 = v3.indexHint

                if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                    if indexHint_2 == nil then
                        return nil
                    end

                    return (table.freeze({index = indexHint_2, alignment = ScrollAlignment.Start}))
                end

                if indexHint_2 == nil then
                    return nil
                end

                freeze_7 = table.freeze
                v2 = {index = indexHint_2}
                alignment = if v3.kind ~= "itemTarget" then
                    ScrollAlignment.Start
                else
                    v3.alignment
                v2.alignment = alignment

                return freeze_7(v2)
            end

            return nil
        end,
        dataSourceReplaced = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                nil
            else
                function() -- Line: 936; upvalues: u18 (ref), u63 (ref), u64 (ref), u65 (ref)
                    u18 = nil
                    u63 = nil
                    u64 = false
                    u65 = true
                end
        else
            function() -- Line: 929; upvalues: u18 (ref), u63 (ref), u64 (ref), u65 (ref)
                u18 = nil
                u63 = nil
                u64 = false
                u65 = true
            end,
        reset = function() -- Line: 943; upvalues: u18 (ref)
            u18 = nil
        end,
        allowsPolicyOffset = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function() -- Line: 951; upvalues: u18 (ref)
                    local v1 = true

                    if u18 ~= nil then
                        v1 = u18.kind == "viewport"
                    end

                    return v1
                end
            else
                nil
        else
            nil,
    }
end