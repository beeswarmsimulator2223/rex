-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Dwell.createGameDwellObserver
-- Decompile time: 8.48 ms

local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local DwellTracker = require(script.Parent.DwellTracker)
local GameDwellItem = require(script.Parent.GameDwellItem)
local buildGameDwellEvent = require(script.Parent.buildGameDwellEvent)
local createDeferredDwellSender = require(script.Parent.createDeferredDwellSender)
local sendGameDwellEvent = require(DiscoveryAnalytics.Events.sendGameDwellEvent)
local FFlagLuaAppSduiGameDwellDeferSend = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameDwellDeferSend

local function itemFromAnalytics(a1, a2, a3)
    -- Line: 41
    -- upvalues: calculateRowPositionFields (val)
    -- types: a1: table, a2: number
    if type(a3) ~= "table" then
        return nil
    end

    local v1 = tonumber(a3.universeId)

    if v1 and not (v1 <= 0) and a3.tileType ~= "Blank" then
        local v2 = calculateRowPositionFields(a2, a1.itemsPerRow, a1.startRowNumber)
        local v3 = tonumber(a3.topicContentsIndex)
        local adFlag = a3.adFlag
        local v4 = true

        if adFlag ~= true then
            v4 = true

            if adFlag ~= 1 then
                v4 = false

                if type(adFlag) == "string" then
                    v4 = true

                    if adFlag:lower() ~= "true" then
                        v4 = adFlag:lower() == "t"
                    end
                end
            end
        end

        local v5 = {universeId = v1, cell = a2}
        v5.rank = if not v3 then -1 else if not (v3 > 0) then -1 else if v3 % 1 ~= 0 then -1 else v3
        v5.row = v2.rowInSort
        v5.rowOnPage = v2.rowOnPage
        v5.positionInRow = v2.positionInRow
        v5.componentType = tostring(a3.itemComponentType or a3.componentType or "unknown")
        v5.adFlag = if not v4 then 0 else 1
        v5.adId = if not v4 then "0" else tostring(a3.adId or "0")

        return v5
    end

    return nil
end

