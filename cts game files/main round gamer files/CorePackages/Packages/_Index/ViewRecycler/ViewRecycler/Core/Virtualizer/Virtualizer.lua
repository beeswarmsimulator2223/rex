-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Virtualizer.Virtualizer
-- Decompile time: 59.91 ms

local anchorConfig, paginationConfig
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScroll = require(ViewRecycler.Core.ViewportBehavior.AutoScroll)

require(ViewRecycler.Core.Enums.AutoScrollPolicy)

local AutoScrollTarget = require(ViewRecycler.Core.Enums.AutoScrollTarget)
local DataPrefetch = require(ViewRecycler.Core.DataPrefetch)

require(ViewRecycler.Core.DataSource)

local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local Diagnostics = require(ViewRecycler.Core.Diagnostics)

require(ViewRecycler.Core.Layout)

local PaginationEdges = require(ViewRecycler.Core.ViewportBehavior.PaginationEdges)
require(ViewRecycler.Core.PinnedItems)

local PlacementTypes = require(ViewRecycler.Core.Placement.PlacementTypes)
require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)

local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)
local ScrollMotion = require(ViewRecycler.Core.Virtualizer.ScrollMotion)
local ScrollObservationKind = require(ViewRecycler.Core.Enums.ScrollObservationKind)

require(ViewRecycler.Core.Types)

local DataPrefetchController = require(ViewRecycler.Core.Virtualizer.DataPrefetchController)
local ListRows = require(ViewRecycler.Core.Virtualizer.ListRows)
local createPinnedItemPlanner = require(ViewRecycler.Core.PinnedItems.createPinnedItemPlanner)

require(ViewRecycler.Core.Recycling.RecyclingScope)

local ScrollAnchor = require(ViewRecycler.Core.Virtualizer.ScrollAnchor)
local ScrollPolicy = require(ViewRecycler.Core.ViewportBehavior.ScrollPolicy)
local SlotBinder = require(ViewRecycler.Core.Recycling.SlotBinder)
local Viewport = require(ViewRecycler.Core.Virtualizer.Viewport)
local u139 = table.freeze({})
local plannerItem = nil
local policyConfig = nil
local keyOnly = nil

if not FFlagViewRecyclerReact084 then
    anchorConfig = nil
    paginationConfig = nil
    policyConfig = nil

    if not FFlagViewRecyclerReact08 then
        function policyConfig(a1) -- Line: 257
            return {
                initialScrollAlignment = a1.initialScrollAlignment,
                autoScrollOnChange = a1.autoScrollOnChange,
                autoScrollThreshold = a1.autoScrollThreshold,
                startReachedThreshold = a1.startReachedThreshold,
                startReachedEnabled = a1.startReachedEnabled == true,
                endReachedEnabled = a1.endReachedEnabled == true,
            }
        end
    else
        function anchorConfig(a1) -- Line: 240
            return {
                preserveScrollPositionOnChange = a1.preserveScrollPositionOnChange ~= false,
                initialScrollAlignment = a1.initialScrollAlignment,
                autoScrollOnChange = a1.autoScrollOnChange,
                autoScrollThreshold = a1.autoScrollThreshold,
            }
        end

        function paginationConfig(a1) -- Line: 249
            return {
                startReachedThreshold = a1.startReachedThreshold,
                startReachedEnabled = a1.startReachedEnabled == true,
                endReachedEnabled = a1.endReachedEnabled == true,
            }
        end
    end

    function keyOnly(a1) -- Line: 269; types: a1: table?
        if a1 == nil then
            return nil
        end

        return {key = a1.key}
    end
else
    function anchorConfig(a1) -- Line: 217
        return {
            preserveScrollPositionOnChange = a1.preserveScrollPositionOnChange ~= false,
            initialScrollAlignment = a1.initialScrollAlignment,
            autoScrollOnChange = a1.autoScrollOnChange,
            autoScrollThreshold = a1.autoScrollThreshold,
        }
    end

    function paginationConfig(a1) -- Line: 226
        return {
            startReachedThreshold = a1.startReachedThreshold,
            startReachedEnabled = a1.startReachedEnabled == true,
            endReachedEnabled = a1.endReachedEnabled == true,
        }
    end

    function plannerItem(a1) -- Line: 234
        if a1 == nil then
            return nil
        end

        return {key = a1.key, estimatedLength = a1.estimatedLength}
    end
end

