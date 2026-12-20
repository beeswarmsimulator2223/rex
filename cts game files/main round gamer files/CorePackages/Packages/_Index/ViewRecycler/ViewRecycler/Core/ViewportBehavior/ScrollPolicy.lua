-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.ScrollPolicy
-- Decompile time: 7.00 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScroll = require(script.Parent.AutoScroll)
local AutoScrollTarget = require(ViewRecycler.Core.Enums.AutoScrollTarget)
local PaginationEdges = require(script.Parent.PaginationEdges)
local ReachedThreshold = require(script.Parent.ReachedThreshold)
local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)

require(ViewRecycler.Core.Types)

local InitialScrollPosition = require(script.Parent.InitialScrollPosition)

local function validate(a1) -- Line: 43; upvalues: AutoScroll (val), ReachedThreshold (val); types: a1: table
    AutoScroll.validate(a1.autoScrollOnChange)

    if a1.autoScrollThreshold ~= nil then
        ReachedThreshold.validate(a1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
    end

    if a1.startReachedThreshold ~= nil then
        ReachedThreshold.validate(a1.startReachedThreshold, "Virtualizer: startReachedThreshold")
    end
end

return function(a1)
    -- Line: 53
    -- upvalues: AutoScroll (val), ReachedThreshold (val), InitialScrollPosition (val), PaginationEdges (val)
    -- upvalues: ScrollAlignment (val), AutoScrollTarget (val)
    -- types: a1: table
    AutoScroll.validate(a1.autoScrollOnChange)

    if a1.autoScrollThreshold ~= nil then
        ReachedThreshold.validate(a1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
    end

    if a1.startReachedThreshold ~= nil then
        ReachedThreshold.validate(a1.startReachedThreshold, "Virtualizer: startReachedThreshold")
    end

    local u19 = a1
    local u21 = InitialScrollPosition()
    local u24 = AutoScroll.create()
    local u27 = PaginationEdges.create()

    local function settleInitialEnd(a1, a2)
        -- Line: 62
        -- upvalues: u19 (ref), ScrollAlignment (upval), u24 (val), AutoScrollTarget (upval)
        -- types: a1: number?, a2: number
        if a1 ~= nil and a2 > 0 and u19.initialScrollAlignment == ScrollAlignment.End then
            u24.settleAt(AutoScrollTarget.End)
        end

        return a1
    end

    local function followThreshold(a1) -- Line: 69; upvalues: ReachedThreshold (upval), u19 (ref); types: a1: number
        return ReachedThreshold.resolve(u19.autoScrollThreshold, a1, 1)
    end

    return {
        configure = function(a1) -- Line: 74; upvalues: AutoScroll (upval), ReachedThreshold (upval), u19 (ref)
            AutoScroll.validate(a1.autoScrollOnChange)

            if a1.autoScrollThreshold ~= nil then
                ReachedThreshold.validate(a1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
            end

            if a1.startReachedThreshold ~= nil then
                ReachedThreshold.validate(a1.startReachedThreshold, "Virtualizer: startReachedThreshold")
            end

            u19 = a1
        end,
        contentLengthChanged = function(a1) -- Line: 78; upvalues: u24 (val)
            return u24.getSettleOffset(a1.contentLength, a1.viewportLength)
        end,
        dataChanged = function(a1, a2)
            -- Line: 81
            -- upvalues: u21 (val), u19 (ref), u24 (val), AutoScroll (upval), followThreshold (val)
            -- upvalues: ScrollAlignment (upval), AutoScrollTarget (upval)
            local v1 = u21.onDataSourceChange(a1.itemCount, u19.initialScrollAlignment, a1.getScrollOffsetForItem)
            local v2 = u24.onDataSourceChanged(AutoScroll.resolveTarget(u19.autoScrollOnChange, a2, followThreshold(a2.viewportLength)))

            if v2 ~= false then
                return AutoScroll.getTargetOffset(v2, a1.scrollState.contentLength, a1.scrollState.viewportLength)
            end

            local itemCount = a1.itemCount

            if v1 ~= nil
                and itemCount > 0
                and u19.initialScrollAlignment == ScrollAlignment.End then
                u24.settleAt(AutoScrollTarget.End)
            end

            return v1
        end,
        dataReplaced = function(a1)
            -- Line: 99
            -- upvalues: u21 (val), u19 (ref), ScrollAlignment (upval), u24 (val), AutoScrollTarget (upval)
            local v1 = u21.onDataSourceReplaced(a1.itemCount, u19.initialScrollAlignment, a1.getScrollOffsetForItem)
            local itemCount = a1.itemCount

            if v1 ~= nil
                and itemCount > 0
                and u19.initialScrollAlignment == ScrollAlignment.End then
                u24.settleAt(AutoScrollTarget.End)
            end

            return v1
        end,
        viewportChanged = function(a1)
            -- Line: 109
            -- upvalues: u21 (val), u19 (ref), ScrollAlignment (upval), u24 (val), AutoScrollTarget (upval)
            local scrollState = a1.scrollState

            if a1.itemCount ~= 0 and not (0 < scrollState.contentLength) then
                return nil
            end

            local v1 = u21.onViewportChanged(a1.itemCount, u19.initialScrollAlignment, a1.getScrollOffsetForItem)
            local itemCount = a1.itemCount

            if v1 ~= nil
                and itemCount > 0
                and u19.initialScrollAlignment == ScrollAlignment.End then
                u24.settleAt(AutoScrollTarget.End)
            end

            if v1 ~= nil then
                return v1
            end

            return u24.getSettleOffset(scrollState.contentLength, scrollState.viewportLength)
        end,
        observe = function(a1) -- Line: 131; upvalues: u24 (val), ReachedThreshold (upval), u19 (ref), AutoScroll (upval)
            local onScrollOffsetChanged = u24.onScrollOffsetChanged
            local viewportLength = a1.viewportLength

            onScrollOffsetChanged(a1, ReachedThreshold.resolve(u19.autoScrollThreshold, viewportLength, 1), AutoScroll.followedEdge(u19.autoScrollOnChange))
        end,
        pin = u24.pin,
        checkEdges = function(a1, a2, a3) -- Line: 139; upvalues: u19 (ref), u27 (val), ReachedThreshold (upval)
            if not u19.startReachedEnabled and not u19.endReachedEnabled then
                return false, false
            end

            local viewportLength = a1.viewportLength

            if viewportLength <= 0 then
                return false, false
            end

            if a2 > 0 and a1.contentLength == 0 then
                return false, false
            end

            local v1 = u27.check({
                scrollOffset = a1.scrollOffset,
                viewportLength = viewportLength,
                contentLength = a1.contentLength,
                startThreshold = ReachedThreshold.resolve(u19.startReachedThreshold, viewportLength, 0),
                atEnd = a1.atEnd,
                canReachStart = u19.startReachedEnabled,
                canReachEnd = u19.endReachedEnabled,
                rearmAfterStructureChange = a3,
            })

            return v1.startReached, v1.endReached
        end,
        reachesEdges = function() -- Line: 159; upvalues: u19 (ref)
            return u19.startReachedEnabled or u19.endReachedEnabled
        end,
    }
end