return function(a1)
    -- Line: 70
    -- upvalues: FFlagLuaAppSduiGameDwellDeferSend (val), itemFromAnalytics (val), GameDwellItem (val)
    -- upvalues: sendGameDwellEvent (val), buildGameDwellEvent (val), DwellTracker (val)
    -- upvalues: createDeferredDwellSender (val)
    -- types: a1: table
    local u1 = nil

    local function detach(a1)
        -- Line: 73
        -- upvalues: u1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
        -- types: a1: string?
        local v1 = u1

        if not v1 then
            return
        end

        u1 = nil

        for i, j in v1.connections do
            j:Disconnect()
        end

        if FFlagLuaAppSduiGameDwellDeferSend and v1.scrollConnection then
            v1.scrollConnection:disconnect()

            v1.scrollConnection = nil
        end

        v1.tracker.close(a1 or "collectionReplaced")

        if FFlagLuaAppSduiGameDwellDeferSend then
            v1.deferredSender.flushAll()
        end
    end

    local function createTracker(a1_2, a2, a3)
        -- Line: 92
        -- upvalues: a1 (val), itemFromAnalytics (upval), GameDwellItem (upval)
        -- upvalues: FFlagLuaAppSduiGameDwellDeferSend (upval), sendGameDwellEvent (upval), buildGameDwellEvent (upval)
        -- upvalues: DwellTracker (upval)
        -- types: a1_2: table, a2: number
        local u3 = {measurementVersion = 1}
        u3.gameSetTypeId = tostring(a1_2.collectionId)
        u3.sortPos = tonumber(a1_2.collectionPosition) or -1
        u3.collectionComponentType = tostring(a1_2.collectionComponentType or "unknown")
        u3.scanDebounceMs = math.floor(a2 * 1000)

        if a1.collectionItemSize then
            u3.collectionItemSize = a1.collectionItemSize
        end

        local HttpService = game:GetService("HttpService")

        return DwellTracker.new({
            now = function() -- Line: 109
                return (math.floor((os.clock()) * 1000))
            end,
            wallNow = function() -- Line: 112
                return DateTime.now().UnixTimestampMillis
            end,
            newUuid = function() -- Line: 115; upvalues: HttpService (val)
                return HttpService:GenerateGUID(false)
            end,
            getItem = function(a1_3) -- Line: 118; upvalues: itemFromAnalytics (upval), a1_2 (val), a1 (upval)
                return (itemFromAnalytics(a1_2, a1_3, a1.getItemData(a1_3)))
            end,
            identity = GameDwellItem.identity,
            sendStarts = if not FFlagLuaAppSduiGameDwellDeferSend then
                function(a1_2)
                    -- Line: 135
                    -- upvalues: sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (val), a1 (upval)
                    sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(u3, a1_2), a1.pageContext)
                end
            else
                function(a1_2)
                    -- Line: 126
                    -- upvalues: a3 (val), sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (val), a1 (upval)
                    a3.enqueue(function()
                        -- Line: 127
                        -- upvalues: sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (upval), a1_2 (val)
                        -- upvalues: a1 (upval)
                        sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(u3, a1_2), a1.pageContext)
                    end)
                end,
            sendEnds = if not FFlagLuaAppSduiGameDwellDeferSend then
                function(a1_2)
                    -- Line: 144
                    -- upvalues: sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (val), a1 (upval)
                    sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(u3, a1_2), a1.pageContext)
                end
            else
                function(a1_2)
                    -- Line: 139
                    -- upvalues: a3 (val), sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (val), a1 (upval)
                    a3.enqueue(function()
                        -- Line: 140
                        -- upvalues: sendGameDwellEvent (upval), buildGameDwellEvent (upval), u3 (upval), a1_2 (val)
                        -- upvalues: a1 (upval)
                        sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(u3, a1_2), a1.pageContext)
                    end)
                end,
        })
    end

    return {
        attach = function(a1_2, a2)
            -- Line: 152
            -- upvalues: detach (val), a1 (val), FFlagLuaAppSduiGameDwellDeferSend (upval)
            -- upvalues: createDeferredDwellSender (upval), createTracker (val), u1 (ref)
            detach()

            local v1 = a1.getCollectionData()
            local collectionId = if type(v1) ~= "table" then nil else v1.collectionId

            if collectionId ~= nil and collectionId ~= -1 then
                local v2 = if not FFlagLuaAppSduiGameDwellDeferSend then nil else createDeferredDwellSender()
                local u17 = {blocked = {}, connections = {}}
                u17.scrollConnection = if not FFlagLuaAppSduiGameDwellDeferSend
                    or not a1.scrollViewPositionChangedSignal then
                    nil
                else
                    a1.scrollViewPositionChangedSignal:connect(v2.recordScrollActivity)
                local v3 = if not FFlagLuaAppSduiGameDwellDeferSend then nil else v2
                u17.tracker = createTracker(table.clone(v1), a2, v3)
                u17.deferredSender = if not FFlagLuaAppSduiGameDwellDeferSend then nil else v2
                u1 = u17

                local function boundary(a1, a2)
                    -- Line: 177
                    -- upvalues: u1 (upval), u17 (val), FFlagLuaAppSduiGameDwellDeferSend (upval), a1_2 (val)
                    -- types: a1: string, a2: boolean
                    if u1 == u17 and u17.blocked[a1] == true ~= a2 then
                        local v1 = if not a2 then nil else true
                        u17.blocked[a1] = v1

                        if not a2 then
                            if next(u17.blocked) == nil then
                                a1_2()
                            end

                            return
                        end

                        u17.tracker.close(a1)

                        if not FFlagLuaAppSduiGameDwellDeferSend then
                            return
                        end

                        u17.deferredSender.flushAll()
                    end
                end

                local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
                local ExperienceService = game:GetService("ExperienceService")
                u17.connections = {
                    AppLifecycleObserverService.OnHide:Connect(function()
                        -- Line: 194
                        -- upvalues: u1 (upval), u17 (val), FFlagLuaAppSduiGameDwellDeferSend (upval)
                        if u1 == u17 then
                            if u17.blocked.background == true then
                                return
                            end

                            u17.blocked.background = true
                            u17.tracker.close("background")

                            if FFlagLuaAppSduiGameDwellDeferSend then
                                u17.deferredSender.flushAll()
                            end
                        end
                    end),
                    AppLifecycleObserverService.OnUnhide:Connect(function()
                        -- Line: 197
                        -- upvalues: u1 (upval), u17 (val), a1_2 (val)
                        if u1 == u17 then
                            if not (u17.blocked.background == true) then
                                return
                            end

                            u17.blocked.background = nil

                            if next(u17.blocked) == nil then
                                a1_2()
                            end
                        end
                    end),
                    ExperienceService:RegisterForExperienceJoin(function()
                        -- Line: 200
                        -- upvalues: u1 (upval), u17 (val), FFlagLuaAppSduiGameDwellDeferSend (upval)
                        if u1 == u17 then
                            if u17.blocked.experience == true then
                                return
                            end

                            u17.blocked.experience = true
                            u17.tracker.close("experience")

                            if FFlagLuaAppSduiGameDwellDeferSend then
                                u17.deferredSender.flushAll()
                            end
                        end
                    end),
                    (ExperienceService:RegisterForExperienceLeave(function()
                        -- Line: 203
                        -- upvalues: u1 (upval), u17 (val), a1_2 (val)
                        if u1 == u17 then
                            if not (u17.blocked.experience == true) then
                                return
                            end

                            u17.blocked.experience = nil

                            if next(u17.blocked) == nil then
                                a1_2()
                            end
                        end
                    end)),
                }

                return function(a1)
                    -- Line: 208
                    -- upvalues: u1 (upval), u17 (val), detach (upval)
                    -- types: a1: string?
                    if u1 == u17 then
                        detach(a1)
                    end
                end
            end

            return function() -- Line: 158
            end
        end,
        sample = function(a1, a2) -- Line: 214; upvalues: u1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
            local v1 = u1

            if not v1 then
                return
            end

            if a2 then
                if next(v1.blocked) == nil then
                    v1.tracker.sample(a1)
                end

                return
            end

            v1.tracker.close("detectorUnavailable")

            if not FFlagLuaAppSduiGameDwellDeferSend then
                return
            end

            v1.deferredSender.flushAll()
        end,
        focusChanged = function(a1) -- Line: 228; upvalues: u1 (ref), FFlagLuaAppSduiGameDwellDeferSend (upval)
            local v1 = u1

            if v1 and not a1 then
                v1.tracker.close("navigation")

                if FFlagLuaAppSduiGameDwellDeferSend then
                    v1.deferredSender.flushAll()
                end
            end
        end,
    }
end