return function(a1)
    -- Line: 274
    -- upvalues: FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val), Viewport (val)
    -- upvalues: createPinnedItemPlanner (val), plannerItem (ref), keyOnly (ref), DataPrefetchController (val)
    -- upvalues: ScrollAnchor (val), anchorConfig (ref), PaginationEdges (val), paginationConfig (ref)
    -- upvalues: ScrollPolicy (val), policyConfig (ref), ListRows (val), SlotBinder (val), PlacementTypes (val)
    -- upvalues: ScrollAlignment (val), Diagnostics (val), DataSourceChangeType (val), u139 (val), DataPrefetch (val)
    -- upvalues: ScrollObservationKind (val), ScrollMotion (val), AutoScroll (val), AutoScrollTarget (val)
    -- types: a1: table
    local finishProgrammaticScroll, isLaidOut, moveTo, prepareDesiredAssignment, scrollToEdgeMutation,
        scrollToIndexMutation, scrollToOffsetMutation, settleScroll, transact, u162, u41
    local dataSource = a1.dataSource
    local layout = a1.layout
    local isItemStickyHeader = a1.isItemStickyHeader
    local pinnedStartItem = a1.pinnedStartItem
    local pinnedEndItem = a1.pinnedEndItem
    local u12 = nil

    if not FFlagViewRecyclerReact084 then
        u12 = nil

        if not FFlagViewRecyclerReact08 then
            u12 = a1.preserveScrollPositionOnChange ~= false
        end
    end

    local dataPrefetch = a1.dataPrefetch
    local u21 = true

    if isItemStickyHeader == nil then
        u21 = true

        if pinnedStartItem == nil then
            u21 = pinnedEndItem ~= nil
        end
    end

    local u30 = Viewport({
        layout = layout,
        overscan = a1.overscan,
        contentAlignment = a1.contentAlignment,
        endThreshold = a1.endThreshold,
    })

    if not FFlagViewRecyclerReact084 then
        u41 = nil
        isLaidOut = nil

        if FFlagViewRecyclerReact08 then
            u41 = false

            function isLaidOut() -- Line: 316; upvalues: u41 (ref), u30 (val), dataSource (ref)
                local v1 = u41

                if v1 then
                    v1 = false

                    if 0 < u30.getLength() then
                        v1 = true

                        if dataSource.getItemCount() ~= 0 then
                            v1 = 0 < u30.getContentLength()
                        end
                    end
                end

                return v1
            end
        end
    else
        u41 = false

        function isLaidOut() -- Line: 304; upvalues: u41 (ref), u30 (val), dataSource (ref)
            local v1 = u41

            if v1 then
                v1 = false

                if 0 < u30.getLength() then
                    v1 = true

                    if dataSource.getItemCount() ~= 0 then
                        v1 = 0 < u30.getContentLength()
                    end
                end
            end

            return v1
        end
    end

    local v1 = {
        isItemStickyKey = isItemStickyHeader,
        pinnedStartItem = (if not FFlagViewRecyclerReact084 then keyOnly else plannerItem)(pinnedStartItem),
        pinnedEndItem = (if not FFlagViewRecyclerReact084 then keyOnly else plannerItem)(pinnedEndItem),
    }
    local u74 = createPinnedItemPlanner(dataSource, v1)

    if FFlagViewRecyclerReact084 then
        local v2 = u74.getContentInsets()
        u30.setInsets(v2.start, v2.finish)
    end

    local u94 = DataPrefetchController(dataPrefetch)
    local u147 = ScrollAnchor({
        viewport = u30,
        getItemSequence = function() -- Line: 338; upvalues: dataSource (ref)
            return dataSource
        end,
        isLaidOut = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then nil else isLaidOut
        else
            isLaidOut,
        config = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then nil else anchorConfig(a1)
        else
            anchorConfig(a1),
        shouldPreserveUserPosition = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function() -- Line: 352; upvalues: u12 (ref)
                    return u12
                end
            else
                nil
        else
            nil,
    })
    local u179 = nil

    if not FFlagViewRecyclerReact084 then
        u162 = nil
        prepareDesiredAssignment = nil
        u179 = nil

        if not FFlagViewRecyclerReact08 then
            u179 = ScrollPolicy(policyConfig(a1))
        else
            u162 = PaginationEdges.create(paginationConfig(a1))
            prepareDesiredAssignment = a1.prepareDesiredAssignment
        end
    else
        u162 = PaginationEdges.create(paginationConfig(a1))
        prepareDesiredAssignment = a1.prepareDesiredAssignment
    end

    local u238 = ListRows({
        slotBinder = SlotBinder({
            recyclingScope = a1.recyclingScope,
            name = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then nil else "Virtualizer"
            else
                "Virtualizer",
            prepareDesiredAssignment = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then
                    a1.prepareDesiredAssignment
                else
                    if prepareDesiredAssignment ~= nil then
                        function(a1) -- Line: 385; upvalues: prepareDesiredAssignment (ref)
                            return prepareDesiredAssignment({key = a1.key, value = a1.value})
                        end
                    else
                        nil
            else
                if prepareDesiredAssignment ~= nil then
                    function(a1) -- Line: 379; upvalues: prepareDesiredAssignment (ref)
                        return prepareDesiredAssignment({key = a1.key, value = a1.value})
                    end
                else
                    nil,
        }),
        getItemViewType = a1.getItemViewType,
        isReadyOnAssignment = if not FFlagViewRecyclerReact084 then nil else a1.isReadyOnAssignment,
        getPinnedItem = function(a1) -- Line: 392; upvalues: PlacementTypes (upval), pinnedStartItem (ref), pinnedEndItem (ref)
            if a1 == PlacementTypes.PinnedPosition.Start then
                return pinnedStartItem
            end

            return pinnedEndItem
        end,
    })

    if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
        u41 = false
    end

    local u242 = true
    local u243 = false
    local u244 = false
    local u245 = nil
    local u246 = nil
    local u253 = nil
    local u254 = nil
    local findMotionIndex = nil
    local resolveMotionTarget = nil
    local stopMotion = nil

    if FFlagViewRecyclerReact084 then
        u253 = nil
        u254 = nil

        function findMotionIndex(a1) -- Line: 414; upvalues: dataSource (ref); types: a1: table
            local indexHint = a1.indexHint

            if indexHint <= dataSource.getItemCount()
                and (dataSource.getItemKey(indexHint)) == a1.key then
                return indexHint
            end

            for i = 1, (dataSource.getItemCount()) do
                if (dataSource.getItemKey(i)) == a1.key then
                    a1.indexHint = i
                    return i
                end
            end

            return nil
        end

        function resolveMotionTarget()
            -- Line: 429
            -- upvalues: u254 (ref), findMotionIndex (ref), u30 (val), ScrollAlignment (upval)
            local v1 = u254

            if v1 == nil then
                return nil
            end

            if v1.kind == "index" then
                local v2 = findMotionIndex(v1)

                if v2 == nil then
                    return nil
                end

                return (u30.offsetForItem(v2, v1.alignment))
            end

            if v1.kind ~= "edge" then
                return u30.clamp(v1.offset)
            end

            if v1.edge == ScrollAlignment.Start then
                return 0
            end

            return (u30.clamp(u30.getContentLength() - u30.getLength()))
        end

        function stopMotion() -- Line: 444; upvalues: u253 (ref), u254 (ref), u147 (val)
            if u253 ~= nil then
                u253 = nil
                u254 = nil

                u147.endMotion()
            end
        end
    end

    local function addDiagnostic(a1, a2) -- Line: 453; types: a1: table
        if table.isfrozen(a1.diagnostics) then
            a1.diagnostics = {}
        end

        table.insert(a1.diagnostics, a2)
    end

    local function applyCorrection(a1_2, a2)
        -- Line: 460
        -- upvalues: u30 (val), a1 (val), Diagnostics (upval)
        -- types: a1_2: table
        if a2 == nil then
            return
        end

        local v1 = u30.getScrollOffset()
        u30.setScrollOffset(v1 + a2.delta)

        local v2 = u30.getScrollOffset() - v1
        a1_2.scrollCorrection = a1_2.scrollCorrection + v2
        a1_2.scrollPositionChanged = true
        a1_2.scrollPositionFollowsCorrection = true

        if a1.diagnostics ~= nil then
            local v3 = {
                kind = Diagnostics.EventKind.ScrollCorrection,
                source = a2.source,
                delta = v2,
            }

            if table.isfrozen(a1_2.diagnostics) then
                a1_2.diagnostics = {}
            end

            table.insert(a1_2.diagnostics, v3)
        end
    end

    local function moveScrollPosition(a1) -- Line: 479; types: a1: table
        a1.scrollPositionChanged = true
        a1.scrollPositionFollowsCorrection = false
    end

    local applyPolicyTarget = nil

    if not FFlagViewRecyclerReact084 then
        moveTo = nil
        applyPolicyTarget = nil

        if not FFlagViewRecyclerReact08 then
            function applyPolicyTarget(a1, a2)
                -- Line: 510
                -- upvalues: u147 (val), u30 (val)
                -- types: a1: table, a2: number?
                if a2 ~= nil and u147.allowsPolicyOffset() then
                    local v1 = u30.getScrollOffset()

                    if u30.scrollTo(a2) ~= v1 then
                        a1.scrollPositionChanged = true
                        a1.scrollPositionFollowsCorrection = false
                    end
                end
            end
        else
            function moveTo(a1, a2) -- Line: 501; upvalues: u30 (val), u147 (val); types: a1: table, a2: number
                local v1 = u30.getScrollOffset()
                local v2 = u30.scrollTo(a2)

                u147.setViewport(v2)

                if v2 ~= v1 then
                    a1.scrollPositionChanged = true
                    a1.scrollPositionFollowsCorrection = false
                end
            end
        end
    else
        function moveTo(a1, a2) -- Line: 488; upvalues: u30 (val), u147 (val); types: a1: table, a2: number
            local v1 = u30.getScrollOffset()
            local v2 = u30.scrollTo(a2)

            u147.setViewport(v2)

            if v2 ~= v1 then
                a1.scrollPositionChanged = true
                a1.scrollPositionFollowsCorrection = false
            end
        end
    end

    local function readKeys() -- Line: 522; upvalues: dataSource (ref)
        local v1 = dataSource.getItemCount()
        local v2 = table.create(v1)

        for i = 1, v1 do
            v2[i] = (dataSource.getItemKey(i))
        end

        return v2
    end

    local resolveItemEstimates = nil

    if FFlagViewRecyclerReact084 then
        function resolveItemEstimates() -- Line: 533; upvalues: layout (ref), dataSource (ref)
            local resolveItemEstimates = layout.resolveItemEstimates
            local v1 = false

            if resolveItemEstimates ~= nil then
                v1 = resolveItemEstimates(dataSource.getItem)
            end

            return v1
        end
    end

    local function resetLayout(a1)
        -- Line: 539
        -- upvalues: layout (ref), DataSourceChangeType (upval), FFlagViewRecyclerReact084 (upval)
        -- upvalues: resolveItemEstimates (ref), u30 (val)
        -- types: a1: table
        layout.applyDataSourceChange({type = DataSourceChangeType.Reset, keys = a1})

        if FFlagViewRecyclerReact084 then
            resolveItemEstimates()
        end

        u30.refresh()
    end

    local function unsubscribe() -- Line: 550; upvalues: u245 (ref)
        if u245 ~= nil then
            u245()

            u245 = nil
        end
    end

    local u326 = {}

    local function beginTransaction()
        -- Line: 560
        -- upvalues: u326 (val), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u30 (val)
        -- upvalues: u139 (upval)
        local v1 = u326

        if FFlagViewRecyclerReact084 then
            v1.settlesScroll = true
        elseif not FFlagViewRecyclerReact08 then
            v1.policyEligible = true
        else
            v1.settlesScroll = true
        end

        v1.dataChange = nil

        if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
            v1.before = nil
        end

        v1.replaced = false
        v1.viewportChanged = false
        v1.scrollMoved = false

        if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
            v1.keptDistanceFromEnd = nil
        end

        v1.contentLengthBefore = u30.getContentLength()
        v1.scrollCorrection = 0
        v1.scrollPositionChanged = false
        v1.scrollPositionFollowsCorrection = false

        if FFlagViewRecyclerReact084 then
            v1.animatedScrollTarget = nil
        end

        v1.contentLengthChanged = false
        v1.startReached = false
        v1.endReached = false
        v1.entered = u139
        v1.updated = u139
        v1.departed = u139
        v1.dataPrefetchRequests = u139
        v1.diagnostics = u139

        return v1
    end

    local function checkEdges(a1, a2)
        -- Line: 609
        -- upvalues: FFlagViewRecyclerReact084 (upval), u162 (ref), isLaidOut (ref), u30 (val)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u179 (ref), dataSource (ref)
        -- types: a1: table, a2: boolean
        local v1, v2

        if FFlagViewRecyclerReact084 then
            if u162.isEnabled() and isLaidOut() then
                v1, v2 = u162.check(u30.scrollState(), a2)
                a1.startReached = a1.startReached or v1
                a1.endReached = a1.endReached or v2

                return
            end

            return
        end

        if not FFlagViewRecyclerReact08 then
            v1, v2 = u179.checkEdges(u30.scrollState(), dataSource.getItemCount(), a2)
            a1.startReached = a1.startReached or v1
            a1.endReached = a1.endReached or v2

            return
        end

        if u162.isEnabled() and isLaidOut() then
            v1, v2 = u162.check(u30.scrollState(), a2)
            a1.startReached = a1.startReached or v1
            a1.endReached = a1.endReached or v2
        end
    end

    local settlePolicy = nil

    if not FFlagViewRecyclerReact084 then
        settleScroll = nil
        settlePolicy = nil

        if not FFlagViewRecyclerReact08 then
            local function policyContext() -- Line: 657; upvalues: dataSource (ref), u30 (val)
                return {
                    itemCount = dataSource.getItemCount(),
                    scrollState = u30.scrollState(),
                    getScrollOffsetForItem = u30.offsetForItem,
                }
            end

            function settlePolicy(a1)
                -- Line: 665
                -- upvalues: u30 (val), applyPolicyTarget (ref), u179 (ref), policyContext (ref), checkEdges (val)
                -- upvalues: PaginationEdges (upval)
                -- types: a1: table
                if u30.getContentLength() ~= a1.contentLengthBefore then
                    a1.contentLengthChanged = true
                    applyPolicyTarget(a1, u179.contentLengthChanged(u30.scrollState()))
                end

                local dataChange = a1.dataChange

                if dataChange ~= nil then
                    applyPolicyTarget(a1, u179.dataChanged(policyContext(), a1.before))
                    checkEdges(a1, PaginationEdges.hasStructuralChange(dataChange))

                    return
                end

                if a1.replaced then
                    applyPolicyTarget(a1, u179.dataReplaced(policyContext()))
                    u179.observe(u30.scrollState())
                end

                if a1.viewportChanged then
                    applyPolicyTarget(a1, u179.viewportChanged(policyContext()))
                    u179.observe(u30.scrollState())
                elseif a1.scrollMoved then
                    u179.observe(u30.scrollState())
                end

                if u179.reachesEdges() then
                    checkEdges(a1, false)
                end
            end
        else
            local function moveSettled_2(a1) -- Line: 646; upvalues: moveTo (ref), u326 (val); types: a1: number
                moveTo(u326, a1)
            end

            function settleScroll(a1)
                -- Line: 650
                -- upvalues: u30 (val), u147 (val), moveSettled_2 (ref), checkEdges (val), PaginationEdges (upval)
                -- types: a1: table
                a1.contentLengthChanged = u30.getContentLength() ~= a1.contentLengthBefore
                u147.settle(a1, moveSettled_2)

                local dataChange = a1.dataChange
                local v1 = false

                if dataChange ~= nil then
                    v1 = PaginationEdges.hasStructuralChange(dataChange)
                end

                checkEdges(a1, v1)
            end
        end
    else
        local function moveSettled(a1) -- Line: 633; upvalues: moveTo (ref), u326 (val); types: a1: number
            moveTo(u326, a1)
        end

        function settleScroll(a1)
            -- Line: 637
            -- upvalues: u30 (val), u147 (val), moveSettled (ref), checkEdges (val), PaginationEdges (upval)
            -- types: a1: table
            a1.contentLengthChanged = u30.getContentLength() ~= a1.contentLengthBefore
            u147.settle(a1, moveSettled)

            local dataChange = a1.dataChange
            local v1 = false

            if dataChange ~= nil then
                v1 = PaginationEdges.hasStructuralChange(dataChange)
            end

            checkEdges(a1, v1)
        end
    end

    local u379 = {}
    local u380 = {}

    local function settle(a1_2)
        -- Line: 697
        -- upvalues: u30 (val), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), settleScroll (ref)
        -- upvalues: settlePolicy (ref), a1 (val), Diagnostics (upval), u243 (ref), u242 (ref), u379 (val)
        -- upvalues: dataSource (ref), layout (ref), u21 (ref), u74 (val), u238 (val), u380 (val), dataPrefetch (ref)
        -- upvalues: u94 (val)
        -- types: a1_2: table
        local v1, v2
        u30.refresh()

        local settlesScroll = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then a1_2.policyEligible else a1_2.settlesScroll
        else
            a1_2.settlesScroll

        if settlesScroll then
            if FFlagViewRecyclerReact084 then
                settleScroll(a1_2)
            elseif not FFlagViewRecyclerReact08 then
                settlePolicy(a1_2)
            else
                settleScroll(a1_2)
            end
        end

        local v3, v4 = u30.updateRanges()

        if a1.diagnostics ~= nil then
            if v3 then
                v1 = u30.getVisibleRange()
                v2 = {
                    kind = Diagnostics.EventKind.RangeChanged,
                    rangeKind = Diagnostics.RangeKind.Visible,
                    firstIndex = v1.firstIndex,
                    lastIndex = v1.lastIndex,
                }

                if table.isfrozen(a1_2.diagnostics) then
                    a1_2.diagnostics = {}
                end

                table.insert(a1_2.diagnostics, v2)
            end

            if v4 then
                v1 = u30.getMountedRange()
                v2 = {
                    kind = Diagnostics.EventKind.RangeChanged,
                    rangeKind = Diagnostics.RangeKind.Rendered,
                    firstIndex = v1.firstIndex,
                    lastIndex = v1.lastIndex,
                }

                if table.isfrozen(a1_2.diagnostics) then
                    a1_2.diagnostics = {}
                end

                table.insert(a1_2.diagnostics, v2)
            end
        end

        if u243 then
            return
        end

        if u242 then
            v1 = u30.getScrollOffset()
            v2 = u30.getContentStartOffset()
            u379.dataSource = dataSource
            u379.layout = layout
            u379.mountedRange = u30.getMountedRange()

            if FFlagViewRecyclerReact084 then
                u379.visibleRange = u30.getVisibleRange()
            end

            u379.scrollOffset = v1
            u379.contentStartOffset = v2
            u379.plan = if not u21 then
                nil
            else
                u74.update({
                    itemSequence = dataSource,
                    layout = layout,
                    scrollOffset = v1,
                    viewportLength = u30.getLength(),
                    contentStartOffset = v2,
                })
            local v5, v6 = u238.apply(u379)

            if v5 ~= nil then
                a1_2.entered = v5.entered
                a1_2.updated = v5.updated
                a1_2.departed = v5.departed
            end

            if v6 ~= nil then
                if table.isfrozen(a1_2.diagnostics) then
                    a1_2.diagnostics = {}
                end

                table.insert(a1_2.diagnostics, v6)
            end
        elseif u238.isApplied() then
            a1_2.departed = u238.release()
        end

        u380.itemSequence = dataSource
        u380.mountedRange = u30.getMountedRange()
        u380.options = dataPrefetch
        a1_2.dataPrefetchRequests = u94.reconcile(u380)
    end

    local function frozen(a1) -- Line: 781
        if table.isfrozen(a1) then
            return a1
        end

        return (table.freeze(a1))
    end

    local function makeRecord(a1)
        -- Line: 785
        -- upvalues: u246 (ref), u238 (val), u30 (val), layout (ref), u147 (val), FFlagViewRecyclerReact084 (upval)
        -- types: a1: table
        local v1 = u246
        local freeze = table.freeze
        local v2 = {mountedViews = u238.getMountedViews()}
        local entered = a1.entered
        v2.entered = if not table.isfrozen(entered) then table.freeze(entered) else entered
        local updated = a1.updated
        v2.updated = if not table.isfrozen(updated) then table.freeze(updated) else updated
        local departed = a1.departed
        v2.departed = if not table.isfrozen(departed) then
            table.freeze(departed)
        else
            departed
        v2.visibleRange = u30.getVisibleRange()
        v2.mountedRange = u30.getMountedRange()
        v2.scrollState = u30.scrollState(if v1 ~= nil then v1.scrollState else nil)
        v2.contentStartOffset = u30.getContentStartOffset()
        v2.contentLength = u30.getContentLength()
        v2.requiresItemMeasurement = layout.requiresItemMeasurement()
        v2.scrollCorrection = a1.scrollCorrection
        v2.scrollPositionChanged = a1.scrollPositionChanged
        v2.scrollPositionFollowsCorrection = a1.scrollPositionFollowsCorrection
        v2.scrollAnchor = u147.getAnchoredItem()
        v2.animatedScrollTarget = if not FFlagViewRecyclerReact084 then nil else a1.animatedScrollTarget
        v2.contentLengthChanged = a1.contentLengthChanged
        v2.startReached = a1.startReached
        v2.endReached = a1.endReached
        v2.dataPrefetchRequests = a1.dataPrefetchRequests
        local diagnostics = a1.diagnostics
        v2.diagnostics = if not table.isfrozen(diagnostics) then
            table.freeze(diagnostics)
        else
            diagnostics

        return (freeze(v2))
    end

    if not FFlagViewRecyclerReact084 then
        local function mutateAndSettle_2(a1, a2, a3, a4)
            -- Line: 849
            -- upvalues: settle (val)
            -- types: a1: function, a2: table
            a1(a2, a3, a4)
            settle(a2)
        end

        function transact(a1_2, a2, a3)
            -- Line: 855
            -- upvalues: u244 (ref), u243 (ref), beginTransaction (val), mutateAndSettle_2 (ref), u246 (ref)
            -- upvalues: makeRecord (val), a1 (val)
            -- types: a1_2: function
            assert(not u244, "Virtualizer: cannot mutate during a transaction")
            assert(not u243, "Virtualizer: cannot dispatch after destruction")

            u244 = true
            local v1 = beginTransaction()
            local success, err = pcall(mutateAndSettle_2, a1_2, v1, a2, a3)
            u244 = false

            if not success then
                error(err, 0)
            end

            local v2 = u246
            local v3 = makeRecord(v1)
            u246 = v3

            if a1.diagnostics ~= nil then
                for i, j in v3.diagnostics do
                    a1.diagnostics(j)
                end
            end

            if a1.onTransaction ~= nil then
                a1.onTransaction(v2, v3)
            end

            return v3
        end
    else
        local function mutateAndSettle(a1, a2, a3, a4, a5)
            -- Line: 813
            -- upvalues: u253 (ref), resolveMotionTarget (ref), stopMotion (ref), settle (val)
            -- types: a1: function, a2: table
            a1(a2, a3, a4, a5)

            if u253 ~= nil and resolveMotionTarget() == nil then
                stopMotion()
            end

            settle(a2)

            if u253 ~= nil then
                a2.animatedScrollTarget = resolveMotionTarget()
            end
        end

        function transact(a1_2, a2, a3, a4)
            -- Line: 825
            -- upvalues: u244 (ref), u243 (ref), beginTransaction (val), mutateAndSettle (ref), u246 (ref)
            -- upvalues: makeRecord (val), a1 (val)
            -- types: a1_2: function
            assert(not u244, "Virtualizer: cannot mutate during a transaction")
            assert(not u243, "Virtualizer: cannot dispatch after destruction")

            u244 = true
            local v1 = beginTransaction()
            local success, err = pcall(mutateAndSettle, a1_2, v1, a2, a3, a4)
            u244 = false

            if not success then
                error(err, 0)
            end

            local v2 = u246
            local v3 = makeRecord(v1)
            u246 = v3

            if a1.diagnostics ~= nil then
                for i, j in v3.diagnostics do
                    a1.diagnostics(j)
                end
            end

            if a1.onTransaction ~= nil then
                a1.onTransaction(v2, v3)
            end

            return v3
        end
    end

    local function applyDataChange(a1, a2)
        -- Line: 880
        -- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u30 (val), u238 (val)
        -- upvalues: applyCorrection (val), u147 (val), Diagnostics (upval), layout (ref), resolveItemEstimates (ref)
        -- upvalues: u74 (val)
        -- types: a1: table
        if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
            a1.before = u30.scrollState()
        end

        a1.dataChange = a2
        u238.noteDataChange(a2)

        local u13 = false
        applyCorrection(
            a1,
            u147.preserve(
                {source = Diagnostics.ScrollCorrectionSource.Data, dataSourceChange = a2},
                function()
                    -- Line: 894
                    -- upvalues: a2 (val), u13 (ref), layout (upval), FFlagViewRecyclerReact084 (upval)
                    -- upvalues: resolveItemEstimates (upval), u74 (upval), u30 (upval)
                    local v1 = nil
                    local v2 = nil

                    for i, j in a2.changes, v1, v2 do
                        u13 = layout.applyDataSourceChange(j) or u13
                    end

                    if FFlagViewRecyclerReact084 then
                        u13 = resolveItemEstimates() or u13
                    end

                    u74.applyDataSourceChange(a2)
                    u30.refresh()
                end
            )
        )

        if u13 then
            u238.invalidateLayout()
        end
    end

    local function u501(a1) -- Line: 911; upvalues: transact (ref), applyDataChange (val)
        transact(applyDataChange, a1)
    end

    local function u503() -- Line: 915; upvalues: u245 (ref), u41 (ref), u243 (ref), dataSource (ref), u501 (ref)
        if u245 == nil and u41 and not u243 then
            u245 = dataSource.subscribe(u501)
        end
    end

    local function replaceDataSource(a1) -- Line: 921; upvalues: dataSource (ref), u245 (ref), u74 (val)
        if a1 ~= dataSource then
            if u245 ~= nil then
                u245()

                u245 = nil
            end

            dataSource = a1
        end

        u74.setItemSequence(dataSource)
    end

    local function replaceLayout(a1) -- Line: 929; upvalues: layout (ref), u30 (val), u238 (val)
        layout = a1
        u30.setLayout(a1)

        local v1 = u30.getCrossAxisLength()

        if v1 > 0 then
            a1.setViewportCrossAxisLength(v1)
        end

        u238.invalidateLayout()
    end

    local function resetData()
        -- Line: 939
        -- upvalues: FFlagViewRecyclerReact084 (upval), u147 (val), FFlagViewRecyclerReact08 (upval), readKeys (val)
        -- upvalues: layout (ref), DataSourceChangeType (upval), resolveItemEstimates (ref), u30 (val), u238 (val)
        -- upvalues: u503 (ref)
        if FFlagViewRecyclerReact084 then
            u147.dataSourceReplaced()
        elseif not FFlagViewRecyclerReact08 then
            u147.reset()
        else
            u147.dataSourceReplaced()
        end

        local v1 = readKeys()
        layout.applyDataSourceChange({type = DataSourceChangeType.Reset, keys = v1})

        if FFlagViewRecyclerReact084 then
            resolveItemEstimates()
        end

        u30.refresh()
        u238.invalidateKeys()
        u238.invalidatePayloads()
        u503()
    end

    local function submitMeasurements(a1_2, a2)
        -- Line: 955
        -- upvalues: u238 (val), a1 (val), Diagnostics (upval), u74 (val), applyCorrection (val), u147 (val)
        -- upvalues: layout (ref), FFlagViewRecyclerReact084 (upval), u30 (val)
        -- types: a1_2: table, a2: table
        local u5, u6 = u238.validate(a2)

        if #u5 > 0 and a1.diagnostics ~= nil then
            local v1 = {
                kind = Diagnostics.EventKind.MeasurementsProcessingStarted,
                submitted = #u5,
                boundaryDropped = u6,
            }

            if table.isfrozen(a1_2.diagnostics) then
                a1_2.diagnostics = {}
            end

            table.insert(a1_2.diagnostics, v1)
        end

        local u26 = 0
        local u27 = false
        local u28 = nil
        local u29 = {preserveStartAnchor = true, startInsetDelta = 0}
        u29.source = Diagnostics.ScrollCorrectionSource.Measurement
        local start = (u74.getContentInsets()).start

        applyCorrection(
            a1_2,
            u147.preserve(
                u29,
                function()
                    -- Line: 975
                    -- upvalues: u5 (val), layout (upval), u26 (ref), u6 (ref), u27 (ref)
                    -- upvalues: FFlagViewRecyclerReact084 (upval), u74 (upval), u28 (ref), u29 (val), start (val)
                    -- upvalues: u30 (upval)
                    local index, v1, v2, v3, v4
                    local v5 = nil
                    local v6 = nil

                    for i, j in u5, v5, v6 do
                        index = j.index

                        if index ~= nil then
                            v1 = layout.updateItemMeasurement({itemIndex = index, itemKey = j.key, length = j.length})

                            if not v1.accepted then
                                u6 = u6 + 1
                            else
                                u26 = u26 + 1
                            end

                            u27 = u27 or v1.geometryChanged
                        elseif j.pinnedPosition == nil then
                            u6 = u6 + 1
                        else
                            v2 = nil

                            if not FFlagViewRecyclerReact084 then
                                v1 = u74.updatePinnedMeasurement(j.pinnedPosition, j.key, j.pinnedRevision, j.length)
                            else
                                v3, v4 = u74.updatePinnedMeasurement(j.pinnedPosition, j.key, j.pinnedRevision, j.length)
                                v1 = v3
                                v2 = v4
                            end

                            if not (if not FFlagViewRecyclerReact084 then v1 == nil else v2) then
                                if not FFlagViewRecyclerReact084 then
                                    u26 = u26 + 1
                                    u28 = v1
                                else
                                    u6 = u6 + 1
                                end
                            elseif not FFlagViewRecyclerReact084 then
                                u6 = u6 + 1
                            else
                                u26 = u26 + 1
                            end

                            if FFlagViewRecyclerReact084 and v1 ~= nil then
                                u28 = v1
                            end
                        end
                    end

                    if u28 ~= nil then
                        u29.startInsetDelta = u28.start - start
                        u30.setInsets(u28.start, u28.finish)

                        u27 = true
                    end

                    u30.refresh()
                end
            )
        )

        if a1.diagnostics ~= nil and #u5 > 0 then
            local v2 = {
                kind = Diagnostics.EventKind.MeasurementsProcessed,
                accepted = u26,
                dropped = u6,
            }

            if table.isfrozen(a1_2.diagnostics) then
                a1_2.diagnostics = {}
            end

            table.insert(a1_2.diagnostics, v2)
        end

        if u27 then
            u238.invalidateLayout()
        end
    end

    local setPolicy = if not FFlagViewRecyclerReact084 then
        function(a1)
            -- Line: 1092
            -- upvalues: DataPrefetch (upval), u30 (val), FFlagViewRecyclerReact08 (upval), u12 (ref)
            -- upvalues: dataPrefetch (ref), isItemStickyHeader (ref), pinnedStartItem (ref), pinnedEndItem (ref)
            -- upvalues: u74 (val), keyOnly (upval), u21 (ref), u147 (val), anchorConfig (upval), u162 (ref)
            -- upvalues: paginationConfig (upval), u179 (ref), policyConfig (upval)
            -- types: a1: table
            local v1
            DataPrefetch.resolve(a1.dataPrefetch)

            local pinnedItems = a1.pinnedItems
            u30.setOverscan(a1.overscan)
            u30.setContentAlignment(a1.contentAlignment)
            u30.setEndThreshold(a1.endThreshold)

            if not FFlagViewRecyclerReact08 then
                u12 = a1.preserveScrollPositionOnChange ~= false
            end

            dataPrefetch = a1.dataPrefetch
            isItemStickyHeader = pinnedItems.isItemStickyHeader
            pinnedStartItem = pinnedItems.pinnedStartItem
            pinnedEndItem = pinnedItems.pinnedEndItem

            if u74.setOptions({
                isItemStickyKey = isItemStickyHeader,
                pinnedStartItem = keyOnly(pinnedStartItem),
                pinnedEndItem = keyOnly(pinnedEndItem),
            }) then
                v1 = u74.getContentInsets()
                u30.setInsets(v1.start, v1.finish)
            end

            v1 = true

            if isItemStickyHeader == nil then
                v1 = true

                if pinnedStartItem == nil then
                    v1 = pinnedEndItem ~= nil
                end
            end

            u21 = v1

            if not FFlagViewRecyclerReact08 then
                u179.configure(policyConfig(a1))
                return
            end

            u147.configure(anchorConfig(a1))
            u162.configure(paginationConfig(a1))
        end
    else
        function(a1, a2)
            -- Line: 1056
            -- upvalues: DataPrefetch (upval), u30 (val), dataPrefetch (ref), u147 (val), anchorConfig (upval)
            -- upvalues: u162 (ref), paginationConfig (upval), u74 (val), plannerItem (upval), isItemStickyHeader (ref)
            -- upvalues: pinnedStartItem (ref), pinnedEndItem (ref), u21 (ref), applyCorrection (val)
            -- upvalues: Diagnostics (upval)
            -- types: a1: table, a2: table
            DataPrefetch.resolve(a2.dataPrefetch)

            local pinnedItems = a2.pinnedItems
            u30.setOverscan(a2.overscan)
            u30.setContentAlignment(a2.contentAlignment)
            u30.setEndThreshold(a2.endThreshold)

            dataPrefetch = a2.dataPrefetch
            u147.configure(anchorConfig(a2))
            u162.configure(paginationConfig(a2))

            local v1 = u74.getContentInsets()
            u74.setOptions({
                isItemStickyKey = pinnedItems.isItemStickyHeader,
                pinnedStartItem = plannerItem(pinnedItems.pinnedStartItem),
                pinnedEndItem = plannerItem(pinnedItems.pinnedEndItem),
            })

            local v2 = true

            if pinnedItems.isItemStickyHeader == nil then
                v2 = true

                if pinnedItems.pinnedStartItem == nil then
                    v2 = pinnedItems.pinnedEndItem ~= nil
                end
            end

            u21 = v2
            local u59 = u74.getContentInsets()

            if u59.start ~= v1.start or u59.finish ~= v1.finish then
                applyCorrection(
                    a1,
                    u147.preserve(
                        {
                            preserveStartAnchor = true,
                            source = Diagnostics.ScrollCorrectionSource.Policy,
                            startInsetDelta = u59.start - v1.start,
                        },
                        function() -- Line: 1085; upvalues: u30 (upval), u59 (val)
                            u30.setInsets(u59.start, u59.finish)
                        end
                    )
                )
            end
        end

    local function setActiveMutation(a1, a2)
        -- Line: 1127
        -- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), u242 (ref), u238 (val)
        -- types: a1: table, a2: boolean
        if FFlagViewRecyclerReact084 then
            a1.settlesScroll = false
        elseif not FFlagViewRecyclerReact08 then
            a1.policyEligible = false
        else
            a1.settlesScroll = false
        end

        if a2 and not u242 then
            u238.invalidatePayloads()
        end

        u242 = a2
    end

    local setScrollOffsetMutation = nil

    if not FFlagViewRecyclerReact084 then
        setScrollOffsetMutation = nil

        if not FFlagViewRecyclerReact08 then
            function setScrollOffsetMutation(a1, a2)
                -- Line: 1147
                -- upvalues: u30 (val), u147 (val)
                -- types: a1: table, a2: number
                if u30.setScrollOffset(a2) then
                    u147.setViewport(a2)
                end
            end
        end
    end

    local function observeScrollOffsetMutation(a1, a2)
        -- Line: 1155
        -- upvalues: FFlagViewRecyclerReact084 (upval), ScrollObservationKind (upval), stopMotion (ref), u30 (val)
        -- upvalues: u147 (val)
        -- types: a1: table, a2: table
        if FFlagViewRecyclerReact084 and a2.kind == ScrollObservationKind.User then
            stopMotion()
        end

        local v1 = u30.setScrollOffset(a2.offset)

        if a2.kind == ScrollObservationKind.Programmatic then
            u147.observeHost(a2.offset)
        elseif v1 then
            u147.setViewport(a2.offset)
        end

        if a2.kind == ScrollObservationKind.User then
            a1.scrollMoved = true
        end
    end

    local animate = nil

    if not FFlagViewRecyclerReact084 then
        finishProgrammaticScroll = nil

        if FFlagViewRecyclerReact08 then
            function finishProgrammaticScroll(a1, a2) -- Line: 1251; upvalues: u147 (val); types: a1: table
                u147.scrolledProgrammatically(a2)

                a1.scrollPositionChanged = true
                a1.scrollPositionFollowsCorrection = false

                if a2 == nil then
                    a1.scrollMoved = true
                end
            end
        end

        function scrollToIndexMutation(a1, a2, a3)
            -- Line: 1260
            -- upvalues: FFlagViewRecyclerReact08 (upval), moveTo (ref), u30 (val), u147 (val)
            -- upvalues: finishProgrammaticScroll (ref)
            -- types: a1: table, a2: number
            if FFlagViewRecyclerReact08 then
                moveTo(a1, u30.offsetForItem(a2, a3))
            end

            u147.setItemTarget(a2, a3)

            if FFlagViewRecyclerReact08 then
                finishProgrammaticScroll(a1, nil)
                return
            end

            u30.scrollTo(u30.offsetForItem(a2, a3))

            a1.scrollPositionChanged = true
            a1.scrollPositionFollowsCorrection = false
            a1.scrollMoved = true
        end

        function scrollToOffsetMutation(a1, a2)
            -- Line: 1275
            -- upvalues: FFlagViewRecyclerReact08 (upval), moveTo (ref), finishProgrammaticScroll (ref), u147 (val)
            -- upvalues: u30 (val)
            -- types: a1: table, a2: number
            if FFlagViewRecyclerReact08 then
                moveTo(a1, a2)
                finishProgrammaticScroll(a1, nil)

                return
            end

            u147.setViewport(u30.scrollTo(a2))

            a1.scrollPositionChanged = true
            a1.scrollPositionFollowsCorrection = false
            a1.scrollMoved = true
        end
    else
        function finishProgrammaticScroll(a1, a2) -- Line: 1177; upvalues: u147 (val); types: a1: table
            u147.scrolledProgrammatically(a2)

            a1.scrollPositionChanged = true
            a1.scrollPositionFollowsCorrection = false

            if a2 == nil then
                a1.scrollMoved = true
            end
        end

        function animate(a1, a2)
            -- Line: 1188
            -- upvalues: ScrollMotion (upval), u253 (ref), stopMotion (ref), isLaidOut (ref), u254 (ref)
            -- upvalues: resolveMotionTarget (ref), u30 (val), u147 (val)
            -- types: a1: table?, a2: table
            if a1 ~= nil and a1.animated == true then
                ScrollMotion.validate(a1, "Virtualizer")

                local velocity = if u253 ~= nil then u253.velocity else 0
                stopMotion()

                if not isLaidOut() then
                    return false
                end

                u254 = a2
                local v1 = resolveMotionTarget()
                local v2 = u30.getScrollOffset()

                if v1 ~= nil and not ScrollMotion.isAtRest(v2, v1, velocity) then
                    u253 = ScrollMotion.start(v2, v1, u30.getLength(), velocity, ScrollMotion.resolve(a1))
                    u147.beginMotion()

                    return true
                end

                u254 = nil

                return false
            end

            return false
        end

        function scrollToIndexMutation(a1, a2, a3, a4)
            -- Line: 1216
            -- upvalues: dataSource (ref), animate (ref), stopMotion (ref), moveTo (ref), u30 (val), u147 (val)
            -- upvalues: finishProgrammaticScroll (ref)
            -- types: a1: table, a2: number, a4: table?
            local v1 = dataSource.getItemCount()

            if v1 > 0 then
                local v2 = math.clamp(a2, 1, v1)
                local v3 = {
                    kind = "index",
                    key = dataSource.getItemKey(v2),
                    indexHint = v2,
                    alignment = a3,
                }

                if animate(a4, v3) then
                    return
                end
            end

            stopMotion()
            moveTo(a1, u30.offsetForItem(a2, a3))
            u147.setItemTarget(a2, a3)
            finishProgrammaticScroll(a1, nil)
        end

        function scrollToOffsetMutation(a1, a2, a3)
            -- Line: 1237
            -- upvalues: animate (ref), stopMotion (ref), moveTo (ref), finishProgrammaticScroll (ref)
            -- types: a1: table, a2: number, a3: table?
            if animate(
                a3,
                {kind = "offset", offset = a2}
            ) then
                return
            end

            stopMotion()
            moveTo(a1, a2)
            finishProgrammaticScroll(a1, nil)
        end
    end

    local function scrollByMutation(a1, a2)
        -- Line: 1287
        -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (ref), moveTo (ref), u30 (val)
        -- upvalues: finishProgrammaticScroll (ref), FFlagViewRecyclerReact08 (upval), u147 (val)
        -- types: a1: table, a2: number
        if FFlagViewRecyclerReact084 then
            assert((math.abs(a2)) < (1 / 0), "Virtualizer: scroll delta must be finite")
            stopMotion()
            moveTo(a1, u30.getScrollOffset() + a2)
            finishProgrammaticScroll(a1, nil)

            return
        end

        if FFlagViewRecyclerReact08 then
            assert((math.abs(a2)) < (1 / 0), "Virtualizer: scroll delta must be finite")
            moveTo(a1, u30.getScrollOffset() + a2)
            finishProgrammaticScroll(a1, nil)

            return
        end

        u147.setViewport(u30.scrollBy(a2))

        a1.scrollPositionChanged = true
        a1.scrollPositionFollowsCorrection = false
        a1.scrollMoved = true
    end

    local stepAnimatedScrollMutation = nil

    if not FFlagViewRecyclerReact084 then
        function scrollToEdgeMutation(a1, a2)
            -- Line: 1357
            -- upvalues: FFlagViewRecyclerReact08 (upval), moveTo (ref), ScrollAlignment (upval), u30 (val)
            -- upvalues: finishProgrammaticScroll (ref), u147 (val), AutoScroll (upval), u179 (ref)
            -- types: a1: table
            if FFlagViewRecyclerReact08 then
                moveTo(a1, if a2 ~= ScrollAlignment.Start then u30.getContentLength() - u30.getLength() else 0)
                finishProgrammaticScroll(a1, a2)

                return
            end

            u147.setViewport(u30.scrollTo(AutoScroll.getTargetOffset(a2, u30.getContentLength(), u30.getLength())))
            u179.pin(a2)

            a1.scrollPositionChanged = true
            a1.scrollPositionFollowsCorrection = false
        end
    else
        function scrollToEdgeMutation(a1, a2, a3)
            -- Line: 1308
            -- upvalues: animate (ref), stopMotion (ref), moveTo (ref), ScrollAlignment (upval), u30 (val)
            -- upvalues: finishProgrammaticScroll (ref)
            -- types: a1: table, a3: table?
            if animate(
                a3,
                {kind = "edge", edge = a2}
            ) then
                return
            end

            stopMotion()
            moveTo(a1, if a2 ~= ScrollAlignment.Start then u30.getContentLength() - u30.getLength() else 0)
            finishProgrammaticScroll(a1, a2)
        end

        local function landMotion(a1)
            -- Line: 1322
            -- upvalues: u254 (ref), stopMotion (ref), findMotionIndex (ref), scrollToIndexMutation (ref)
            -- upvalues: scrollToEdgeMutation (ref), scrollToOffsetMutation (ref)
            -- types: a1: table
            local v1 = u254
            stopMotion()

            if v1.kind == "index" then
                local v2 = findMotionIndex(v1)

                if v2 == nil then
                    return
                end

                scrollToIndexMutation(a1, v2, v1.alignment, nil)

                return
            end

            if v1.kind == "edge" then
                scrollToEdgeMutation(a1, v1.edge, nil)
                return
            end

            scrollToOffsetMutation(a1, v1.offset, nil)
        end

        function stepAnimatedScrollMutation(a1, a2)
            -- Line: 1337
            -- upvalues: u253 (ref), resolveMotionTarget (ref), stopMotion (ref), isLaidOut (ref), landMotion (ref)
            -- upvalues: ScrollMotion (upval), u30 (val), moveTo (ref)
            -- types: a1: table, a2: number
            local v1 = u253
            local v2 = resolveMotionTarget()

            if v2 == nil then
                stopMotion()
                return
            end

            if not isLaidOut() then
                landMotion(a1)
                return
            end

            local v3, v4 = ScrollMotion.step(v1, u30.getScrollOffset(), v2, u30.getLength(), a2)

            if v4 then
                landMotion(a1)
                return
            end

            moveTo(a1, v3)
        end
    end

    local function setViewportSizeMutation(a1, a2, a3)
        -- Line: 1376
        -- upvalues: u30 (val), layout (ref), u238 (val), FFlagViewRecyclerReact084 (upval)
        -- upvalues: FFlagViewRecyclerReact08 (upval), ScrollAlignment (upval), u147 (val)
        -- types: a1: table, a2: number, a3: number
        local v1 = u30.getLength()
        local v2 = u30.getContentLength() - v1 - u30.getScrollOffset()

        if u30.setSize(a2, a3) then
            local v3

            if layout.setViewportCrossAxisLength(a3) then
                u238.invalidateLayout()
            end

            if FFlagViewRecyclerReact084 then
                v3 = v1 > 0
            elseif not FFlagViewRecyclerReact08 then
                v3 = false

                if v1 > 0 then
                    v3 = a2 ~= v1
                end
            else
                v3 = v1 > 0
            end

            if v3 then
                v3 = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then
                        u30.getContentAlignment() == ScrollAlignment.End
                    else
                        a2 ~= v1
                else
                    a2 ~= v1

                if v3 then
                    v3 = if not FFlagViewRecyclerReact084 then
                        if not FFlagViewRecyclerReact08 then
                            u147.allowsPolicyOffset()
                        else
                            u30.getContentAlignment() == ScrollAlignment.End
                    else
                        u30.getContentAlignment() == ScrollAlignment.End

                    if v3 then
                        if FFlagViewRecyclerReact084 then
                            a1.keptDistanceFromEnd = math.max(0, v2)
                        elseif not FFlagViewRecyclerReact08 then
                            u30.refresh()

                            v3 = u30.getScrollOffset()
                            local v4 = u30.scrollTo(u30.getContentLength() - a2 - math.max(0, v2))

                            if v4 ~= v3 then
                                u147.setViewport(v4)

                                a1.scrollPositionChanged = true
                                a1.scrollPositionFollowsCorrection = false
                            end
                        else
                            a1.keptDistanceFromEnd = math.max(0, v2)
                        end
                    end
                end
            end
        end

        a1.viewportChanged = true
    end

    u246 = makeRecord((beginTransaction()))

    return {
        activate = function()
            -- Line: 1431
            -- upvalues: transact (ref), u41 (ref), readKeys (val), layout (ref), DataSourceChangeType (upval)
            -- upvalues: FFlagViewRecyclerReact084 (upval), resolveItemEstimates (ref), u30 (val), u74 (val), u238 (val)
            -- upvalues: u503 (ref)
            return transact(function(a1)
                -- Line: 1432
                -- upvalues: u41 (upval), readKeys (upval), layout (upval), DataSourceChangeType (upval)
                -- upvalues: FFlagViewRecyclerReact084 (upval), resolveItemEstimates (upval), u30 (upval), u74 (upval)
                -- upvalues: u238 (upval), u503 (upval)
                if not u41 then
                    u41 = true
                    local v1 = readKeys()

                    layout.applyDataSourceChange({type = DataSourceChangeType.Reset, keys = v1})

                    if FFlagViewRecyclerReact084 then
                        resolveItemEstimates()
                    end

                    u30.refresh()

                    u74.applyDataSourceChange({
                        changes = {{type = DataSourceChangeType.Reset, keys = v1}},
                        previousItemCount = #v1,
                        itemCount = #v1,
                    })

                    u238.invalidateKeys()
                    u503()
                end

                a1.viewportChanged = true
            end)
        end,
        setActive = function(a1) -- Line: 1448; upvalues: transact (ref), setActiveMutation (val)
            return transact(setActiveMutation, a1)
        end,
        observeScrollOffset = function(a1) -- Line: 1451; upvalues: transact (ref), observeScrollOffsetMutation (val)
            return transact(observeScrollOffsetMutation, a1)
        end,
        scrollToIndex = if not FFlagViewRecyclerReact084 then
            function(a1, a2) -- Line: 1458; upvalues: transact (ref), scrollToIndexMutation (ref)
                return transact(scrollToIndexMutation, a1, a2)
            end
        else
            function(a1, a2, a3) -- Line: 1455; upvalues: transact (ref), scrollToIndexMutation (ref)
                return transact(scrollToIndexMutation, a1, a2, a3)
            end,
        scrollToOffset = if not FFlagViewRecyclerReact084 then
            function(a1) -- Line: 1465; upvalues: transact (ref), scrollToOffsetMutation (ref)
                return transact(scrollToOffsetMutation, a1)
            end
        else
            function(a1, a2) -- Line: 1462; upvalues: transact (ref), scrollToOffsetMutation (ref)
                return transact(scrollToOffsetMutation, a1, a2)
            end,
        scrollToStart = if not FFlagViewRecyclerReact084 then
            function()
                -- Line: 1472
                -- upvalues: transact (ref), scrollToEdgeMutation (ref), FFlagViewRecyclerReact08 (upval)
                -- upvalues: ScrollAlignment (upval), AutoScrollTarget (upval)
                return transact(scrollToEdgeMutation, (if not FFlagViewRecyclerReact08 then AutoScrollTarget else ScrollAlignment).Start)
            end
        else
            function(a1) -- Line: 1469; upvalues: transact (ref), scrollToEdgeMutation (ref), ScrollAlignment (upval)
                return transact(scrollToEdgeMutation, ScrollAlignment.Start, a1)
            end,
        scrollToEnd = if not FFlagViewRecyclerReact084 then
            function()
                -- Line: 1482
                -- upvalues: transact (ref), scrollToEdgeMutation (ref), FFlagViewRecyclerReact08 (upval)
                -- upvalues: ScrollAlignment (upval), AutoScrollTarget (upval)
                return transact(scrollToEdgeMutation, (if not FFlagViewRecyclerReact08 then AutoScrollTarget else ScrollAlignment).End)
            end
        else
            function(a1) -- Line: 1479; upvalues: transact (ref), scrollToEdgeMutation (ref), ScrollAlignment (upval)
                return transact(scrollToEdgeMutation, ScrollAlignment.End, a1)
            end,
        scrollBy = function(a1) -- Line: 1488; upvalues: transact (ref), scrollByMutation (val)
            return transact(scrollByMutation, a1)
        end,
        stepAnimatedScroll = if not FFlagViewRecyclerReact084 then
            nil
        else
            function(a1)
                -- Line: 1492
                -- upvalues: u253 (ref), u246 (ref), transact (ref), stepAnimatedScrollMutation (ref)
                if u253 == nil then
                    return u246
                end

                return transact(stepAnimatedScrollMutation, a1)
            end,
        stopAnimatedScroll = if not FFlagViewRecyclerReact084 then
            nil
        else
            function() -- Line: 1500; upvalues: u253 (ref), u246 (ref), transact (ref), stopMotion (ref)
                if u253 == nil then
                    return u246
                end

                return transact(function() -- Line: 1504; upvalues: stopMotion (upval)
                    stopMotion()
                end)
            end,
        restoreScrollAnchorSnapshot = function(a1)
            -- Line: 1509
            -- upvalues: transact (ref), FFlagViewRecyclerReact084 (upval), stopMotion (ref), moveTo (ref), u147 (val)
            -- upvalues: u30 (val), finishProgrammaticScroll (ref), FFlagViewRecyclerReact08 (upval)
            return transact(function(a1_2)
                -- Line: 1510
                -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (upval), moveTo (upval), u147 (upval)
                -- upvalues: a1 (val), u30 (upval), finishProgrammaticScroll (upval), FFlagViewRecyclerReact08 (upval)
                if FFlagViewRecyclerReact084 then
                    stopMotion()
                    moveTo(a1_2, u147.snapshotOffset(a1))
                    u147.restore(a1, u30.getScrollOffset())
                    finishProgrammaticScroll(a1_2, nil)

                    return
                end

                if FFlagViewRecyclerReact08 then
                    moveTo(a1_2, u147.snapshotOffset(a1))
                    u147.restore(a1, u30.getScrollOffset())
                    finishProgrammaticScroll(a1_2, nil)

                    return
                end

                u147.restore(a1, u30.scrollTo(u147.snapshotOffset(a1)))

                a1_2.scrollPositionChanged = true
                a1_2.scrollPositionFollowsCorrection = false
                a1_2.scrollMoved = true
            end)
        end,
        setViewportSize = function(a1, a2) -- Line: 1529; upvalues: transact (ref), setViewportSizeMutation (val)
            return transact(setViewportSizeMutation, a1, a2)
        end,
        setPolicy = function(a1) -- Line: 1532; upvalues: FFlagViewRecyclerReact084 (upval), transact (ref), setPolicy (ref)
            if FFlagViewRecyclerReact084 then
                return transact(setPolicy, a1)
            end

            return transact(function() -- Line: 1536; upvalues: setPolicy (upval), a1 (val)
                setPolicy(a1)
            end)
        end,
        setDataSource = function(a1)
            -- Line: 1541
            -- upvalues: transact (ref), FFlagViewRecyclerReact084 (upval), stopMotion (ref), dataSource (ref)
            -- upvalues: u245 (ref), u74 (val), resetData (val)
            return transact(function(a1_2)
                -- Line: 1542
                -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (upval), a1 (val), dataSource (upval)
                -- upvalues: u245 (upval), u74 (upval), resetData (upval)
                if FFlagViewRecyclerReact084 then
                    stopMotion()
                end

                local v1 = a1

                if v1 ~= dataSource then
                    if u245 ~= nil then
                        u245()

                        u245 = nil
                    end

                    dataSource = v1
                end

                u74.setItemSequence(dataSource)
                resetData()

                a1_2.replaced = true
            end)
        end,
        setLayout = function(a1)
            -- Line: 1551
            -- upvalues: transact (ref), FFlagViewRecyclerReact084 (upval), stopMotion (ref), layout (ref), u30 (val)
            -- upvalues: u238 (val), u147 (val), readKeys (val), DataSourceChangeType (upval)
            -- upvalues: resolveItemEstimates (ref)
            return transact(function()
                -- Line: 1552
                -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (upval), a1 (val), layout (upval)
                -- upvalues: u30 (upval), u238 (upval), u147 (upval), readKeys (upval), DataSourceChangeType (upval)
                -- upvalues: resolveItemEstimates (upval)
                if FFlagViewRecyclerReact084 then
                    stopMotion()
                end

                u30.setLayout(a1)

                local v1 = u30.getCrossAxisLength()

                if v1 > 0 then
                    a1.setViewportCrossAxisLength(v1)
                end

                u238.invalidateLayout()
                u147.reset()

                local v2 = readKeys()
                a1.applyDataSourceChange({type = DataSourceChangeType.Reset, keys = v2})

                if FFlagViewRecyclerReact084 then
                    resolveItemEstimates()
                end

                u30.refresh()
            end)
        end,
        setDataSourceAndLayout = function(a1, a2)
            -- Line: 1561
            -- upvalues: transact (ref), FFlagViewRecyclerReact084 (upval), stopMotion (ref), dataSource (ref)
            -- upvalues: u245 (ref), u74 (val), layout (ref), u30 (val), u238 (val), resetData (val)
            return transact(function(a1_2)
                -- Line: 1562
                -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (upval), a1 (val), dataSource (upval)
                -- upvalues: u245 (upval), u74 (upval), a2 (val), layout (upval), u30 (upval), u238 (upval)
                -- upvalues: resetData (upval)
                if FFlagViewRecyclerReact084 then
                    stopMotion()
                end

                local v1 = a1

                if v1 ~= dataSource then
                    if u245 ~= nil then
                        u245()

                        u245 = nil
                    end

                    dataSource = v1
                end

                u74.setItemSequence(dataSource)

                layout = a2
                u30.setLayout(a2)

                local v2 = u30.getCrossAxisLength()

                if v2 > 0 then
                    a2.setViewportCrossAxisLength(v2)
                end

                u238.invalidateLayout()
                resetData()

                a1_2.replaced = true
            end)
        end,
        refresh = function() -- Line: 1572; upvalues: transact (ref), u238 (val)
            return transact(function() -- Line: 1573; upvalues: u238 (upval)
                u238.invalidateKeys()
                u238.invalidatePayloads()
            end)
        end,
        submitMeasurements = function(a1) -- Line: 1578; upvalues: transact (ref), submitMeasurements (val)
            return transact(submitMeasurements, a1)
        end,
        getCurrent = function() -- Line: 1581; upvalues: u246 (ref)
            return u246
        end,
        getItemLayout = function(a1) -- Line: 1584; upvalues: layout (ref)
            return layout.getItemLayout(a1)
        end,
        getScrollOffsetForItem = function(a1, a2) -- Line: 1587; upvalues: u30 (val)
            return u30.offsetForItem(a1, a2)
        end,
        captureScrollAnchorSnapshot = function() -- Line: 1590; upvalues: u246 (ref), dataSource (ref), layout (ref)
            local v1 = u246
            local visibleRange = v1.visibleRange
            local scrollOffset = v1.scrollState.scrollOffset

            if not (visibleRange.firstIndex <= visibleRange.lastIndex) then
                return {offsetWithinItem = 0, fallbackScrollOffset = scrollOffset}
            end

            local firstIndex = visibleRange.firstIndex

            return {
                anchorKey = dataSource.getItemKey(firstIndex),
                anchorIndex = firstIndex,
                offsetWithinItem = scrollOffset - v1.contentStartOffset
                    - layout.getItemLayout(firstIndex).startOffset,
                fallbackScrollOffset = scrollOffset,
            }
        end,
        destroy = function()
            -- Line: 1612
            -- upvalues: u243 (ref), transact (ref), FFlagViewRecyclerReact084 (upval), stopMotion (ref)
            -- upvalues: FFlagViewRecyclerReact08 (upval), u245 (ref), u238 (val), u94 (val), u74 (val)
            if u243 then
                return
            end

            transact(function(a1)
                -- Line: 1616
                -- upvalues: FFlagViewRecyclerReact084 (upval), stopMotion (upval), FFlagViewRecyclerReact08 (upval)
                -- upvalues: u245 (upval), u238 (upval), u94 (upval), u74 (upval), u243 (upval)
                if FFlagViewRecyclerReact084 then
                    a1.settlesScroll = false
                    stopMotion()
                elseif not FFlagViewRecyclerReact08 then
                    a1.policyEligible = false
                else
                    a1.settlesScroll = false
                end

                if u245 ~= nil then
                    u245()

                    u245 = nil
                end

                a1.departed = u238.release()
                u238.destroy()
                u94.destroy()
                u74.destroy()

                u243 = true
            end)
        end,
        setScrollOffset = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function(a1) -- Line: 1640; upvalues: transact (ref), setScrollOffsetMutation (ref)
                    return transact(setScrollOffsetMutation, a1)
                end
            else
                nil
        else
            nil,
    }
end