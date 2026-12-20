-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.useMarqueeActiveTiles
-- Decompile time: 160.54 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local marqueeEligibility = require(script.Parent.marqueeEligibility)
local scrollPause = require(script.Parent.scrollPause)
local tileVisibility = require(script.Parent.tileVisibility)
local Enums = require(SocialCarousel.Common.Enums)

local function defaultPointerPosition() -- Line: 71; upvalues: UserInputService (val), GuiService (val)
    return (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
end

local function tileIdUnderPointer(a1, a2) -- Line: 76; upvalues: Enums (val); types: a1: userdata, a2: function
    local Attribute, Parent

    for i, v in ipairs(a2(a1.X, a1.Y)) do
        Parent = v

        while Parent ~= nil do
            Attribute = Parent:GetAttribute(Enums.MarqueeFriendIdAttribute)

            if typeof(Attribute) == "string" then
                return Attribute
            end

            Parent = Parent.Parent
        end
    end

    return nil
end

local function drawsOnTop(a1) -- Line: 96; types: a1: userdata
    if a1:IsA("GuiObject") and a1.Visible then
        if a1.BackgroundTransparency < 0.95 then
            return true
        end

        if not a1:IsA("ImageLabel") and not a1:IsA("ImageButton") then
            return false
        end

        local v1 = false

        if a1.Image ~= "" then
            v1 = a1.ImageTransparency < 0.95
        end

        return v1
    end

    return false
end

local function isCoveredAt(a1, a2, a3, a4)
    -- Line: 110
    -- upvalues: drawsOnTop (val)
    -- types: a1: userdata, a2: function, a3: number, a4: number
    for i, j in a2(a3, a4) do
        if j ~= a1 and not j:IsDescendantOf(a1) then
            if not a1:IsDescendantOf(j) and drawsOnTop(j) then
                return true
            end

            continue
        end

        return false
    end

    return false
end

local function indexOfTileId(a1, a2) -- Line: 124; types: a1: table, a2: string
    for i, v in ipairs(a1) do
        if v.id == a2 then
            return i
        end
    end

    return nil
end

local function lastLocationFor(a1, a2) -- Line: 133; types: a1: table, a2: string
    local lastLocation, presence

    for i, v in ipairs(a1) do
        if v.id == a2 then
            presence = v.presence
            lastLocation = if presence == nil then nil else presence.lastLocation

            if lastLocation ~= nil and lastLocation ~= "" then
                return lastLocation
            end

            return nil
        end
    end

    return nil
end

return {
    useMarqueeActiveTiles = function(a1, a2, a3, a4, a5, a6)
        -- Line: 152
        -- upvalues: React (val), scrollPause (val), lastLocationFor (val), marqueeEligibility (val), RunService (val)
        -- upvalues: UserInputService (val), tileVisibility (val), isCoveredAt (val), GuiService (val)
        -- upvalues: tileIdUnderPointer (val), Signals (val)
        -- types: a1: table, a2: table, a3: table?, a4: table?, a5: function?, a6: function?
        local cardHoldsTile, clearActiveTile, joinCardIsOpen, joinCardUserId, loopsRemainingMap, publishIndex,
            refUserId, tileById, u101, u110, u119, u123, u127, u173, u182, u36, u45, u51, u55, u70, u76, u81, u85,
            u89, u93, useEffect, useEffect_2, v1, v2, v3, v4, v5, v6, v7

        if a2.restoredTileId ~= nil then
            if a2.tiles ~= nil then
                local tiles = a2.tiles
                local restoredTileId = a2.restoredTileId

                for i, v in ipairs(tiles) do
                    if v.id == restoredTileId then
                        v5 = i
                        v6, u36 = React.useState(
                            if v5 == nil then {} else {[v5] = true}
                        )
                        v7, u45 = React.useState(v5 ~= nil)
                        u51 = React.useRef(scrollPause.initialState())
                        u55 = React.useRef({})

                        if a2.loopsRemainingStore ~= nil then
                            u55.current = a2.loopsRemainingStore.getLoopsRemaining(false)
                        end

                        u70 = React.useRef(a2.restoredTileId)
                        u76 = React.useRef(v5)
                        v1, u81 = React.useState(0)
                        u85 = React.useRef(0)
                        u89 = React.useRef(a2)
                        u89.current = a2
                        u93 = React.useRef(function() -- Line: 189
                        end)
                        u101 = React.useRef(if a2.restoredTileId == nil then 0 else 1)
                        u110 = React.useRef(a2.restoredTileId ~= nil)
                        u119 = React.useRef(a2.restoredTileId ~= nil)
                        u123 = React.useRef(nil)
                        u127 = React.useRef(false)

                        function refUserId(a1) -- Line: 201; types: a1: table?
                            if a1 == nil then
                                return nil
                            end

                            return a1.current
                        end

                        function joinCardUserId(a1) -- Line: 209; types: a1: table
                            if a1.joinPopoverUserId ~= nil then
                                return a1.joinPopoverUserId
                            end

                            local joinSheetUserIdRef = a1.joinSheetUserIdRef
                            local current = if joinSheetUserIdRef ~= nil then
                                joinSheetUserIdRef.current
                            else
                                nil

                            if current ~= nil then
                                return current
                            end

                            local joinPopoverUserIdRef = a1.joinPopoverUserIdRef

                            if joinPopoverUserIdRef == nil then
                                return nil
                            end

                            return joinPopoverUserIdRef.current
                        end

                        function joinCardIsOpen(a1) -- Line: 220; types: a1: table
                            local joinPopoverUserId

                            if a1.homeBlurredOrJoinCardOpen == true then
                                return true
                            end

                            if a1.joinPopoverUserId == nil then
                                local joinSheetUserIdRef = a1.joinSheetUserIdRef
                                local current = if joinSheetUserIdRef ~= nil then
                                    joinSheetUserIdRef.current
                                else
                                    nil

                                if current == nil then
                                    local joinPopoverUserIdRef = a1.joinPopoverUserIdRef
                                    joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                        joinPopoverUserIdRef.current
                                    else
                                        nil
                                else
                                    joinPopoverUserId = current
                                end
                            else
                                joinPopoverUserId = a1.joinPopoverUserId
                            end

                            return joinPopoverUserId ~= nil
                        end

                        function cardHoldsTile(a1, a2) -- Line: 229; types: a1: table, a2: string
                            local joinPopoverUserId_2, v1

                            if a1.homeBlurredOrJoinCardOpen ~= true then
                                local joinPopoverUserId

                                if a1.joinPopoverUserId == nil then
                                    local joinSheetUserIdRef = a1.joinSheetUserIdRef
                                    local current = if joinSheetUserIdRef ~= nil then
                                        joinSheetUserIdRef.current
                                    else
                                        nil

                                    if current == nil then
                                        local joinPopoverUserIdRef = a1.joinPopoverUserIdRef
                                        joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                            joinPopoverUserIdRef.current
                                        else
                                            nil
                                    else
                                        joinPopoverUserId = current
                                    end
                                else
                                    joinPopoverUserId = a1.joinPopoverUserId
                                end

                                v1 = joinPopoverUserId ~= nil
                            else
                                v1 = true
                            end

                            if not v1 then
                                return false
                            end

                            if a1.joinPopoverUserId == nil then
                                local joinSheetUserIdRef_2 = a1.joinSheetUserIdRef
                                local current_2 = if joinSheetUserIdRef_2 ~= nil then
                                    joinSheetUserIdRef_2.current
                                else
                                    nil

                                if current_2 == nil then
                                    local joinPopoverUserIdRef_2 = a1.joinPopoverUserIdRef
                                    joinPopoverUserId_2 = if joinPopoverUserIdRef_2 ~= nil then
                                        joinPopoverUserIdRef_2.current
                                    else
                                        nil
                                else
                                    joinPopoverUserId_2 = current_2
                                end
                            else
                                joinPopoverUserId_2 = a1.joinPopoverUserId
                            end

                            local v2 = true

                            if joinPopoverUserId_2 ~= nil then
                                v2 = joinPopoverUserId_2 == a2
                            end

                            return v2
                        end

                        function loopsRemainingMap() -- Line: 237; upvalues: u89 (val), u55 (val)
                            local loopsRemainingStore = u89.current.loopsRemainingStore

                            if loopsRemainingStore ~= nil then
                                return loopsRemainingStore.getLoopsRemaining(false)
                            end

                            return u55.current
                        end

                        function publishIndex(a1) -- Line: 245; upvalues: u76 (val), u36 (val); types: a1: number?
                            if u76.current == a1 then
                                return
                            end

                            u76.current = a1

                            if a1 == nil then
                                u36({})
                                return
                            end

                            u36({[a1] = true})
                        end

                        function clearActiveTile() -- Line: 257; upvalues: u70 (val), u76 (val), u36 (val)
                            u70.current = nil

                            if u76.current == nil then
                                return
                            end

                            u76.current = nil
                            u36({})
                        end

                        v2 = React.useCallback(
                            function(a1)
                                -- Line: 262
                                -- upvalues: u119 (val), u89 (val), lastLocationFor (upval), marqueeEligibility (upval)
                                -- upvalues: u55 (val), u51 (val), u70 (val), publishIndex (val), u85 (val), u81 (val)
                                -- types: a1: string
                                local loopsRemainingStore_3, v1
                                u119.current = false
                                local current = u89.current

                                if current.idleSequenceEnabled ~= true then
                                    return
                                end

                                local tiles = current.tiles or {}
                                local v2 = lastLocationFor(tiles, a1)

                                if v2 == nil then
                                    return
                                end

                                local recordFinishedLoop = marqueeEligibility.recordFinishedLoop
                                local loopsRemainingStore = u89.current.loopsRemainingStore

                                recordFinishedLoop(if loopsRemainingStore == nil then u55.current else loopsRemainingStore.getLoopsRemaining(false), a1, v2)

                                local v3 = {interacting = false}
                                local direction = current.direction
                                    or Enum.TextDirection.LeftToRight
                                v3.direction = direction
                                v3.reducedMotion = current.reducedMotion == true
                                local loopsRemainingStore_2 = u89.current.loopsRemainingStore
                                v3.loopsRemaining = if loopsRemainingStore_2 == nil then
                                    u55.current
                                else
                                    loopsRemainingStore_2.getLoopsRemaining(false)
                                v3.canvasX = u51.current.canvasX or 0
                                v3.containerWidth = current.containerWidth
                                v3.tileWidth = current.tileWidth
                                v3.gap = current.columnGap
                                local v4 = marqueeEligibility.resolveActiveTileId(tiles, v3, a1)

                                if v4 ~= a1 then
                                    v4 = marqueeEligibility.nextEligibleAfter(tiles, a1, v3)
                                end

                                u70.current = v4
                                local v5 = publishIndex

                                if v4 ~= nil then
                                    for i, v in ipairs(tiles) do
                                        if v.id == v4 then
                                            v5(i)

                                            if v4 == nil then
                                                return
                                            end

                                            v5 = lastLocationFor(tiles, v4)

                                            if v5 == nil then
                                                return
                                            end

                                            loopsRemainingStore_3 = u89.current.loopsRemainingStore
                                            v1 = (if loopsRemainingStore_3 == nil then u55.current else loopsRemainingStore_3.getLoopsRemaining(false))[marqueeEligibility.loopKey(v4, v5)]

                                            if v1 ~= nil and v1 < marqueeEligibility.DEFAULT_LOOPS then
                                                u85.current = u85.current + 1
                                                u81(u85.current)
                                            end

                                            return
                                        end
                                    end
                                end

                                v5(nil)

                                if v4 == nil then
                                    return
                                end

                                v5 = lastLocationFor(tiles, v4)

                                if v5 == nil then
                                    return
                                end

                                loopsRemainingStore_3 = u89.current.loopsRemainingStore
                                v1 = (if loopsRemainingStore_3 == nil then u55.current else loopsRemainingStore_3.getLoopsRemaining(false))[marqueeEligibility.loopKey(v4, v5)]

                                if v1 ~= nil and v1 < marqueeEligibility.DEFAULT_LOOPS then
                                    u85.current = u85.current + 1
                                    u81(u85.current)
                                end
                            end,
                            {}
                        )

                        function tileById(a1, a2) -- Line: 310; types: a1: table, a2: string
                            for i, v in ipairs(a1) do
                                if v.id == a2 then
                                    return v
                                end
                            end

                            return nil
                        end

                        u173 = React.useCallback(
                            function(a1)
                                -- Line: 322
                                -- upvalues: u89 (val), marqueeEligibility (upval), u123 (val), u70 (val), u76 (val)
                                -- upvalues: publishIndex (val), u85 (val), u81 (val)
                                -- types: a1: string
                                local current = u89.current

                                if current.manualMarqueeEnabled == true
                                    and current.reducedMotion ~= true then
                                    local v1, v2
                                    local tiles = current.tiles or {}

                                    for i, v in ipairs(tiles) do
                                        if v.id == a1 then
                                            v1 = v

                                            if v1 ~= nil and marqueeEligibility.isHoverEligible(v1) then
                                                u123.current = nil

                                                if u70.current == a1 and u76.current ~= nil then
                                                    return
                                                end

                                                u70.current = a1

                                                for i2, i3 in ipairs(tiles) do
                                                    if i3.id == a1 then
                                                        publishIndex(i2)

                                                        u85.current = u85.current + 1
                                                        u81(u85.current)

                                                        return
                                                    end
                                                end

                                                v2(nil)

                                                u85.current = u85.current + 1
                                                u81(u85.current)

                                                return
                                            end

                                            return
                                        end
                                    end

                                    v1 = nil

                                    if v1 ~= nil and marqueeEligibility.isHoverEligible(v1) then
                                        u123.current = nil

                                        if u70.current == a1 and u76.current ~= nil then
                                            return
                                        end

                                        u70.current = a1

                                        for i4, j in ipairs(tiles) do
                                            if j.id == a1 then
                                                publishIndex(i4)

                                                u85.current = u85.current + 1
                                                u81(u85.current)

                                                return
                                            end
                                        end

                                        v2(nil)

                                        u85.current = u85.current + 1
                                        u81(u85.current)
                                    end
                                end
                            end,
                            {}
                        )
                        v3 = React.useCallback(
                            function(a1)
                                -- Line: 347
                                -- upvalues: u89 (val), u70 (val), u123 (val), u76 (val), u36 (val)
                                -- types: a1: string
                                local v1
                                local current = u89.current

                                if current.homeBlurredOrJoinCardOpen ~= true then
                                    local joinPopoverUserId

                                    if current.joinPopoverUserId == nil then
                                        local joinSheetUserIdRef = current.joinSheetUserIdRef
                                        local current_2 = if joinSheetUserIdRef ~= nil then
                                            joinSheetUserIdRef.current
                                        else
                                            nil

                                        if current_2 == nil then
                                            local joinPopoverUserIdRef = current.joinPopoverUserIdRef
                                            joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                                joinPopoverUserIdRef.current
                                            else
                                                nil
                                        else
                                            joinPopoverUserId = current_2
                                        end
                                    else
                                        joinPopoverUserId = current.joinPopoverUserId
                                    end

                                    v1 = joinPopoverUserId ~= nil
                                else
                                    v1 = true
                                end

                                if v1 then
                                    if u70.current == a1 then
                                        u123.current = a1
                                    end

                                    return
                                end

                                if current.manualMarqueeEnabled ~= true or u70.current ~= a1 then
                                    return
                                end

                                u70.current = nil

                                if u76.current == nil then
                                    return
                                end

                                u76.current = nil
                                u36({})
                            end,
                            {}
                        )
                        u182 = React.useRef({})
                        useEffect = React.useEffect
                        v4 = {
                            a1,
                            a3,
                            a4,
                            a5,
                            a6,
                            a2.tileCount,
                            a2.containerWidth,
                            a2.tileWidth,
                            a2.columnGap,
                            a2.tiles,
                            a2.direction,
                            a2.reducedMotion,
                            a2.idleSequenceEnabled,
                            a2.manualMarqueeEnabled,
                            a2.joinPopoverUserId,
                            a2.loopsRemainingStore,
                            a2.marqueeEnabled,
                        }

                        useEffect(
                            function()
                                -- Line: 371
                                -- upvalues: a2 (val), a1 (val), a3 (val), RunService (upval), a4 (val)
                                -- upvalues: UserInputService (upval), a5 (val), u182 (val), tileVisibility (upval)
                                -- upvalues: isCoveredAt (upval), u89 (val), u127 (val), u119 (val)
                                -- upvalues: marqueeEligibility (upval), u70 (val), u45 (val), publishIndex (val)
                                -- upvalues: u123 (val), a6 (val), GuiService (upval), tileIdUnderPointer (upval)
                                -- upvalues: u76 (val), u36 (val), u173 (val), u55 (val), u51 (val), u101 (val)
                                -- upvalues: scrollPause (upval), u110 (val), u93 (val)
                                if a2.marqueeEnabled == false then
                                    return
                                end

                                local current = a1.current

                                if current == nil then
                                    return
                                end

                                local Heartbeat = a3

                                if not Heartbeat then
                                    Heartbeat = RunService.Heartbeat
                                end

                                local v1 = a4 or UserInputService
                                local u10 = a5

                                if not u10 then
                                    function u10(a1, a2)
                                        -- Line: 385
                                        -- upvalues: current (val)
                                        -- types: a1: number, a2: number
                                        local v1 = current:FindFirstAncestorWhichIsA("BasePlayerGui")

                                        if v1 == nil then
                                            return {}
                                        end

                                        return v1:GetGuiObjectsAtPosition(a1, a2)
                                    end
                                end

                                local u240 = nil
                                local current_2 = u182.current
                                local u220 = {}
                                u220.current = next(current_2) ~= nil
                                local apply = nil

                                local function stopHeartbeat() -- Line: 398; upvalues: u240 (ref)
                                    if u240 then
                                        u240:Disconnect()

                                        u240 = nil
                                    end
                                end

                                local function scrollRange(a1) -- Line: 407; types: a1: userdata
                                    return (math.max(a1.CanvasSize.Y.Offset + a1.CanvasSize.Y.Scale * a1.AbsoluteSize.Y, a1.AbsoluteCanvasSize.Y))
                                        - a1.AbsoluteSize.Y
                                end

                                local function verticalPage() -- Line: 414; upvalues: current (val)
                                    local v1
                                    local v2 = nil
                                    local v3 = 0
                                    local Parent = current.Parent

                                    while Parent ~= nil do
                                        if Parent:IsA("ScrollingFrame") then
                                            v1 = (math.max(Parent.CanvasSize.Y.Offset + Parent.CanvasSize.Y.Scale * Parent.AbsoluteSize.Y, Parent.AbsoluteCanvasSize.Y))
                                                - Parent.AbsoluteSize.Y

                                            if v3 < v1 then
                                                v2 = Parent
                                                v3 = v1
                                            end
                                        end

                                        Parent = Parent.Parent
                                    end

                                    return v2
                                end

                                local function verticalCanvasY() -- Line: 431; upvalues: verticalPage (val)
                                    local v1 = verticalPage()

                                    if v1 == nil then
                                        return nil
                                    end

                                    return v1.CanvasPosition.Y
                                end

                                local function rowIsInsidePage()
                                    -- Line: 440
                                    -- upvalues: verticalPage (val), tileVisibility (upval), current (val)
                                    local v1 = verticalPage()

                                    if v1 == nil then
                                        return true
                                    end

                                    return tileVisibility.isAtLeast70PercentVerticallyVisible(current.AbsolutePosition.Y, current.AbsoluteSize.Y, v1.AbsolutePosition.Y, v1.AbsoluteSize.Y)
                                end

                                local function rowIsVerticallyEligible()
                                    -- Line: 454
                                    -- upvalues: verticalPage (val), tileVisibility (upval), current (val)
                                    -- upvalues: isCoveredAt (upval), u10 (val)
                                    local v1, v2
                                    local v3 = verticalPage()

                                    if not (if v3 ~= nil then
                                        tileVisibility.isAtLeast70PercentVerticallyVisible(current.AbsolutePosition.Y, current.AbsoluteSize.Y, v3.AbsolutePosition.Y, v3.AbsoluteSize.Y)
                                    else
                                        true) then
                                        return false
                                    end

                                    local v4 = verticalPage()

                                    if v4 == nil then
                                        return true
                                    end

                                    local Y = current.AbsolutePosition.Y
                                    local Y_2 = current.AbsoluteSize.Y
                                    local Y_3 = v4.AbsolutePosition.Y
                                    local Y_4 = v4.AbsoluteSize.Y
                                    local v5 = current.AbsolutePosition.X
                                        + current.AbsoluteSize.X / 2
                                    local v6 = 0

                                    for i = 1, 20 do
                                        v1 = Y + (i - 0.5) * Y_2 / 20
                                        v2 = false

                                        if Y_3 <= v1 then
                                            v2 = v1 <= Y_3 + Y_4
                                        end

                                        if v2 and not isCoveredAt(current, u10, v5, v1) then
                                            v6 = v6 + 1
                                        end
                                    end

                                    local v7 = v6 / 20

                                    return tileVisibility.MIN_VISIBLE_FRACTION <= v7
                                end

                                local function publish(a1, a2)
                                    -- Line: 481
                                    -- upvalues: u89 (upval), u127 (upval), u119 (upval), marqueeEligibility (upval)
                                    -- upvalues: u70 (upval), u45 (upval), publishIndex (upval), u123 (upval)
                                    -- upvalues: a6 (upval), UserInputService (upval), GuiService (upval)
                                    -- upvalues: tileIdUnderPointer (upval), u10 (val), u76 (upval), u36 (upval)
                                    -- upvalues: u173 (upval), u55 (upval)
                                    -- types: a1: number, a2: boolean?
                                    local current, current_2, current_3, current_4, current_5, current_6, current_7,
                                        current_8, direction, joinPopoverUserId, joinPopoverUserIdRef,
                                        joinPopoverUserIdRef_2, joinPopoverUserIdRef_3, joinPopoverUserId_2,
                                        joinPopoverUserId_3, joinSheetUserIdRef, joinSheetUserIdRef_2,
                                        joinSheetUserIdRef_3, loopsRemainingStore, restoredTileId, tiles, tiles_2,
                                        tiles_3, tiles_4, v1, v2, v3, v4, v5, v6
                                    local dispatch = 0

                                    while true do
                                        if dispatch < 72 then
                                            if dispatch < 37 then
                                                if dispatch < 15 then
                                                    if dispatch < 7 then
                                                        if dispatch < 3 then
                                                            if dispatch < 1 then
                                                                current = u89.current
                                                                dispatch = if current.homeBlurredOrJoinCardOpen
                                                                    ~= true then
                                                                    2
                                                                else
                                                                    1
                                                            elseif dispatch < 2 then
                                                                v2 = true
                                                                dispatch = 15
                                                            else
                                                                dispatch = if current.joinPopoverUserId
                                                                    == nil then
                                                                    4
                                                                else
                                                                    3
                                                            end
                                                        elseif dispatch < 5 then
                                                            if dispatch < 4 then
                                                                joinPopoverUserId = current.joinPopoverUserId
                                                                dispatch = 12
                                                            else
                                                                joinSheetUserIdRef = current.joinSheetUserIdRef
                                                                dispatch = if joinSheetUserIdRef ~= nil then
                                                                    6
                                                                else
                                                                    5
                                                            end
                                                        else
                                                            current_2 = if dispatch < 6 then
                                                                nil
                                                            else
                                                                joinSheetUserIdRef.current
                                                            dispatch = 7
                                                        end
                                                    elseif dispatch < 11 then
                                                        if dispatch < 9 then
                                                            if dispatch < 8 then
                                                                dispatch = if current_2 == nil then 9 else 8
                                                            else
                                                                joinPopoverUserId = current_2
                                                                dispatch = 12
                                                            end
                                                        elseif dispatch < 10 then
                                                            joinPopoverUserIdRef = current.joinPopoverUserIdRef
                                                            dispatch = if joinPopoverUserIdRef ~= nil then
                                                                11
                                                            else
                                                                10
                                                        else
                                                            joinPopoverUserId = nil
                                                            dispatch = 12
                                                        end
                                                    elseif dispatch < 13 then
                                                        if dispatch < 12 then
                                                            joinPopoverUserId = joinPopoverUserIdRef.current
                                                            dispatch = 12
                                                        else
                                                            dispatch = if joinPopoverUserId ~= nil then 14 else 13
                                                        end
                                                    else
                                                        v2 = not (dispatch < 14)
                                                        dispatch = 15
                                                    end
                                                elseif dispatch < 26 then
                                                    if dispatch < 19 then
                                                        if dispatch < 17 then
                                                            if dispatch < 16 then
                                                                current_3 = u127.current
                                                                dispatch = if not current_3 then 17 else 16
                                                            else
                                                                current_3 = not v2
                                                                dispatch = 17
                                                            end
                                                        elseif dispatch < 18 then
                                                            u127.current = v2
                                                            restoredTileId = current.restoredTileId
                                                            dispatch = if not u119.current then 39 else 18
                                                        else
                                                            dispatch = if restoredTileId == nil then 39 else 19
                                                        end
                                                    elseif dispatch < 21 then
                                                        if dispatch < 20 then
                                                            tiles = current.tiles
                                                            dispatch = if tiles then 21 else 20
                                                        else
                                                            tiles = {}
                                                            dispatch = 21
                                                        end
                                                    elseif dispatch < 25 then
                                                        local dispatchExit = nil

                                                        for i14, i112 in ipairs(tiles) do
                                                            local dispatch2 = 22

                                                            while true do
                                                                if not (dispatch2 < 23) then
                                                                    v4 = i112
                                                                    dispatchExit = 26
                                                                    break
                                                                end

                                                                if i112.id ~= restoredTileId then
                                                                    break
                                                                else
                                                                    dispatch2 = 23
                                                                end
                                                            end

                                                            if dispatchExit then
                                                                break
                                                            end
                                                        end

                                                        dispatch = if dispatchExit == 26 then 26 else 25
                                                    else
                                                        v4 = nil
                                                        dispatch = 26
                                                    end
                                                elseif dispatch < 33 then
                                                    if dispatch < 31 then
                                                        if dispatch < 27 then
                                                            dispatch = if v4 == nil then 32 else 27
                                                        else
                                                            local dispatchExit2 = nil

                                                            for i15, i122 in ipairs(tiles) do
                                                                local dispatch3 = 28

                                                                while true do
                                                                    if not (dispatch3 < 29) then
                                                                        v5 = i15
                                                                        dispatchExit2 = 33
                                                                        break
                                                                    end

                                                                    if i122.id ~= restoredTileId then
                                                                        break
                                                                    else
                                                                        dispatch3 = 29
                                                                    end
                                                                end

                                                                if dispatchExit2 then
                                                                    break
                                                                end
                                                            end

                                                            dispatch = if dispatchExit2 == 33 then 33 else 31
                                                        end
                                                    else
                                                        if dispatch < 32 then end

                                                        v5 = nil
                                                        dispatch = 33
                                                    end
                                                elseif dispatch < 35 then
                                                    dispatch = if dispatch < 34 then
                                                        if v5 == nil then 38 else 34
                                                    else
                                                        if not marqueeEligibility.isHoverEligible(v4) then
                                                            38
                                                        else
                                                            35
                                                elseif dispatch < 36 then
                                                    u70.current = restoredTileId
                                                    dispatch = if current.homeBlurredOrJoinCardOpen
                                                        ~= true then
                                                        37
                                                    else
                                                        36
                                                else
                                                    u45(true)

                                                    dispatch = 37
                                                end
                                            elseif dispatch < 53 then
                                                if dispatch < 45 then
                                                    if dispatch < 41 then
                                                        if not (dispatch < 39) then
                                                            dispatch = if dispatch < 40 then
                                                                if current.manualMarqueeEnabled ~= true then
                                                                    78
                                                                else
                                                                    40
                                                            else
                                                                if not current_3 then 54 else 41
                                                        elseif dispatch < 38 then
                                                            publishIndex(v5)
                                                            return
                                                        else
                                                            u119.current = false
                                                            dispatch = 39
                                                        end
                                                    elseif dispatch < 43 then
                                                        if dispatch < 42 then
                                                            u123.current = nil
                                                            dispatch = if current.isDesktop ~= true then
                                                                54
                                                            else
                                                                42
                                                        else
                                                            dispatch = if a6 == nil then 44 else 43
                                                        end
                                                    else
                                                        v3 = if dispatch < 44 then
                                                            a6()
                                                        else
                                                            (UserInputService:GetMouseLocation())
                                                                - GuiService:GetGuiInset()
                                                        dispatch = 45
                                                    end
                                                elseif dispatch < 49 then
                                                    if not (dispatch < 47) then
                                                        if dispatch < 48 then
                                                            return
                                                        end

                                                        u76.current = nil
                                                        u36({})

                                                        return
                                                    end

                                                    if dispatch < 46 then
                                                        v4 = tileIdUnderPointer(v3, u10)
                                                        dispatch = if v4 ~= nil then 49 else 46
                                                    else
                                                        u70.current = nil
                                                        dispatch = if u76.current ~= nil then 48 else 47
                                                    end
                                                elseif dispatch < 51 then
                                                    if dispatch < 50 then
                                                        u173(v4)

                                                        dispatch = if u70.current == v4 then 53 else 50
                                                    else
                                                        u70.current = nil
                                                        dispatch = if u76.current ~= nil then 52 else 51
                                                    end
                                                elseif dispatch < 52 then
                                                    return
                                                else
                                                    u76.current = nil
                                                    u36({})

                                                    dispatch = 53
                                                end
                                            elseif dispatch < 64 then
                                                if dispatch < 57 then
                                                    if dispatch < 55 then
                                                        if dispatch < 54 then
                                                            return
                                                        else
                                                            tiles_2 = current.tiles
                                                            dispatch = if tiles_2 then 56 else 55
                                                        end
                                                    elseif dispatch < 56 then
                                                        tiles_2 = {}
                                                        dispatch = 56
                                                    else
                                                        current_4 = u70.current
                                                        dispatch = if current_4 == nil then 62 else 57
                                                    end
                                                elseif dispatch < 62 then
                                                    if dispatch < 61 then
                                                        local dispatchExit3 = nil

                                                        for i16, i132 in ipairs(tiles_2) do
                                                            local dispatch4 = 58

                                                            while true do
                                                                if not (dispatch4 < 59) then
                                                                    v5 = i132
                                                                    dispatchExit3 = 63
                                                                    break
                                                                end

                                                                if i132.id ~= current_4 then
                                                                    break
                                                                else
                                                                    dispatch4 = 59
                                                                end
                                                            end

                                                            if dispatchExit3 then
                                                                break
                                                            end
                                                        end

                                                        dispatch = if dispatchExit3 == 63 then 63 else 61
                                                    else
                                                        v5 = nil
                                                        dispatch = 63
                                                    end
                                                elseif dispatch < 63 then
                                                    v5 = nil
                                                    dispatch = 63
                                                else
                                                    dispatch = if v5 == nil then 65 else 64
                                                end
                                            elseif dispatch < 68 then
                                                if not (dispatch < 66) then
                                                    if dispatch < 67 then
                                                        return
                                                    end

                                                    u76.current = nil
                                                    u36({})

                                                    return
                                                end

                                                if dispatch < 65 then
                                                    dispatch = if current.reducedMotion ~= true then
                                                        68
                                                    else
                                                        65
                                                else
                                                    u70.current = nil
                                                    dispatch = if u76.current ~= nil then 67 else 66
                                                end
                                            else
                                                if not (dispatch < 70) then
                                                    if dispatch < 71 then
                                                        return
                                                    end

                                                    u76.current = nil
                                                    u36({})

                                                    return
                                                end

                                                if dispatch < 69 then
                                                    dispatch = if marqueeEligibility.isHoverEligible(v5) then
                                                        72
                                                    else
                                                        69
                                                else
                                                    u70.current = nil
                                                    dispatch = if u76.current ~= nil then 71 else 70
                                                end
                                            end
                                        elseif dispatch < 107 then
                                            if dispatch < 91 then
                                                if dispatch < 83 then
                                                    if dispatch < 79 then
                                                        if dispatch < 77 then
                                                            if dispatch < 76 then
                                                                v6 = publishIndex
                                                                local dispatchExit4 = nil

                                                                for i17, i142 in ipairs(tiles_2) do
                                                                    local dispatch5 = 73

                                                                    while true do
                                                                        if not (dispatch5 < 74) then
                                                                            v1 = i17
                                                                            v6(v1)

                                                                            return
                                                                        end

                                                                        if i142.id ~= current_4 then
                                                                            break
                                                                        else
                                                                            dispatch5 = 74
                                                                        end
                                                                    end

                                                                    if dispatchExit4 then
                                                                        break
                                                                    end
                                                                end

                                                                dispatch = 76
                                                            else
                                                                v1 = nil
                                                                dispatch = 77
                                                            end
                                                        elseif dispatch < 78 then
                                                            v6(v1)
                                                            return
                                                        else
                                                            dispatch = if current.idleSequenceEnabled
                                                                == true then
                                                                124
                                                            else
                                                                79
                                                        end
                                                    elseif dispatch < 81 then
                                                        if dispatch < 80 then
                                                            current_5 = u70.current
                                                            dispatch = if current_5 == nil then 121 else 80
                                                        else
                                                            dispatch = if current.homeBlurredOrJoinCardOpen
                                                                ~= true then
                                                                82
                                                            else
                                                                81
                                                        end
                                                    elseif dispatch < 82 then
                                                        v5 = true
                                                        dispatch = 95
                                                    else
                                                        dispatch = if current.joinPopoverUserId == nil then
                                                            84
                                                        else
                                                            83
                                                    end
                                                elseif dispatch < 87 then
                                                    if dispatch < 85 then
                                                        if dispatch < 84 then
                                                            joinPopoverUserId_2 = current.joinPopoverUserId
                                                            dispatch = 92
                                                        else
                                                            joinSheetUserIdRef_2 = current.joinSheetUserIdRef
                                                            dispatch = if joinSheetUserIdRef_2 ~= nil then
                                                                86
                                                            else
                                                                85
                                                        end
                                                    else
                                                        current_6 = if dispatch < 86 then
                                                            nil
                                                        else
                                                            joinSheetUserIdRef_2.current
                                                        dispatch = 87
                                                    end
                                                elseif dispatch < 89 then
                                                    if dispatch < 88 then
                                                        dispatch = if current_6 == nil then 89 else 88
                                                    else
                                                        joinPopoverUserId_2 = current_6
                                                        dispatch = 92
                                                    end
                                                elseif dispatch < 90 then
                                                    joinPopoverUserIdRef_2 = current.joinPopoverUserIdRef
                                                    dispatch = if joinPopoverUserIdRef_2 ~= nil then 91 else 90
                                                else
                                                    joinPopoverUserId_2 = nil
                                                    dispatch = 92
                                                end
                                            elseif dispatch < 99 then
                                                if dispatch < 95 then
                                                    if dispatch < 93 then
                                                        if dispatch < 92 then
                                                            joinPopoverUserId_2 = joinPopoverUserIdRef_2.current
                                                            dispatch = 92
                                                        else
                                                            dispatch = if joinPopoverUserId_2 ~= nil then
                                                                94
                                                            else
                                                                93
                                                        end
                                                    else
                                                        v5 = not (dispatch < 94)
                                                        dispatch = 95
                                                    end
                                                elseif dispatch < 97 then
                                                    if dispatch < 96 then
                                                        dispatch = if v5 then 97 else 96
                                                    else
                                                        v4 = false
                                                        dispatch = 111
                                                    end
                                                elseif dispatch < 98 then
                                                    dispatch = if current.joinPopoverUserId == nil then
                                                        99
                                                    else
                                                        98
                                                else
                                                    joinPopoverUserId_3 = current.joinPopoverUserId
                                                    dispatch = 107
                                                end
                                            elseif dispatch < 103 then
                                                if dispatch < 101 then
                                                    if dispatch < 100 then
                                                        joinSheetUserIdRef_3 = current.joinSheetUserIdRef
                                                        dispatch = if joinSheetUserIdRef_3 ~= nil then 101 else 100
                                                    else
                                                        current_7 = nil
                                                        dispatch = 102
                                                    end
                                                elseif dispatch < 102 then
                                                    current_7 = joinSheetUserIdRef_3.current
                                                    dispatch = 102
                                                else
                                                    dispatch = if current_7 == nil then 104 else 103
                                                end
                                            elseif dispatch < 105 then
                                                if dispatch < 104 then
                                                    joinPopoverUserId_3 = current_7
                                                    dispatch = 107
                                                else
                                                    joinPopoverUserIdRef_3 = current.joinPopoverUserIdRef
                                                    dispatch = if joinPopoverUserIdRef_3 ~= nil then 106 else 105
                                                end
                                            else
                                                joinPopoverUserId_3 = if dispatch < 106 then
                                                    nil
                                                else
                                                    joinPopoverUserIdRef_3.current
                                                dispatch = 107
                                            end
                                        elseif dispatch < 126 then
                                            if dispatch < 118 then
                                                if dispatch < 111 then
                                                    if dispatch < 109 then
                                                        if dispatch < 108 then
                                                            v4 = true
                                                            dispatch = if joinPopoverUserId_3 == nil then
                                                                111
                                                            else
                                                                108
                                                        else
                                                            dispatch = if joinPopoverUserId_3 == current_5 then
                                                                110
                                                            else
                                                                109
                                                        end
                                                    else
                                                        v4 = not (dispatch < 110)
                                                        dispatch = 111
                                                    end
                                                elseif dispatch < 113 then
                                                    if dispatch < 112 then
                                                        dispatch = if not v4 then 121 else 112
                                                    else
                                                        tiles_3 = current.tiles
                                                        dispatch = if tiles_3 then 114 else 113
                                                    end
                                                elseif dispatch < 114 then
                                                    tiles_3 = {}
                                                    dispatch = 114
                                                else
                                                    local dispatchExit5 = nil

                                                    for i18, i152 in ipairs(tiles_3) do
                                                        local dispatch6 = 115

                                                        while true do
                                                            if not (dispatch6 < 116) then
                                                                v5 = i18
                                                                dispatchExit5 = 119
                                                                break
                                                            end

                                                            if i152.id ~= current_5 then
                                                                break
                                                            else
                                                                dispatch6 = 116
                                                            end
                                                        end

                                                        if dispatchExit5 then
                                                            break
                                                        end
                                                    end

                                                    dispatch = if dispatchExit5 == 119 then 119 else 118
                                                end
                                            elseif dispatch < 122 then
                                                if dispatch < 120 then
                                                    if dispatch < 119 then
                                                        v5 = nil
                                                        dispatch = 119
                                                    else
                                                        dispatch = if v5 == nil then 121 else 120
                                                    end
                                                elseif dispatch < 121 then
                                                    publishIndex(v5)
                                                    return
                                                else
                                                    u123.current = nil
                                                    u45(false)

                                                    u70.current = nil
                                                    dispatch = if u76.current ~= nil then 123 else 122
                                                end
                                            elseif dispatch < 124 then
                                                if dispatch < 123 then
                                                    return
                                                end

                                                u76.current = nil
                                                u36({})

                                                return
                                            elseif dispatch < 125 then
                                                tiles_4 = current.tiles
                                                dispatch = if tiles_4 then 126 else 125
                                            else
                                                tiles_4 = {}
                                                dispatch = 126
                                            end
                                        elseif dispatch < 134 then
                                            if dispatch < 130 then
                                                if dispatch < 128 then
                                                    if dispatch < 127 then
                                                        v4 = {interacting = false}
                                                        direction = current.direction
                                                        dispatch = if direction then 128 else 127
                                                    else
                                                        direction = Enum.TextDirection.LeftToRight
                                                        dispatch = 128
                                                    end
                                                elseif dispatch < 129 then
                                                    v4.direction = direction
                                                    dispatch = if current.reducedMotion == true then
                                                        130
                                                    else
                                                        129
                                                else
                                                    v5 = false
                                                    dispatch = 131
                                                end
                                            elseif dispatch < 132 then
                                                if dispatch < 131 then
                                                    v5 = true
                                                    dispatch = 131
                                                else
                                                    v4.reducedMotion = v5
                                                    loopsRemainingStore = u89.current.loopsRemainingStore
                                                    dispatch = if loopsRemainingStore == nil then 133 else 132
                                                end
                                            else
                                                current_8 = if dispatch < 133 then
                                                    loopsRemainingStore.getLoopsRemaining(false)
                                                else
                                                    u55.current
                                                dispatch = 134
                                            end
                                        elseif dispatch < 138 then
                                            if dispatch < 136 then
                                                if dispatch < 135 then
                                                    v4.loopsRemaining = current_8
                                                    v4.canvasX = a1
                                                    v4.containerWidth = current.containerWidth
                                                    v4.tileWidth = current.tileWidth
                                                    v4.gap = current.columnGap
                                                    dispatch = if not a2 then 136 else 135
                                                else
                                                    v5 = marqueeEligibility.resolveActiveTileId(tiles_4, v4, u70.current)
                                                    dispatch = 137
                                                end
                                            elseif dispatch < 137 then
                                                v5 = marqueeEligibility.leadingEligible(tiles_4, v4)
                                                dispatch = 137
                                            else
                                                u70.current = v5
                                                dispatch = if v5 == nil then 143 else 138
                                            end
                                        elseif not (dispatch < 143) then
                                            if not (dispatch < 144) then
                                                publishIndex(v6)
                                                return
                                            end

                                            v6 = nil
                                            dispatch = 144
                                        elseif dispatch < 142 then
                                            local dispatchExit6 = nil

                                            for i19, i162 in ipairs(tiles_4) do
                                                local dispatch7 = 139

                                                while true do
                                                    if not (dispatch7 < 140) then
                                                        v6 = i19
                                                        publishIndex(v6)

                                                        return
                                                    end

                                                    if i162.id ~= v5 then
                                                        break
                                                    else
                                                        dispatch7 = 140
                                                    end
                                                end

                                                if dispatchExit6 then
                                                    break
                                                end
                                            end

                                            dispatch = 142
                                        else
                                            v6 = nil
                                            dispatch = 144
                                        end
                                    end
                                end

                                local function startHeartbeat()
                                    -- Line: 583
                                    -- upvalues: u240 (ref), Heartbeat (val), u51 (upval), u101 (upval), apply (ref)
                                    if u240 then
                                        return
                                    end

                                    u240 = Heartbeat:Connect(function(a1)
                                        -- Line: 587
                                        -- upvalues: u51 (upval), u101 (upval), apply (upval)
                                        -- types: a1: number
                                        local canvasX = u51.current.canvasX

                                        if canvasX == nil then
                                            return
                                        end

                                        u101.current = math.max(0, u101.current - (math.max(a1, 0)))
                                        apply(canvasX, a1)
                                    end)
                                end

                                function apply(a1, a2, a3, a4)
                                    -- Line: 598
                                    -- upvalues: u51 (upval), scrollPause (upval), u220 (val), verticalPage (val)
                                    -- upvalues: u45 (upval), startHeartbeat (ref), rowIsVerticallyEligible (val)
                                    -- upvalues: u70 (upval), u89 (upval), u101 (upval), u110 (upval)
                                    -- upvalues: publishIndex (upval), u240 (ref), u76 (upval), u36 (upval)
                                    -- upvalues: u119 (upval), publish (val)
                                    -- types: a1: number, a2: number, a3: boolean?, a4: boolean?
                                    local v1, v2
                                    local current = u51.current
                                    local advance = scrollPause.advance
                                    local current_2 = u220.current
                                    local v3 = verticalPage()
                                    local v4 = advance(current, a1, a2, current_2, if v3 ~= nil then v3.CanvasPosition.Y else nil)
                                    u51.current = v4

                                    if v4.interacting then
                                        u45(true)
                                        startHeartbeat()

                                        return
                                    end

                                    if rowIsVerticallyEligible() then
                                        local current_7 = u110.current
                                        u110.current = false
                                        u101.current = 0

                                        if u240 then
                                            u240:Disconnect()

                                            u240 = nil
                                        end

                                        if current.interacting
                                            or a3
                                            or u76.current == nil
                                            or current_7 then
                                            if current.interacting then
                                                u119.current = false
                                            end

                                            u45(false)
                                            publish(a1, if a4 == true then not current.interacting else current_7 and not current.interacting)
                                        end

                                        return
                                    end

                                    local current_3 = u70.current

                                    if current_3 == nil then
                                        u110.current = false
                                        u45(false)

                                        u70.current = nil

                                        if u76.current ~= nil then
                                            u76.current = nil
                                            u36({})
                                        end

                                        if 0 < u101.current then
                                            startHeartbeat()
                                            return
                                        end

                                        if u240 then
                                            u240:Disconnect()

                                            u240 = nil
                                        end

                                        return
                                    end

                                    local current_4 = u89.current

                                    if current_4.homeBlurredOrJoinCardOpen ~= true then
                                        local joinPopoverUserId

                                        if current_4.joinPopoverUserId == nil then
                                            local joinSheetUserIdRef = current_4.joinSheetUserIdRef
                                            local current_5 = if joinSheetUserIdRef ~= nil then
                                                joinSheetUserIdRef.current
                                            else
                                                nil

                                            if current_5 == nil then
                                                local joinPopoverUserIdRef = current_4.joinPopoverUserIdRef
                                                joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                                    joinPopoverUserIdRef.current
                                                else
                                                    nil
                                            else
                                                joinPopoverUserId = current_5
                                            end
                                        else
                                            joinPopoverUserId = current_4.joinPopoverUserId
                                        end

                                        v2 = joinPopoverUserId ~= nil
                                    else
                                        v2 = true
                                    end

                                    if v2 then
                                        local joinPopoverUserId_2

                                        if current_4.joinPopoverUserId == nil then
                                            local joinSheetUserIdRef_2 = current_4.joinSheetUserIdRef
                                            local current_6 = if joinSheetUserIdRef_2 ~= nil then
                                                joinSheetUserIdRef_2.current
                                            else
                                                nil

                                            if current_6 == nil then
                                                local joinPopoverUserIdRef_2 = current_4.joinPopoverUserIdRef
                                                joinPopoverUserId_2 = if joinPopoverUserIdRef_2 ~= nil then
                                                    joinPopoverUserIdRef_2.current
                                                else
                                                    nil
                                            else
                                                joinPopoverUserId_2 = current_6
                                            end
                                        else
                                            joinPopoverUserId_2 = current_4.joinPopoverUserId
                                        end

                                        v1 = true

                                        if joinPopoverUserId_2 ~= nil then
                                            v1 = joinPopoverUserId_2 == current_3
                                        end
                                    else
                                        v1 = false
                                    end

                                    if not v1 and not (0 < u101.current) then
                                        u110.current = false
                                        u45(false)

                                        u70.current = nil

                                        if u76.current ~= nil then
                                            u76.current = nil
                                            u36({})
                                        end

                                        if 0 < u101.current then
                                            startHeartbeat()
                                            return
                                        end

                                        if u240 then
                                            u240:Disconnect()

                                            u240 = nil
                                        end

                                        return
                                    end

                                    u110.current = true
                                    u45(true)

                                    local tiles = u89.current.tiles or {}
                                    local v5 = publishIndex

                                    for i, v in ipairs(tiles) do
                                        if v.id == current_3 then
                                            v5(i)

                                            if 0 < u101.current then
                                                startHeartbeat()
                                                return
                                            end

                                            if u240 then
                                                u240:Disconnect()

                                                u240 = nil
                                            end

                                            return
                                        end
                                    end

                                    v5(nil)

                                    if 0 < u101.current then
                                        startHeartbeat()
                                        return
                                    end

                                    if u240 then
                                        u240:Disconnect()

                                        u240 = nil
                                    end
                                end

                                local function onInputBegan(a1)
                                    -- Line: 653
                                    -- upvalues: scrollPause (upval), verticalPage (val), current (val), current_2 (val)
                                    -- upvalues: u220 (val), apply (ref)
                                    -- types: a1: table
                                    if not scrollPause.isPointerHold(a1.UserInputType) then
                                        return
                                    end

                                    local v1 = verticalPage()
                                    local AbsolutePosition = if v1 == nil then
                                        current.AbsolutePosition
                                    else
                                        v1.AbsolutePosition
                                    local AbsoluteSize = if v1 == nil then
                                        current.AbsoluteSize
                                    else
                                        v1.AbsoluteSize

                                    if not scrollPause.pointerIsInside(AbsolutePosition, AbsoluteSize, Vector2.new(a1.Position.X, a1.Position.Y)) then
                                        return
                                    end

                                    current_2[a1] = true
                                    u220.current = true

                                    apply(current.CanvasPosition.X, 0)
                                end

                                local function releaseHold(a1)
                                    -- Line: 676
                                    -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                                    -- types: a1: table?
                                    if a1 == nil then
                                        table.clear(current_2)

                                        u220.current = next(current_2) ~= nil
                                        apply(current.CanvasPosition.X, 0)

                                        return
                                    end

                                    if current_2[a1] == nil then
                                        return
                                    end

                                    current_2[a1] = nil
                                    u220.current = next(current_2) ~= nil

                                    apply(current.CanvasPosition.X, 0)
                                end

                                local function onCanvasPositionChanged()
                                    -- Line: 689
                                    -- upvalues: apply (ref), current (val)
                                    apply(current.CanvasPosition.X, 0)
                                end

                                function u93.current()
                                    -- Line: 694
                                    -- upvalues: u101 (upval), apply (ref), current (val)
                                    u101.current = 1
                                    apply(current.CanvasPosition.X, 0, true)
                                end

                                local current_3 = u89.current

                                if current_3.idleSequenceEnabled == true then
                                    local reconcilePresence = marqueeEligibility.reconcilePresence
                                    local loopsRemainingStore = u89.current.loopsRemainingStore

                                    reconcilePresence(
                                        if loopsRemainingStore == nil then u55.current else loopsRemainingStore.getLoopsRemaining(false),
                                        current_3.tiles or {}
                                    )
                                end

                                apply(current.CanvasPosition.X, 0, true, true)

                                if u51.current.interacting then
                                    startHeartbeat()
                                end

                                local u113 = nil
                                local u111 = nil
                                local u170 = {}

                                local function bindVerticalScroller()
                                    -- Line: 714
                                    -- upvalues: verticalPage (val), u113 (ref), u111 (ref)
                                    -- upvalues: onCanvasPositionChanged (val)
                                    local v1 = verticalPage()

                                    if v1 == u113 then
                                        return
                                    end

                                    if u111 then
                                        u111:Disconnect()

                                        u111 = nil
                                    end

                                    u113 = v1

                                    if v1 ~= nil then
                                        u111 = (v1:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                                    end
                                end

                                local v2 = verticalPage()

                                if v2 ~= u113 then
                                    if u111 then
                                        u111:Disconnect()

                                        u111 = nil
                                    end

                                    u113 = v2

                                    if v2 ~= nil then
                                        u111 = (v2:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                                    end
                                end

                                local Parent = current.Parent

                                while Parent ~= nil do
                                    if Parent:IsA("ScrollingFrame") then
                                        table.insert(
                                            u170,
                                            ((Parent:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                                                -- Line: 736
                                                -- upvalues: u113 (ref), verticalPage (val), u111 (ref)
                                                -- upvalues: onCanvasPositionChanged (val), apply (ref), current (val)
                                                local v1 = u113
                                                local v2 = verticalPage()

                                                if v2 ~= u113 then
                                                    if u111 then
                                                        u111:Disconnect()

                                                        u111 = nil
                                                    end

                                                    u113 = v2

                                                    if v2 ~= nil then
                                                        u111 = (v2:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                                                    end
                                                end

                                                if u113 ~= v1 then
                                                    apply(current.CanvasPosition.X, 0)
                                                end
                                            end))
                                        )
                                    end

                                    Parent = Parent.Parent
                                end

                                local u178 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                                local u202 = v1.InputBegan:Connect(onInputBegan)
                                local u223 = v1.InputEnded:Connect(function(a1)
                                    -- Line: 750
                                    -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                                    -- types: a1: table
                                    if a1 == nil then
                                        table.clear(current_2)

                                        u220.current = next(current_2) ~= nil
                                        apply(current.CanvasPosition.X, 0)

                                        return
                                    end

                                    if current_2[a1] == nil then
                                        return
                                    end

                                    current_2[a1] = nil
                                    u220.current = next(current_2) ~= nil

                                    apply(current.CanvasPosition.X, 0)
                                end)
                                local u230 = if not v1.WindowFocusReleased then
                                    nil
                                else
                                    v1.WindowFocusReleased:Connect(function()
                                        -- Line: 754
                                        -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                                        table.clear(current_2)

                                        u220.current = next(current_2) ~= nil
                                        apply(current.CanvasPosition.X, 0)
                                    end)

                                return function()
                                    -- Line: 758
                                    -- upvalues: u93 (upval), u240 (ref), u178 (val), u111 (ref), u170 (val), u202 (val)
                                    -- upvalues: u223 (val), u230 (val)
                                    function u93.current() -- Line: 759
                                    end

                                    if u240 then
                                        u240:Disconnect()

                                        u240 = nil
                                    end

                                    u178:Disconnect()

                                    if u111 then
                                        u111:Disconnect()
                                    end

                                    for i, j in u170 do
                                        j:Disconnect()
                                    end

                                    u202:Disconnect()
                                    u223:Disconnect()

                                    if u230 then
                                        u230:Disconnect()
                                    end
                                end
                            end,
                            v4
                        )

                        useEffect_2 = React.useEffect
                        v4 = {a2.loopsRemainingStore, a2.marqueeEnabled}

                        useEffect_2(
                            function() -- Line: 796; upvalues: a2 (val), Signals (upval), u93 (val)
                                if a2.marqueeEnabled == false then
                                    return
                                end

                                local loopsRemainingStore = a2.loopsRemainingStore
                                local getHomeFocusVersion = if loopsRemainingStore == nil then
                                    nil
                                else
                                    loopsRemainingStore.getHomeFocusVersion

                                if getHomeFocusVersion == nil then
                                    return
                                end

                                local u7 = nil

                                return (Signals.createEffect(function(a1)
                                    -- Line: 807
                                    -- upvalues: getHomeFocusVersion (val), u7 (ref), u93 (upval)
                                    local v1 = getHomeFocusVersion(a1)

                                    if u7 == v1 then
                                        return
                                    end

                                    local v2 = u7 == nil
                                    u7 = v1

                                    if v2 then
                                        return
                                    end

                                    u93.current()
                                end))
                            end,
                            v4
                        )

                        return {
                            activeByIndex = v6,
                            isPaused = v7,
                            loopsRemainingRef = u55,
                            onMarqueeFinished = v2,
                            onManualMarqueeStart = u173,
                            onManualMarqueeEnd = v3,
                            marqueeRunId = v1,
                        }
                    end
                end
            end
        end

        v5 = nil
        v6, u36 = React.useState(
            if v5 == nil then {} else {[v5] = true}
        )
        v7, u45 = React.useState(v5 ~= nil)
        u51 = React.useRef(scrollPause.initialState())
        u55 = React.useRef({})

        if a2.loopsRemainingStore ~= nil then
            u55.current = a2.loopsRemainingStore.getLoopsRemaining(false)
        end

        u70 = React.useRef(a2.restoredTileId)
        u76 = React.useRef(v5)
        v1, u81 = React.useState(0)
        u85 = React.useRef(0)
        u89 = React.useRef(a2)
        u89.current = a2
        u93 = React.useRef(function() -- Line: 189
        end)
        u101 = React.useRef(if a2.restoredTileId == nil then 0 else 1)
        u110 = React.useRef(a2.restoredTileId ~= nil)
        u119 = React.useRef(a2.restoredTileId ~= nil)
        u123 = React.useRef(nil)
        u127 = React.useRef(false)

        function refUserId(a1) -- Line: 201; types: a1: table?
            if a1 == nil then
                return nil
            end

            return a1.current
        end

        function joinCardUserId(a1) -- Line: 209; types: a1: table
            if a1.joinPopoverUserId ~= nil then
                return a1.joinPopoverUserId
            end

            local joinSheetUserIdRef = a1.joinSheetUserIdRef
            local current = if joinSheetUserIdRef ~= nil then joinSheetUserIdRef.current else nil

            if current ~= nil then
                return current
            end

            local joinPopoverUserIdRef = a1.joinPopoverUserIdRef

            if joinPopoverUserIdRef == nil then
                return nil
            end

            return joinPopoverUserIdRef.current
        end

        function joinCardIsOpen(a1) -- Line: 220; types: a1: table
            local joinPopoverUserId

            if a1.homeBlurredOrJoinCardOpen == true then
                return true
            end

            if a1.joinPopoverUserId == nil then
                local joinSheetUserIdRef = a1.joinSheetUserIdRef
                local current = if joinSheetUserIdRef ~= nil then joinSheetUserIdRef.current else nil

                if current == nil then
                    local joinPopoverUserIdRef = a1.joinPopoverUserIdRef
                    joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                        joinPopoverUserIdRef.current
                    else
                        nil
                else
                    joinPopoverUserId = current
                end
            else
                joinPopoverUserId = a1.joinPopoverUserId
            end

            return joinPopoverUserId ~= nil
        end

        function cardHoldsTile(a1, a2) -- Line: 229; types: a1: table, a2: string
            local joinPopoverUserId_2, v1

            if a1.homeBlurredOrJoinCardOpen ~= true then
                local joinPopoverUserId

                if a1.joinPopoverUserId == nil then
                    local joinSheetUserIdRef = a1.joinSheetUserIdRef
                    local current = if joinSheetUserIdRef ~= nil then joinSheetUserIdRef.current else nil

                    if current == nil then
                        local joinPopoverUserIdRef = a1.joinPopoverUserIdRef
                        joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                            joinPopoverUserIdRef.current
                        else
                            nil
                    else
                        joinPopoverUserId = current
                    end
                else
                    joinPopoverUserId = a1.joinPopoverUserId
                end

                v1 = joinPopoverUserId ~= nil
            else
                v1 = true
            end

            if not v1 then
                return false
            end

            if a1.joinPopoverUserId == nil then
                local joinSheetUserIdRef_2 = a1.joinSheetUserIdRef
                local current_2 = if joinSheetUserIdRef_2 ~= nil then joinSheetUserIdRef_2.current else nil

                if current_2 == nil then
                    local joinPopoverUserIdRef_2 = a1.joinPopoverUserIdRef
                    joinPopoverUserId_2 = if joinPopoverUserIdRef_2 ~= nil then
                        joinPopoverUserIdRef_2.current
                    else
                        nil
                else
                    joinPopoverUserId_2 = current_2
                end
            else
                joinPopoverUserId_2 = a1.joinPopoverUserId
            end

            local v2 = true

            if joinPopoverUserId_2 ~= nil then
                v2 = joinPopoverUserId_2 == a2
            end

            return v2
        end

        function loopsRemainingMap() -- Line: 237; upvalues: u89 (val), u55 (val)
            local loopsRemainingStore = u89.current.loopsRemainingStore

            if loopsRemainingStore ~= nil then
                return loopsRemainingStore.getLoopsRemaining(false)
            end

            return u55.current
        end

        function publishIndex(a1) -- Line: 245; upvalues: u76 (val), u36 (val); types: a1: number?
            if u76.current == a1 then
                return
            end

            u76.current = a1

            if a1 == nil then
                u36({})
                return
            end

            u36({[a1] = true})
        end

        function clearActiveTile() -- Line: 257; upvalues: u70 (val), u76 (val), u36 (val)
            u70.current = nil

            if u76.current == nil then
                return
            end

            u76.current = nil
            u36({})
        end

        v2 = React.useCallback(
            function(a1)
                -- Line: 262
                -- upvalues: u119 (val), u89 (val), lastLocationFor (upval), marqueeEligibility (upval), u55 (val)
                -- upvalues: u51 (val), u70 (val), publishIndex (val), u85 (val), u81 (val)
                -- types: a1: string
                local loopsRemainingStore_3, v1
                u119.current = false
                local current = u89.current

                if current.idleSequenceEnabled ~= true then
                    return
                end

                local tiles = current.tiles or {}
                local v2 = lastLocationFor(tiles, a1)

                if v2 == nil then
                    return
                end

                local recordFinishedLoop = marqueeEligibility.recordFinishedLoop
                local loopsRemainingStore = u89.current.loopsRemainingStore

                recordFinishedLoop(if loopsRemainingStore == nil then u55.current else loopsRemainingStore.getLoopsRemaining(false), a1, v2)

                local v3 = {interacting = false}
                local direction = current.direction or Enum.TextDirection.LeftToRight
                v3.direction = direction
                v3.reducedMotion = current.reducedMotion == true
                local loopsRemainingStore_2 = u89.current.loopsRemainingStore
                v3.loopsRemaining = if loopsRemainingStore_2 == nil then
                    u55.current
                else
                    loopsRemainingStore_2.getLoopsRemaining(false)
                v3.canvasX = u51.current.canvasX or 0
                v3.containerWidth = current.containerWidth
                v3.tileWidth = current.tileWidth
                v3.gap = current.columnGap
                local v4 = marqueeEligibility.resolveActiveTileId(tiles, v3, a1)

                if v4 ~= a1 then
                    v4 = marqueeEligibility.nextEligibleAfter(tiles, a1, v3)
                end

                u70.current = v4
                local v5 = publishIndex

                if v4 ~= nil then
                    for i, v in ipairs(tiles) do
                        if v.id == v4 then
                            v5(i)

                            if v4 == nil then
                                return
                            end

                            v5 = lastLocationFor(tiles, v4)

                            if v5 == nil then
                                return
                            end

                            loopsRemainingStore_3 = u89.current.loopsRemainingStore
                            v1 = (if loopsRemainingStore_3 == nil then u55.current else loopsRemainingStore_3.getLoopsRemaining(false))[marqueeEligibility.loopKey(v4, v5)]

                            if v1 ~= nil and v1 < marqueeEligibility.DEFAULT_LOOPS then
                                u85.current = u85.current + 1
                                u81(u85.current)
                            end

                            return
                        end
                    end
                end

                v5(nil)

                if v4 == nil then
                    return
                end

                v5 = lastLocationFor(tiles, v4)

                if v5 == nil then
                    return
                end

                loopsRemainingStore_3 = u89.current.loopsRemainingStore
                v1 = (if loopsRemainingStore_3 == nil then u55.current else loopsRemainingStore_3.getLoopsRemaining(false))[marqueeEligibility.loopKey(v4, v5)]

                if v1 ~= nil and v1 < marqueeEligibility.DEFAULT_LOOPS then
                    u85.current = u85.current + 1
                    u81(u85.current)
                end
            end,
            {}
        )

        function tileById(a1, a2) -- Line: 310; types: a1: table, a2: string
            for i, v in ipairs(a1) do
                if v.id == a2 then
                    return v
                end
            end

            return nil
        end

        u173 = React.useCallback(
            function(a1)
                -- Line: 322
                -- upvalues: u89 (val), marqueeEligibility (upval), u123 (val), u70 (val), u76 (val), publishIndex (val)
                -- upvalues: u85 (val), u81 (val)
                -- types: a1: string
                local current = u89.current

                if current.manualMarqueeEnabled == true and current.reducedMotion ~= true then
                    local v1, v2
                    local tiles = current.tiles or {}

                    for i, v in ipairs(tiles) do
                        if v.id == a1 then
                            v1 = v

                            if v1 ~= nil and marqueeEligibility.isHoverEligible(v1) then
                                u123.current = nil

                                if u70.current == a1 and u76.current ~= nil then
                                    return
                                end

                                u70.current = a1

                                for i2, i3 in ipairs(tiles) do
                                    if i3.id == a1 then
                                        publishIndex(i2)

                                        u85.current = u85.current + 1
                                        u81(u85.current)

                                        return
                                    end
                                end

                                v2(nil)

                                u85.current = u85.current + 1
                                u81(u85.current)

                                return
                            end

                            return
                        end
                    end

                    v1 = nil

                    if v1 ~= nil and marqueeEligibility.isHoverEligible(v1) then
                        u123.current = nil

                        if u70.current == a1 and u76.current ~= nil then
                            return
                        end

                        u70.current = a1

                        for i4, j in ipairs(tiles) do
                            if j.id == a1 then
                                publishIndex(i4)

                                u85.current = u85.current + 1
                                u81(u85.current)

                                return
                            end
                        end

                        v2(nil)

                        u85.current = u85.current + 1
                        u81(u85.current)
                    end
                end
            end,
            {}
        )
        v3 = React.useCallback(
            function(a1)
                -- Line: 347
                -- upvalues: u89 (val), u70 (val), u123 (val), u76 (val), u36 (val)
                -- types: a1: string
                local v1
                local current = u89.current

                if current.homeBlurredOrJoinCardOpen ~= true then
                    local joinPopoverUserId

                    if current.joinPopoverUserId == nil then
                        local joinSheetUserIdRef = current.joinSheetUserIdRef
                        local current_2 = if joinSheetUserIdRef ~= nil then
                            joinSheetUserIdRef.current
                        else
                            nil

                        if current_2 == nil then
                            local joinPopoverUserIdRef = current.joinPopoverUserIdRef
                            joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                joinPopoverUserIdRef.current
                            else
                                nil
                        else
                            joinPopoverUserId = current_2
                        end
                    else
                        joinPopoverUserId = current.joinPopoverUserId
                    end

                    v1 = joinPopoverUserId ~= nil
                else
                    v1 = true
                end

                if v1 then
                    if u70.current == a1 then
                        u123.current = a1
                    end

                    return
                end

                if current.manualMarqueeEnabled ~= true or u70.current ~= a1 then
                    return
                end

                u70.current = nil

                if u76.current == nil then
                    return
                end

                u76.current = nil
                u36({})
            end,
            {}
        )
        u182 = React.useRef({})
        useEffect = React.useEffect
        v4 = {
            a1,
            a3,
            a4,
            a5,
            a6,
            a2.tileCount,
            a2.containerWidth,
            a2.tileWidth,
            a2.columnGap,
            a2.tiles,
            a2.direction,
            a2.reducedMotion,
            a2.idleSequenceEnabled,
            a2.manualMarqueeEnabled,
            a2.joinPopoverUserId,
            a2.loopsRemainingStore,
            a2.marqueeEnabled,
        }

        useEffect(
            function()
                -- Line: 371
                -- upvalues: a2 (val), a1 (val), a3 (val), RunService (upval), a4 (val), UserInputService (upval)
                -- upvalues: a5 (val), u182 (val), tileVisibility (upval), isCoveredAt (upval), u89 (val), u127 (val)
                -- upvalues: u119 (val), marqueeEligibility (upval), u70 (val), u45 (val), publishIndex (val)
                -- upvalues: u123 (val), a6 (val), GuiService (upval), tileIdUnderPointer (upval), u76 (val), u36 (val)
                -- upvalues: u173 (val), u55 (val), u51 (val), u101 (val), scrollPause (upval), u110 (val), u93 (val)
                if a2.marqueeEnabled == false then
                    return
                end

                local current = a1.current

                if current == nil then
                    return
                end

                local Heartbeat = a3

                if not Heartbeat then
                    Heartbeat = RunService.Heartbeat
                end

                local v1 = a4 or UserInputService
                local u10 = a5

                if not u10 then
                    function u10(a1, a2) -- Line: 385; upvalues: current (val); types: a1: number, a2: number
                        local v1 = current:FindFirstAncestorWhichIsA("BasePlayerGui")

                        if v1 == nil then
                            return {}
                        end

                        return v1:GetGuiObjectsAtPosition(a1, a2)
                    end
                end

                local u240 = nil
                local current_2 = u182.current
                local u220 = {}
                u220.current = next(current_2) ~= nil
                local apply = nil

                local function stopHeartbeat() -- Line: 398; upvalues: u240 (ref)
                    if u240 then
                        u240:Disconnect()

                        u240 = nil
                    end
                end

                local function scrollRange(a1) -- Line: 407; types: a1: userdata
                    return (math.max(a1.CanvasSize.Y.Offset + a1.CanvasSize.Y.Scale * a1.AbsoluteSize.Y, a1.AbsoluteCanvasSize.Y))
                        - a1.AbsoluteSize.Y
                end

                local function verticalPage() -- Line: 414; upvalues: current (val)
                    local v1
                    local v2 = nil
                    local v3 = 0
                    local Parent = current.Parent

                    while Parent ~= nil do
                        if Parent:IsA("ScrollingFrame") then
                            v1 = (math.max(Parent.CanvasSize.Y.Offset + Parent.CanvasSize.Y.Scale * Parent.AbsoluteSize.Y, Parent.AbsoluteCanvasSize.Y))
                                - Parent.AbsoluteSize.Y

                            if v3 < v1 then
                                v2 = Parent
                                v3 = v1
                            end
                        end

                        Parent = Parent.Parent
                    end

                    return v2
                end

                local function verticalCanvasY() -- Line: 431; upvalues: verticalPage (val)
                    local v1 = verticalPage()

                    if v1 == nil then
                        return nil
                    end

                    return v1.CanvasPosition.Y
                end

                local function rowIsInsidePage()
                    -- Line: 440
                    -- upvalues: verticalPage (val), tileVisibility (upval), current (val)
                    local v1 = verticalPage()

                    if v1 == nil then
                        return true
                    end

                    return tileVisibility.isAtLeast70PercentVerticallyVisible(current.AbsolutePosition.Y, current.AbsoluteSize.Y, v1.AbsolutePosition.Y, v1.AbsoluteSize.Y)
                end

                local function rowIsVerticallyEligible()
                    -- Line: 454
                    -- upvalues: verticalPage (val), tileVisibility (upval), current (val), isCoveredAt (upval)
                    -- upvalues: u10 (val)
                    local v1, v2
                    local v3 = verticalPage()

                    if not (if v3 ~= nil then
                        tileVisibility.isAtLeast70PercentVerticallyVisible(current.AbsolutePosition.Y, current.AbsoluteSize.Y, v3.AbsolutePosition.Y, v3.AbsoluteSize.Y)
                    else
                        true) then
                        return false
                    end

                    local v4 = verticalPage()

                    if v4 == nil then
                        return true
                    end

                    local Y = current.AbsolutePosition.Y
                    local Y_2 = current.AbsoluteSize.Y
                    local Y_3 = v4.AbsolutePosition.Y
                    local Y_4 = v4.AbsoluteSize.Y
                    local v5 = current.AbsolutePosition.X + current.AbsoluteSize.X / 2
                    local v6 = 0

                    for i = 1, 20 do
                        v1 = Y + (i - 0.5) * Y_2 / 20
                        v2 = false

                        if Y_3 <= v1 then
                            v2 = v1 <= Y_3 + Y_4
                        end

                        if v2 and not isCoveredAt(current, u10, v5, v1) then
                            v6 = v6 + 1
                        end
                    end

                    local v7 = v6 / 20

                    return tileVisibility.MIN_VISIBLE_FRACTION <= v7
                end

                local function publish(a1, a2)
                    -- Line: 481
                    -- upvalues: u89 (upval), u127 (upval), u119 (upval), marqueeEligibility (upval), u70 (upval)
                    -- upvalues: u45 (upval), publishIndex (upval), u123 (upval), a6 (upval), UserInputService (upval)
                    -- upvalues: GuiService (upval), tileIdUnderPointer (upval), u10 (val), u76 (upval), u36 (upval)
                    -- upvalues: u173 (upval), u55 (upval)
                    -- types: a1: number, a2: boolean?
                    local current, current_2, current_3, current_4, current_5, current_6, current_7, current_8,
                        direction, joinPopoverUserId, joinPopoverUserIdRef, joinPopoverUserIdRef_2,
                        joinPopoverUserIdRef_3, joinPopoverUserId_2, joinPopoverUserId_3, joinSheetUserIdRef,
                        joinSheetUserIdRef_2, joinSheetUserIdRef_3, loopsRemainingStore, restoredTileId, tiles,
                        tiles_2, tiles_3, tiles_4, v1, v2, v3, v4, v5, v6
                    local dispatch = 0

                    while true do
                        if dispatch < 72 then
                            if dispatch < 37 then
                                if dispatch < 15 then
                                    if dispatch < 7 then
                                        if dispatch < 3 then
                                            if dispatch < 1 then
                                                current = u89.current
                                                dispatch = if current.homeBlurredOrJoinCardOpen ~= true then
                                                    2
                                                else
                                                    1
                                            elseif dispatch < 2 then
                                                v2 = true
                                                dispatch = 15
                                            else
                                                dispatch = if current.joinPopoverUserId == nil then 4 else 3
                                            end
                                        elseif dispatch < 5 then
                                            if dispatch < 4 then
                                                joinPopoverUserId = current.joinPopoverUserId
                                                dispatch = 12
                                            else
                                                joinSheetUserIdRef = current.joinSheetUserIdRef
                                                dispatch = if joinSheetUserIdRef ~= nil then 6 else 5
                                            end
                                        else
                                            current_2 = if dispatch < 6 then
                                                nil
                                            else
                                                joinSheetUserIdRef.current
                                            dispatch = 7
                                        end
                                    elseif dispatch < 11 then
                                        if dispatch < 9 then
                                            if dispatch < 8 then
                                                dispatch = if current_2 == nil then 9 else 8
                                            else
                                                joinPopoverUserId = current_2
                                                dispatch = 12
                                            end
                                        elseif dispatch < 10 then
                                            joinPopoverUserIdRef = current.joinPopoverUserIdRef
                                            dispatch = if joinPopoverUserIdRef ~= nil then 11 else 10
                                        else
                                            joinPopoverUserId = nil
                                            dispatch = 12
                                        end
                                    elseif dispatch < 13 then
                                        if dispatch < 12 then
                                            joinPopoverUserId = joinPopoverUserIdRef.current
                                            dispatch = 12
                                        else
                                            dispatch = if joinPopoverUserId ~= nil then 14 else 13
                                        end
                                    else
                                        v2 = not (dispatch < 14)
                                        dispatch = 15
                                    end
                                elseif dispatch < 26 then
                                    if dispatch < 19 then
                                        if dispatch < 17 then
                                            if dispatch < 16 then
                                                current_3 = u127.current
                                                dispatch = if not current_3 then 17 else 16
                                            else
                                                current_3 = not v2
                                                dispatch = 17
                                            end
                                        elseif dispatch < 18 then
                                            u127.current = v2
                                            restoredTileId = current.restoredTileId
                                            dispatch = if not u119.current then 39 else 18
                                        else
                                            dispatch = if restoredTileId == nil then 39 else 19
                                        end
                                    elseif dispatch < 21 then
                                        if dispatch < 20 then
                                            tiles = current.tiles
                                            dispatch = if tiles then 21 else 20
                                        else
                                            tiles = {}
                                            dispatch = 21
                                        end
                                    elseif dispatch < 25 then
                                        local dispatchExit = nil

                                        for i14, i112 in ipairs(tiles) do
                                            local dispatch2 = 22

                                            while true do
                                                if not (dispatch2 < 23) then
                                                    v4 = i112
                                                    dispatchExit = 26
                                                    break
                                                end

                                                if i112.id ~= restoredTileId then
                                                    break
                                                else
                                                    dispatch2 = 23
                                                end
                                            end

                                            if dispatchExit then
                                                break
                                            end
                                        end

                                        dispatch = if dispatchExit == 26 then 26 else 25
                                    else
                                        v4 = nil
                                        dispatch = 26
                                    end
                                elseif dispatch < 33 then
                                    if dispatch < 31 then
                                        if dispatch < 27 then
                                            dispatch = if v4 == nil then 32 else 27
                                        else
                                            local dispatchExit2 = nil

                                            for i15, i122 in ipairs(tiles) do
                                                local dispatch3 = 28

                                                while true do
                                                    if not (dispatch3 < 29) then
                                                        v5 = i15
                                                        dispatchExit2 = 33
                                                        break
                                                    end

                                                    if i122.id ~= restoredTileId then
                                                        break
                                                    else
                                                        dispatch3 = 29
                                                    end
                                                end

                                                if dispatchExit2 then
                                                    break
                                                end
                                            end

                                            dispatch = if dispatchExit2 == 33 then 33 else 31
                                        end
                                    else
                                        if dispatch < 32 then end

                                        v5 = nil
                                        dispatch = 33
                                    end
                                elseif dispatch < 35 then
                                    dispatch = if dispatch < 34 then
                                        if v5 == nil then 38 else 34
                                    else
                                        if not marqueeEligibility.isHoverEligible(v4) then 38 else 35
                                elseif dispatch < 36 then
                                    u70.current = restoredTileId
                                    dispatch = if current.homeBlurredOrJoinCardOpen ~= true then 37 else 36
                                else
                                    u45(true)

                                    dispatch = 37
                                end
                            elseif dispatch < 53 then
                                if dispatch < 45 then
                                    if dispatch < 41 then
                                        if not (dispatch < 39) then
                                            dispatch = if dispatch < 40 then
                                                if current.manualMarqueeEnabled ~= true then 78 else 40
                                            else
                                                if not current_3 then 54 else 41
                                        elseif dispatch < 38 then
                                            publishIndex(v5)
                                            return
                                        else
                                            u119.current = false
                                            dispatch = 39
                                        end
                                    elseif dispatch < 43 then
                                        if dispatch < 42 then
                                            u123.current = nil
                                            dispatch = if current.isDesktop ~= true then 54 else 42
                                        else
                                            dispatch = if a6 == nil then 44 else 43
                                        end
                                    else
                                        v3 = if dispatch < 44 then
                                            a6()
                                        else
                                            (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                                        dispatch = 45
                                    end
                                elseif dispatch < 49 then
                                    if not (dispatch < 47) then
                                        if dispatch < 48 then
                                            return
                                        end

                                        u76.current = nil
                                        u36({})

                                        return
                                    end

                                    if dispatch < 46 then
                                        v4 = tileIdUnderPointer(v3, u10)
                                        dispatch = if v4 ~= nil then 49 else 46
                                    else
                                        u70.current = nil
                                        dispatch = if u76.current ~= nil then 48 else 47
                                    end
                                elseif dispatch < 51 then
                                    if dispatch < 50 then
                                        u173(v4)

                                        dispatch = if u70.current == v4 then 53 else 50
                                    else
                                        u70.current = nil
                                        dispatch = if u76.current ~= nil then 52 else 51
                                    end
                                elseif dispatch < 52 then
                                    return
                                else
                                    u76.current = nil
                                    u36({})

                                    dispatch = 53
                                end
                            elseif dispatch < 64 then
                                if dispatch < 57 then
                                    if dispatch < 55 then
                                        if dispatch < 54 then
                                            return
                                        else
                                            tiles_2 = current.tiles
                                            dispatch = if tiles_2 then 56 else 55
                                        end
                                    elseif dispatch < 56 then
                                        tiles_2 = {}
                                        dispatch = 56
                                    else
                                        current_4 = u70.current
                                        dispatch = if current_4 == nil then 62 else 57
                                    end
                                elseif dispatch < 62 then
                                    if dispatch < 61 then
                                        local dispatchExit3 = nil

                                        for i16, i132 in ipairs(tiles_2) do
                                            local dispatch4 = 58

                                            while true do
                                                if not (dispatch4 < 59) then
                                                    v5 = i132
                                                    dispatchExit3 = 63
                                                    break
                                                end

                                                if i132.id ~= current_4 then
                                                    break
                                                else
                                                    dispatch4 = 59
                                                end
                                            end

                                            if dispatchExit3 then
                                                break
                                            end
                                        end

                                        dispatch = if dispatchExit3 == 63 then 63 else 61
                                    else
                                        v5 = nil
                                        dispatch = 63
                                    end
                                elseif dispatch < 63 then
                                    v5 = nil
                                    dispatch = 63
                                else
                                    dispatch = if v5 == nil then 65 else 64
                                end
                            elseif dispatch < 68 then
                                if not (dispatch < 66) then
                                    if dispatch < 67 then
                                        return
                                    end

                                    u76.current = nil
                                    u36({})

                                    return
                                end

                                if dispatch < 65 then
                                    dispatch = if current.reducedMotion ~= true then 68 else 65
                                else
                                    u70.current = nil
                                    dispatch = if u76.current ~= nil then 67 else 66
                                end
                            else
                                if not (dispatch < 70) then
                                    if dispatch < 71 then
                                        return
                                    end

                                    u76.current = nil
                                    u36({})

                                    return
                                end

                                if dispatch < 69 then
                                    dispatch = if marqueeEligibility.isHoverEligible(v5) then 72 else 69
                                else
                                    u70.current = nil
                                    dispatch = if u76.current ~= nil then 71 else 70
                                end
                            end
                        elseif dispatch < 107 then
                            if dispatch < 91 then
                                if dispatch < 83 then
                                    if dispatch < 79 then
                                        if dispatch < 77 then
                                            if dispatch < 76 then
                                                v6 = publishIndex
                                                local dispatchExit4 = nil

                                                for i17, i142 in ipairs(tiles_2) do
                                                    local dispatch5 = 73

                                                    while true do
                                                        if not (dispatch5 < 74) then
                                                            v1 = i17
                                                            v6(v1)

                                                            return
                                                        end

                                                        if i142.id ~= current_4 then
                                                            break
                                                        else
                                                            dispatch5 = 74
                                                        end
                                                    end

                                                    if dispatchExit4 then
                                                        break
                                                    end
                                                end

                                                dispatch = 76
                                            else
                                                v1 = nil
                                                dispatch = 77
                                            end
                                        elseif dispatch < 78 then
                                            v6(v1)
                                            return
                                        else
                                            dispatch = if current.idleSequenceEnabled == true then
                                                124
                                            else
                                                79
                                        end
                                    elseif dispatch < 81 then
                                        if dispatch < 80 then
                                            current_5 = u70.current
                                            dispatch = if current_5 == nil then 121 else 80
                                        else
                                            dispatch = if current.homeBlurredOrJoinCardOpen ~= true then
                                                82
                                            else
                                                81
                                        end
                                    elseif dispatch < 82 then
                                        v5 = true
                                        dispatch = 95
                                    else
                                        dispatch = if current.joinPopoverUserId == nil then 84 else 83
                                    end
                                elseif dispatch < 87 then
                                    if dispatch < 85 then
                                        if dispatch < 84 then
                                            joinPopoverUserId_2 = current.joinPopoverUserId
                                            dispatch = 92
                                        else
                                            joinSheetUserIdRef_2 = current.joinSheetUserIdRef
                                            dispatch = if joinSheetUserIdRef_2 ~= nil then 86 else 85
                                        end
                                    else
                                        current_6 = if dispatch < 86 then
                                            nil
                                        else
                                            joinSheetUserIdRef_2.current
                                        dispatch = 87
                                    end
                                elseif dispatch < 89 then
                                    if dispatch < 88 then
                                        dispatch = if current_6 == nil then 89 else 88
                                    else
                                        joinPopoverUserId_2 = current_6
                                        dispatch = 92
                                    end
                                elseif dispatch < 90 then
                                    joinPopoverUserIdRef_2 = current.joinPopoverUserIdRef
                                    dispatch = if joinPopoverUserIdRef_2 ~= nil then 91 else 90
                                else
                                    joinPopoverUserId_2 = nil
                                    dispatch = 92
                                end
                            elseif dispatch < 99 then
                                if dispatch < 95 then
                                    if dispatch < 93 then
                                        if dispatch < 92 then
                                            joinPopoverUserId_2 = joinPopoverUserIdRef_2.current
                                            dispatch = 92
                                        else
                                            dispatch = if joinPopoverUserId_2 ~= nil then 94 else 93
                                        end
                                    else
                                        v5 = not (dispatch < 94)
                                        dispatch = 95
                                    end
                                elseif dispatch < 97 then
                                    if dispatch < 96 then
                                        dispatch = if v5 then 97 else 96
                                    else
                                        v4 = false
                                        dispatch = 111
                                    end
                                elseif dispatch < 98 then
                                    dispatch = if current.joinPopoverUserId == nil then 99 else 98
                                else
                                    joinPopoverUserId_3 = current.joinPopoverUserId
                                    dispatch = 107
                                end
                            elseif dispatch < 103 then
                                if dispatch < 101 then
                                    if dispatch < 100 then
                                        joinSheetUserIdRef_3 = current.joinSheetUserIdRef
                                        dispatch = if joinSheetUserIdRef_3 ~= nil then 101 else 100
                                    else
                                        current_7 = nil
                                        dispatch = 102
                                    end
                                elseif dispatch < 102 then
                                    current_7 = joinSheetUserIdRef_3.current
                                    dispatch = 102
                                else
                                    dispatch = if current_7 == nil then 104 else 103
                                end
                            elseif dispatch < 105 then
                                if dispatch < 104 then
                                    joinPopoverUserId_3 = current_7
                                    dispatch = 107
                                else
                                    joinPopoverUserIdRef_3 = current.joinPopoverUserIdRef
                                    dispatch = if joinPopoverUserIdRef_3 ~= nil then 106 else 105
                                end
                            else
                                joinPopoverUserId_3 = if dispatch < 106 then
                                    nil
                                else
                                    joinPopoverUserIdRef_3.current
                                dispatch = 107
                            end
                        elseif dispatch < 126 then
                            if dispatch < 118 then
                                if dispatch < 111 then
                                    if dispatch < 109 then
                                        if dispatch < 108 then
                                            v4 = true
                                            dispatch = if joinPopoverUserId_3 == nil then 111 else 108
                                        else
                                            dispatch = if joinPopoverUserId_3 == current_5 then 110 else 109
                                        end
                                    else
                                        v4 = not (dispatch < 110)
                                        dispatch = 111
                                    end
                                elseif dispatch < 113 then
                                    if dispatch < 112 then
                                        dispatch = if not v4 then 121 else 112
                                    else
                                        tiles_3 = current.tiles
                                        dispatch = if tiles_3 then 114 else 113
                                    end
                                elseif dispatch < 114 then
                                    tiles_3 = {}
                                    dispatch = 114
                                else
                                    local dispatchExit5 = nil

                                    for i18, i152 in ipairs(tiles_3) do
                                        local dispatch6 = 115

                                        while true do
                                            if not (dispatch6 < 116) then
                                                v5 = i18
                                                dispatchExit5 = 119
                                                break
                                            end

                                            if i152.id ~= current_5 then
                                                break
                                            else
                                                dispatch6 = 116
                                            end
                                        end

                                        if dispatchExit5 then
                                            break
                                        end
                                    end

                                    dispatch = if dispatchExit5 == 119 then 119 else 118
                                end
                            elseif dispatch < 122 then
                                if dispatch < 120 then
                                    if dispatch < 119 then
                                        v5 = nil
                                        dispatch = 119
                                    else
                                        dispatch = if v5 == nil then 121 else 120
                                    end
                                elseif dispatch < 121 then
                                    publishIndex(v5)
                                    return
                                else
                                    u123.current = nil
                                    u45(false)

                                    u70.current = nil
                                    dispatch = if u76.current ~= nil then 123 else 122
                                end
                            elseif dispatch < 124 then
                                if dispatch < 123 then
                                    return
                                end

                                u76.current = nil
                                u36({})

                                return
                            elseif dispatch < 125 then
                                tiles_4 = current.tiles
                                dispatch = if tiles_4 then 126 else 125
                            else
                                tiles_4 = {}
                                dispatch = 126
                            end
                        elseif dispatch < 134 then
                            if dispatch < 130 then
                                if dispatch < 128 then
                                    if dispatch < 127 then
                                        v4 = {interacting = false}
                                        direction = current.direction
                                        dispatch = if direction then 128 else 127
                                    else
                                        direction = Enum.TextDirection.LeftToRight
                                        dispatch = 128
                                    end
                                elseif dispatch < 129 then
                                    v4.direction = direction
                                    dispatch = if current.reducedMotion == true then 130 else 129
                                else
                                    v5 = false
                                    dispatch = 131
                                end
                            elseif dispatch < 132 then
                                if dispatch < 131 then
                                    v5 = true
                                    dispatch = 131
                                else
                                    v4.reducedMotion = v5
                                    loopsRemainingStore = u89.current.loopsRemainingStore
                                    dispatch = if loopsRemainingStore == nil then 133 else 132
                                end
                            else
                                current_8 = if dispatch < 133 then
                                    loopsRemainingStore.getLoopsRemaining(false)
                                else
                                    u55.current
                                dispatch = 134
                            end
                        elseif dispatch < 138 then
                            if dispatch < 136 then
                                if dispatch < 135 then
                                    v4.loopsRemaining = current_8
                                    v4.canvasX = a1
                                    v4.containerWidth = current.containerWidth
                                    v4.tileWidth = current.tileWidth
                                    v4.gap = current.columnGap
                                    dispatch = if not a2 then 136 else 135
                                else
                                    v5 = marqueeEligibility.resolveActiveTileId(tiles_4, v4, u70.current)
                                    dispatch = 137
                                end
                            elseif dispatch < 137 then
                                v5 = marqueeEligibility.leadingEligible(tiles_4, v4)
                                dispatch = 137
                            else
                                u70.current = v5
                                dispatch = if v5 == nil then 143 else 138
                            end
                        elseif not (dispatch < 143) then
                            if not (dispatch < 144) then
                                publishIndex(v6)
                                return
                            end

                            v6 = nil
                            dispatch = 144
                        elseif dispatch < 142 then
                            local dispatchExit6 = nil

                            for i19, i162 in ipairs(tiles_4) do
                                local dispatch7 = 139

                                while true do
                                    if not (dispatch7 < 140) then
                                        v6 = i19
                                        publishIndex(v6)

                                        return
                                    end

                                    if i162.id ~= v5 then
                                        break
                                    else
                                        dispatch7 = 140
                                    end
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch = 142
                        else
                            v6 = nil
                            dispatch = 144
                        end
                    end
                end

                local function startHeartbeat()
                    -- Line: 583
                    -- upvalues: u240 (ref), Heartbeat (val), u51 (upval), u101 (upval), apply (ref)
                    if u240 then
                        return
                    end

                    u240 = Heartbeat:Connect(function(a1)
                        -- Line: 587
                        -- upvalues: u51 (upval), u101 (upval), apply (upval)
                        -- types: a1: number
                        local canvasX = u51.current.canvasX

                        if canvasX == nil then
                            return
                        end

                        u101.current = math.max(0, u101.current - (math.max(a1, 0)))
                        apply(canvasX, a1)
                    end)
                end

                function apply(a1, a2, a3, a4)
                    -- Line: 598
                    -- upvalues: u51 (upval), scrollPause (upval), u220 (val), verticalPage (val), u45 (upval)
                    -- upvalues: startHeartbeat (ref), rowIsVerticallyEligible (val), u70 (upval), u89 (upval)
                    -- upvalues: u101 (upval), u110 (upval), publishIndex (upval), u240 (ref), u76 (upval), u36 (upval)
                    -- upvalues: u119 (upval), publish (val)
                    -- types: a1: number, a2: number, a3: boolean?, a4: boolean?
                    local v1, v2
                    local current = u51.current
                    local advance = scrollPause.advance
                    local current_2 = u220.current
                    local v3 = verticalPage()
                    local v4 = advance(current, a1, a2, current_2, if v3 ~= nil then v3.CanvasPosition.Y else nil)
                    u51.current = v4

                    if v4.interacting then
                        u45(true)
                        startHeartbeat()

                        return
                    end

                    if rowIsVerticallyEligible() then
                        local current_7 = u110.current
                        u110.current = false
                        u101.current = 0

                        if u240 then
                            u240:Disconnect()

                            u240 = nil
                        end

                        if current.interacting or a3 or u76.current == nil or current_7 then
                            if current.interacting then
                                u119.current = false
                            end

                            u45(false)
                            publish(a1, if a4 == true then not current.interacting else current_7 and not current.interacting)
                        end

                        return
                    end

                    local current_3 = u70.current

                    if current_3 == nil then
                        u110.current = false
                        u45(false)

                        u70.current = nil

                        if u76.current ~= nil then
                            u76.current = nil
                            u36({})
                        end

                        if 0 < u101.current then
                            startHeartbeat()
                            return
                        end

                        if u240 then
                            u240:Disconnect()

                            u240 = nil
                        end

                        return
                    end

                    local current_4 = u89.current

                    if current_4.homeBlurredOrJoinCardOpen ~= true then
                        local joinPopoverUserId

                        if current_4.joinPopoverUserId == nil then
                            local joinSheetUserIdRef = current_4.joinSheetUserIdRef
                            local current_5 = if joinSheetUserIdRef ~= nil then
                                joinSheetUserIdRef.current
                            else
                                nil

                            if current_5 == nil then
                                local joinPopoverUserIdRef = current_4.joinPopoverUserIdRef
                                joinPopoverUserId = if joinPopoverUserIdRef ~= nil then
                                    joinPopoverUserIdRef.current
                                else
                                    nil
                            else
                                joinPopoverUserId = current_5
                            end
                        else
                            joinPopoverUserId = current_4.joinPopoverUserId
                        end

                        v2 = joinPopoverUserId ~= nil
                    else
                        v2 = true
                    end

                    if v2 then
                        local joinPopoverUserId_2

                        if current_4.joinPopoverUserId == nil then
                            local joinSheetUserIdRef_2 = current_4.joinSheetUserIdRef
                            local current_6 = if joinSheetUserIdRef_2 ~= nil then
                                joinSheetUserIdRef_2.current
                            else
                                nil

                            if current_6 == nil then
                                local joinPopoverUserIdRef_2 = current_4.joinPopoverUserIdRef
                                joinPopoverUserId_2 = if joinPopoverUserIdRef_2 ~= nil then
                                    joinPopoverUserIdRef_2.current
                                else
                                    nil
                            else
                                joinPopoverUserId_2 = current_6
                            end
                        else
                            joinPopoverUserId_2 = current_4.joinPopoverUserId
                        end

                        v1 = true

                        if joinPopoverUserId_2 ~= nil then
                            v1 = joinPopoverUserId_2 == current_3
                        end
                    else
                        v1 = false
                    end

                    if not v1 and not (0 < u101.current) then
                        u110.current = false
                        u45(false)

                        u70.current = nil

                        if u76.current ~= nil then
                            u76.current = nil
                            u36({})
                        end

                        if 0 < u101.current then
                            startHeartbeat()
                            return
                        end

                        if u240 then
                            u240:Disconnect()

                            u240 = nil
                        end

                        return
                    end

                    u110.current = true
                    u45(true)

                    local tiles = u89.current.tiles or {}
                    local v5 = publishIndex

                    for i, v in ipairs(tiles) do
                        if v.id == current_3 then
                            v5(i)

                            if 0 < u101.current then
                                startHeartbeat()
                                return
                            end

                            if u240 then
                                u240:Disconnect()

                                u240 = nil
                            end

                            return
                        end
                    end

                    v5(nil)

                    if 0 < u101.current then
                        startHeartbeat()
                        return
                    end

                    if u240 then
                        u240:Disconnect()

                        u240 = nil
                    end
                end

                local function onInputBegan(a1)
                    -- Line: 653
                    -- upvalues: scrollPause (upval), verticalPage (val), current (val), current_2 (val), u220 (val)
                    -- upvalues: apply (ref)
                    -- types: a1: table
                    if not scrollPause.isPointerHold(a1.UserInputType) then
                        return
                    end

                    local v1 = verticalPage()
                    local AbsolutePosition = if v1 == nil then
                        current.AbsolutePosition
                    else
                        v1.AbsolutePosition
                    local AbsoluteSize = if v1 == nil then current.AbsoluteSize else v1.AbsoluteSize

                    if not scrollPause.pointerIsInside(AbsolutePosition, AbsoluteSize, Vector2.new(a1.Position.X, a1.Position.Y)) then
                        return
                    end

                    current_2[a1] = true
                    u220.current = true

                    apply(current.CanvasPosition.X, 0)
                end

                local function releaseHold(a1)
                    -- Line: 676
                    -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                    -- types: a1: table?
                    if a1 == nil then
                        table.clear(current_2)

                        u220.current = next(current_2) ~= nil
                        apply(current.CanvasPosition.X, 0)

                        return
                    end

                    if current_2[a1] == nil then
                        return
                    end

                    current_2[a1] = nil
                    u220.current = next(current_2) ~= nil

                    apply(current.CanvasPosition.X, 0)
                end

                local function onCanvasPositionChanged() -- Line: 689; upvalues: apply (ref), current (val)
                    apply(current.CanvasPosition.X, 0)
                end

                function u93.current() -- Line: 694; upvalues: u101 (upval), apply (ref), current (val)
                    u101.current = 1
                    apply(current.CanvasPosition.X, 0, true)
                end

                local current_3 = u89.current

                if current_3.idleSequenceEnabled == true then
                    local reconcilePresence = marqueeEligibility.reconcilePresence
                    local loopsRemainingStore = u89.current.loopsRemainingStore

                    reconcilePresence(
                        if loopsRemainingStore == nil then u55.current else loopsRemainingStore.getLoopsRemaining(false),
                        current_3.tiles or {}
                    )
                end

                apply(current.CanvasPosition.X, 0, true, true)

                if u51.current.interacting then
                    startHeartbeat()
                end

                local u113 = nil
                local u111 = nil
                local u170 = {}

                local function bindVerticalScroller()
                    -- Line: 714
                    -- upvalues: verticalPage (val), u113 (ref), u111 (ref), onCanvasPositionChanged (val)
                    local v1 = verticalPage()

                    if v1 == u113 then
                        return
                    end

                    if u111 then
                        u111:Disconnect()

                        u111 = nil
                    end

                    u113 = v1

                    if v1 ~= nil then
                        u111 = (v1:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                    end
                end

                local v2 = verticalPage()

                if v2 ~= u113 then
                    if u111 then
                        u111:Disconnect()

                        u111 = nil
                    end

                    u113 = v2

                    if v2 ~= nil then
                        u111 = (v2:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                    end
                end

                local Parent = current.Parent

                while Parent ~= nil do
                    if Parent:IsA("ScrollingFrame") then
                        table.insert(
                            u170,
                            ((Parent:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                                -- Line: 736
                                -- upvalues: u113 (ref), verticalPage (val), u111 (ref), onCanvasPositionChanged (val)
                                -- upvalues: apply (ref), current (val)
                                local v1 = u113
                                local v2 = verticalPage()

                                if v2 ~= u113 then
                                    if u111 then
                                        u111:Disconnect()

                                        u111 = nil
                                    end

                                    u113 = v2

                                    if v2 ~= nil then
                                        u111 = (v2:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                                    end
                                end

                                if u113 ~= v1 then
                                    apply(current.CanvasPosition.X, 0)
                                end
                            end))
                        )
                    end

                    Parent = Parent.Parent
                end

                local u178 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(onCanvasPositionChanged)
                local u202 = v1.InputBegan:Connect(onInputBegan)
                local u223 = v1.InputEnded:Connect(function(a1)
                    -- Line: 750
                    -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                    -- types: a1: table
                    if a1 == nil then
                        table.clear(current_2)

                        u220.current = next(current_2) ~= nil
                        apply(current.CanvasPosition.X, 0)

                        return
                    end

                    if current_2[a1] == nil then
                        return
                    end

                    current_2[a1] = nil
                    u220.current = next(current_2) ~= nil

                    apply(current.CanvasPosition.X, 0)
                end)
                local u230 = if not v1.WindowFocusReleased then
                    nil
                else
                    v1.WindowFocusReleased:Connect(function()
                        -- Line: 754
                        -- upvalues: current_2 (val), u220 (val), apply (ref), current (val)
                        table.clear(current_2)

                        u220.current = next(current_2) ~= nil
                        apply(current.CanvasPosition.X, 0)
                    end)

                return function()
                    -- Line: 758
                    -- upvalues: u93 (upval), u240 (ref), u178 (val), u111 (ref), u170 (val), u202 (val), u223 (val)
                    -- upvalues: u230 (val)
                    function u93.current() -- Line: 759
                    end

                    if u240 then
                        u240:Disconnect()

                        u240 = nil
                    end

                    u178:Disconnect()

                    if u111 then
                        u111:Disconnect()
                    end

                    for i, j in u170 do
                        j:Disconnect()
                    end

                    u202:Disconnect()
                    u223:Disconnect()

                    if u230 then
                        u230:Disconnect()
                    end
                end
            end,
            v4
        )

        useEffect_2 = React.useEffect
        v4 = {a2.loopsRemainingStore, a2.marqueeEnabled}

        useEffect_2(
            function() -- Line: 796; upvalues: a2 (val), Signals (upval), u93 (val)
                if a2.marqueeEnabled == false then
                    return
                end

                local loopsRemainingStore = a2.loopsRemainingStore
                local getHomeFocusVersion = if loopsRemainingStore == nil then
                    nil
                else
                    loopsRemainingStore.getHomeFocusVersion

                if getHomeFocusVersion == nil then
                    return
                end

                local u7 = nil

                return (Signals.createEffect(function(a1)
                    -- Line: 807
                    -- upvalues: getHomeFocusVersion (val), u7 (ref), u93 (upval)
                    local v1 = getHomeFocusVersion(a1)

                    if u7 == v1 then
                        return
                    end

                    local v2 = u7 == nil
                    u7 = v1

                    if v2 then
                        return
                    end

                    u93.current()
                end))
            end,
            v4
        )

        return {
            activeByIndex = v6,
            isPaused = v7,
            loopsRemainingRef = u55,
            onMarqueeFinished = v2,
            onManualMarqueeStart = u173,
            onManualMarqueeEnd = v3,
            marqueeRunId = v1,
        }
    end,
}