-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.createUnreadStore
-- Decompile time: 24.86 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)

require(Parent.Signals)

local FFlagBuildExperienceSuggestedContentRating = require(Parent.SharedFlags).FFlagBuildExperienceSuggestedContentRating
local FFlagBuildExperienceUnreadDotPolish = require(Parent.SharedFlags).FFlagBuildExperienceUnreadDotPolish
local FFlagBuildExperienceUnreadMetrics = require(Parent.SharedFlags).FFlagBuildExperienceUnreadMetrics
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local onTerminal = require(script.Parent.onTerminal)
local unreadGameDots = require(script.Parent.unreadGameDots)

require(script.Parent.types)

local classifyRequestFailure = if not FFlagBuildExperienceUnreadMetrics then
    nil
else
    require(script.Parent.classifyRequestFailure)

local function unreadStoreTelemetry() -- Line: 21
    return require(script.Parent.unreadStoreTelemetry)
end

return function(a1)
    -- Line: 48
    -- upvalues: FFlagBuildExperienceUnreadMetrics (val), classifyRequestFailure (val), Promise (val)
    -- upvalues: createDataCache (val), createDataResolver (val), HttpClient (val)
    -- upvalues: FFlagBuildExperienceUnreadDotPolish (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: unreadGameDots (val), onTerminal (val)
    local u3 = if not FFlagBuildExperienceUnreadMetrics then nil else {}
    local u6 = if not FFlagBuildExperienceUnreadMetrics then nil else {}
    local u9 = if not FFlagBuildExperienceUnreadMetrics then nil else {}
    local getAccountGeneration = nil
    local u11 = nil

    local function setSource(a1, a2) -- Line: 61; upvalues: u9 (val), u3 (val); types: a1: string
        u9[a1] = (u9[a1] or 0) + 1
        local v1 = u3[a1]

        if v1 == nil or v1 == "Other" and a2 ~= nil then
            u3[a1] = a2 or "Other"
        end
    end

    local function reported(a1, a2)
        -- Line: 70
        -- upvalues: FFlagBuildExperienceUnreadMetrics (upval), getAccountGeneration (ref), u11 (ref), u6 (val)
        -- upvalues: u3 (val), u9 (val), classifyRequestFailure (upval), Promise (upval)
        -- types: a1: function, a2: function
        if not FFlagBuildExperienceUnreadMetrics then
            return a1
        end

        return function(a1_2)
            -- Line: 74
            -- upvalues: getAccountGeneration (upval), u11 (upval), u6 (upval), u3 (upval), u9 (upval), a2 (val)
            -- upvalues: a1 (val), classifyRequestFailure (upval), Promise (upval)
            -- types: a1_2: string
            local u5 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

            if u5 ~= u11 then
                u11 = u5
                table.clear(u6)
            end

            local u18 = u3[a1_2]

            if not u18 then
                u18 = if not u6[a1_2] then "First" else "Read"
            end

            u3[a1_2] = nil
            u6[a1_2] = true
            local u26 = u9[a1_2] or 0
            local u28 = os.clock()

            local function report(a1, a2_2)
                -- Line: 86
                -- upvalues: u9 (upval), a1_2 (val), u26 (val), getAccountGeneration (upval), u5 (val), a2 (upval)
                -- upvalues: u18 (val), u28 (val)
                -- types: a1: userdata?
                if (u9[a1_2] or 0) ~= u26 then
                    return
                end

                if getAccountGeneration ~= nil and (getAccountGeneration(false)) ~= u5 then
                    return
                end

                local v1 = nil
                local v2 = nil

                if a1 ~= nil then
                    local v3, v4 = a2(a1)
                    v1 = v3
                    v2 = v4
                end

                ;(require(script.Parent.unreadStoreTelemetry)).reportRefresh({
                    request = a1_2,
                    source = u18,
                    durationMs = (os.clock() - u28) * 1000,
                    summary = v1,
                    count = v2,
                    failure = a2_2,
                })
            end

            return (a1(a1_2)):andThen(
                function(a1) -- Line: 107; upvalues: report (val); types: a1: userdata
                    report(a1, nil)
                    return a1
                end,
                function(a1) -- Line: 110; upvalues: report (val), classifyRequestFailure (upval), Promise (upval)
                    local v1 = if typeof(a1) ~= "table" then {} else a1
                    report(
                        nil,
                        classifyRequestFailure({
                            status = "failed",
                            errorCode = v1.responseCode,
                            error = v1.errorMessage,
                            response = v1.response,
                        })
                    )

                    return Promise.reject(a1)
                end
            )
        end
    end

    local v1 = {supportsMultiGet = false, replaceItems = true, cache = createDataCache()}

    local function u24() -- Line: 132; upvalues: HttpClient (upval), a1 (val)
        return HttpClient.asPromise(a1.unreadSummary())
    end

    local function u28(a1) -- Line: 134
        return a1, nil
    end

    v1.fetchFn = if FFlagBuildExperienceUnreadMetrics then
        function(a1)
            -- Line: 74
            -- upvalues: getAccountGeneration (ref), u11 (ref), u6 (val), u3 (val), u9 (val), u28 (val), u24 (val)
            -- upvalues: classifyRequestFailure (upval), Promise (upval)
            -- types: a1: string
            local u5 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

            if u5 ~= u11 then
                u11 = u5
                table.clear(u6)
            end

            local u18 = u3[a1]

            if not u18 then
                u18 = if not u6[a1] then "First" else "Read"
            end

            u3[a1] = nil
            u6[a1] = true
            local u26 = u9[a1] or 0
            local u28_2 = os.clock()

            local function report(a1_2, a2)
                -- Line: 86
                -- upvalues: u9 (upval), a1 (val), u26 (val), getAccountGeneration (upval), u5 (val), u28 (upval)
                -- upvalues: u18 (val), u28_2 (val)
                -- types: a1_2: userdata?
                if (u9[a1] or 0) ~= u26 then
                    return
                end

                if getAccountGeneration ~= nil and (getAccountGeneration(false)) ~= u5 then
                    return
                end

                local v1 = nil
                local v2 = nil

                if a1_2 ~= nil then
                    local v3, v4 = u28(a1_2)
                    v1 = v3
                    v2 = v4
                end

                ;(require(script.Parent.unreadStoreTelemetry)).reportRefresh({
                    request = a1,
                    source = u18,
                    durationMs = (os.clock() - u28_2) * 1000,
                    summary = v1,
                    count = v2,
                    failure = a2,
                })
            end

            return (u24(a1)):andThen(
                function(a1) -- Line: 107; upvalues: report (val); types: a1: userdata
                    report(a1, nil)
                    return a1
                end,
                function(a1) -- Line: 110; upvalues: report (val), classifyRequestFailure (upval), Promise (upval)
                    local v1 = if typeof(a1) ~= "table" then {} else a1
                    report(
                        nil,
                        classifyRequestFailure({
                            status = "failed",
                            errorCode = v1.responseCode,
                            error = v1.errorMessage,
                            response = v1.response,
                        })
                    )

                    return Promise.reject(a1)
                end
            )
        end
    else
        u24
    local u35 = createDataResolver(v1)

    if FFlagBuildExperienceUnreadMetrics then
        getAccountGeneration = u35.getAccountGeneration
    end

    local v2 = {supportsMultiGet = false, replaceItems = true, cache = createDataCache()}

    local function u42(a1_2)
        -- Line: 147
        -- upvalues: HttpClient (upval), a1 (val), Promise (upval)
        -- types: a1_2: string
        local page
        local u1 = {}
        local u2 = {}

        function page(a1_3)
            -- Line: 150
            -- upvalues: HttpClient (upval), a1 (upval), a1_2 (val), u1 (val), u2 (val), Promise (upval), page (val)
            -- types: a1_3: string?
            return (HttpClient.asPromise(
                (a1.unreadList({limit = 100, kind = a1_2, cursor = a1_3}))
            )):andThen(function(a1) -- Line: 155; upvalues: u1 (upval), u2 (upval), Promise (upval), page (upval)
                for i, j in a1.entries do
                    table.insert(u1, j)
                end

                local nextCursor = a1.nextCursor

                if nextCursor == nil then
                    return {entries = u1}
                end

                if u2[nextCursor] then
                    return Promise.reject("Unread list returned a repeated cursor")
                end

                u2[nextCursor] = true

                return page(nextCursor)
            end)
        end

        return page(nil)
    end

    local function u45(a1) -- Line: 171; types: a1: table
        return nil, #a1.entries
    end

    v2.fetchFn = if FFlagBuildExperienceUnreadMetrics then
        function(a1)
            -- Line: 74
            -- upvalues: getAccountGeneration (ref), u11 (ref), u6 (val), u3 (val), u9 (val), u45 (val), u42 (val)
            -- upvalues: classifyRequestFailure (upval), Promise (upval)
            -- types: a1: string
            local u5 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

            if u5 ~= u11 then
                u11 = u5
                table.clear(u6)
            end

            local u18 = u3[a1]

            if not u18 then
                u18 = if not u6[a1] then "First" else "Read"
            end

            u3[a1] = nil
            u6[a1] = true
            local u26 = u9[a1] or 0
            local u28 = os.clock()

            local function report(a1_2, a2)
                -- Line: 86
                -- upvalues: u9 (upval), a1 (val), u26 (val), getAccountGeneration (upval), u5 (val), u45 (upval)
                -- upvalues: u18 (val), u28 (val)
                -- types: a1_2: userdata?
                if (u9[a1] or 0) ~= u26 then
                    return
                end

                if getAccountGeneration ~= nil and (getAccountGeneration(false)) ~= u5 then
                    return
                end

                local v1 = nil
                local v2 = nil

                if a1_2 ~= nil then
                    local v3, v4 = u45(a1_2)
                    v1 = v3
                    v2 = v4
                end

                ;(require(script.Parent.unreadStoreTelemetry)).reportRefresh({
                    request = a1,
                    source = u18,
                    durationMs = (os.clock() - u28) * 1000,
                    summary = v1,
                    count = v2,
                    failure = a2,
                })
            end

            return (u42(a1)):andThen(
                function(a1) -- Line: 107; upvalues: report (val); types: a1: userdata
                    report(a1, nil)
                    return a1
                end,
                function(a1) -- Line: 110; upvalues: report (val), classifyRequestFailure (upval), Promise (upval)
                    local v1 = if typeof(a1) ~= "table" then {} else a1
                    report(
                        nil,
                        classifyRequestFailure({
                            status = "failed",
                            errorCode = v1.responseCode,
                            error = v1.errorMessage,
                            response = v1.response,
                        })
                    )

                    return Promise.reject(a1)
                end
            )
        end
    else
        u42
    local u62 = createDataResolver(v2)

    local function isListed(a1, a2) -- Line: 176; upvalues: u62 (val); types: a2: string
        local v1 = u62.getCachedItem(a1).data(false)

        if v1 == nil then
            return false
        end

        for i, j in v1.entries do
            if j.universeId == a2 then
                return true
            end
        end

        return false
    end

    return {
        getSummary = function() -- Line: 258; upvalues: u35 (val)
            return u35.getCachedItem("summary")
        end,
        refreshSummary = function(a1) -- Line: 261; upvalues: FFlagBuildExperienceUnreadMetrics (upval), u9 (val), u3 (val), u35 (val)
            if FFlagBuildExperienceUnreadMetrics then
                u9.summary = (u9.summary or 0) + 1
                local summary = u3.summary

                if summary == nil or summary == "Other" and a1 ~= nil then
                    u3.summary = a1 or "Other"
                end
            end

            return u35.refetchItem("summary")
        end,
        getAndFetchSummary = function() -- Line: 267; upvalues: u35 (val)
            return (u35.getAndFetchItem("summary"))
        end,
        getAccountGeneration = u35.getAccountGeneration,
        getCategory = function(a1) -- Line: 272; upvalues: u62 (val)
            return u62.getCachedItem(a1)
        end,
        refreshCategory = function(a1, a2)
            -- Line: 275
            -- upvalues: FFlagBuildExperienceUnreadMetrics (upval), u9 (val), u3 (val), u62 (val)
            if FFlagBuildExperienceUnreadMetrics then
                u9[a1] = (u9[a1] or 0) + 1
                local v1 = u3[a1]

                if v1 == nil or v1 == "Other" and a2 ~= nil then
                    u3[a1] = a2 or "Other"
                end
            end

            return u62.refetchItem(a1)
        end,
        acknowledge = function(a1_2)
            -- Line: 189
            -- upvalues: u62 (val), FFlagBuildExperienceUnreadMetrics (upval)
            -- upvalues: FFlagBuildExperienceUnreadDotPolish (upval), u35 (val)
            -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), unreadGameDots (upval), a1 (val)
            -- upvalues: onTerminal (upval), u9 (val), u3 (val), classifyRequestFailure (upval)
            local event, state, trigger, u21, u59, v1, v2
            local kind = a1_2.kind
            local universeId = a1_2.universeId
            local v3 = u62.getCachedItem(kind).data(false)

            if v3 ~= nil then
                for i, j in v3.entries do
                    if j.universeId == universeId then
                        u21 = true
                        event = if not FFlagBuildExperienceUnreadMetrics then nil else a1_2.event
                        trigger = if not FFlagBuildExperienceUnreadMetrics then
                            nil
                        else
                            if not FFlagBuildExperienceUnreadDotPolish then nil else a1_2.trigger

                        if a1_2.event ~= nil then
                            v3 = u35.getCachedItem("summary").data(false)

                            if not FFlagBuildExperienceSuggestedContentRating
                                or v3 ~= nil and not unreadGameDots.hasReasons(v3) then
                                a1_2 = {kind = a1_2.kind, universeId = a1_2.universeId}
                            end
                        end

                        u59 = a1.unreadAck(a1_2)
                        v1 = onTerminal
                        state = u59.state
                        v2 = if not FFlagBuildExperienceUnreadMetrics then
                            nil
                        else
                            function()
                                -- Line: 242
                                -- upvalues: a1_2 (ref), event (val), trigger (val), classifyRequestFailure (upval)
                                -- upvalues: u59 (val)
                                (require(script.Parent.unreadStoreTelemetry)).reportAck({
                                    result = "Failed",
                                    kind = a1_2.kind,
                                    universeId = a1_2.universeId,
                                    event = event,
                                    trigger = trigger,
                                    failure = classifyRequestFailure(u59.state(false)),
                                })
                            end

                        v1(
                            state,
                            function(a1)
                                -- Line: 217
                                -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), u21 (val)
                                -- upvalues: FFlagBuildExperienceUnreadMetrics (upval), a1_2 (ref), u9 (upval)
                                -- upvalues: u3 (upval), u62 (upval), u35 (upval), event (val), trigger (val)
                                local kind, summary, v1

                                if a1.cleared then
                                    if FFlagBuildExperienceUnreadMetrics then
                                        kind = a1_2.kind
                                        u9[kind] = (u9[kind] or 0) + 1
                                        v1 = u3[kind]

                                        if v1 == nil or v1 == "Other" then
                                            u3[kind] = "Ack"
                                        end

                                        u9.summary = (u9.summary or 0) + 1
                                        summary = u3.summary

                                        if summary == nil or summary == "Other" then
                                            u3.summary = "Ack"
                                        end
                                    end

                                    u62.refetchItem(a1_2.kind)
                                    u35.refetchItem("summary")
                                elseif not FFlagBuildExperienceSuggestedContentRating then
                                    if u21 then
                                        if FFlagBuildExperienceUnreadMetrics then
                                            kind = a1_2.kind
                                            u9[kind] = (u9[kind] or 0) + 1
                                            v1 = u3[kind]

                                            if v1 == nil or v1 == "Other" then
                                                u3[kind] = "Ack"
                                            end

                                            u9.summary = (u9.summary or 0) + 1
                                            summary = u3.summary

                                            if summary == nil or summary == "Other" then
                                                u3.summary = "Ack"
                                            end
                                        end

                                        u62.refetchItem(a1_2.kind)
                                        u35.refetchItem("summary")
                                    end
                                elseif a1.stillUnread == true or u21 then
                                    if FFlagBuildExperienceUnreadMetrics then
                                        kind = a1_2.kind
                                        u9[kind] = (u9[kind] or 0) + 1
                                        v1 = u3[kind]

                                        if v1 == nil or v1 == "Other" then
                                            u3[kind] = "Ack"
                                        end

                                        u9.summary = (u9.summary or 0) + 1
                                        summary = u3.summary

                                        if summary == nil or summary == "Other" then
                                            u3.summary = "Ack"
                                        end
                                    end

                                    u62.refetchItem(a1_2.kind)
                                    u35.refetchItem("summary")
                                end

                                if FFlagBuildExperienceUnreadMetrics then
                                    if a1.cleared or a1.stillUnread == true then
                                        require(script.Parent.unreadStoreTelemetry).reportAck({
                                            kind = a1_2.kind,
                                            universeId = a1_2.universeId,
                                            event = event,
                                            trigger = trigger,
                                            result = if a1.stillUnread ~= true then "Cleared" else "StillUnread",
                                        })
                                    end
                                end
                            end,
                            v2
                        )

                        return u59
                    end
                end
            end

            u21 = false
            event = if not FFlagBuildExperienceUnreadMetrics then nil else a1_2.event
            trigger = if not FFlagBuildExperienceUnreadMetrics then
                nil
            else
                if not FFlagBuildExperienceUnreadDotPolish then nil else a1_2.trigger

            if a1_2.event ~= nil then
                v3 = u35.getCachedItem("summary").data(false)

                if not FFlagBuildExperienceSuggestedContentRating
                    or v3 ~= nil and not unreadGameDots.hasReasons(v3) then
                    a1_2 = {kind = a1_2.kind, universeId = a1_2.universeId}
                end
            end

            u59 = a1.unreadAck(a1_2)
            v1 = onTerminal
            state = u59.state
            v2 = if not FFlagBuildExperienceUnreadMetrics then
                nil
            else
                function()
                    -- Line: 242
                    -- upvalues: a1_2 (ref), event (val), trigger (val), classifyRequestFailure (upval), u59 (val)
                    (require(script.Parent.unreadStoreTelemetry)).reportAck({
                        result = "Failed",
                        kind = a1_2.kind,
                        universeId = a1_2.universeId,
                        event = event,
                        trigger = trigger,
                        failure = classifyRequestFailure(u59.state(false)),
                    })
                end

            v1(
                state,
                function(a1)
                    -- Line: 217
                    -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), u21 (val)
                    -- upvalues: FFlagBuildExperienceUnreadMetrics (upval), a1_2 (ref), u9 (upval), u3 (upval)
                    -- upvalues: u62 (upval), u35 (upval), event (val), trigger (val)
                    local kind, summary, v1

                    if a1.cleared then
                        if FFlagBuildExperienceUnreadMetrics then
                            kind = a1_2.kind
                            u9[kind] = (u9[kind] or 0) + 1
                            v1 = u3[kind]

                            if v1 == nil or v1 == "Other" then
                                u3[kind] = "Ack"
                            end

                            u9.summary = (u9.summary or 0) + 1
                            summary = u3.summary

                            if summary == nil or summary == "Other" then
                                u3.summary = "Ack"
                            end
                        end

                        u62.refetchItem(a1_2.kind)
                        u35.refetchItem("summary")
                    elseif not FFlagBuildExperienceSuggestedContentRating then
                        if u21 then
                            if FFlagBuildExperienceUnreadMetrics then
                                kind = a1_2.kind
                                u9[kind] = (u9[kind] or 0) + 1
                                v1 = u3[kind]

                                if v1 == nil or v1 == "Other" then
                                    u3[kind] = "Ack"
                                end

                                u9.summary = (u9.summary or 0) + 1
                                summary = u3.summary

                                if summary == nil or summary == "Other" then
                                    u3.summary = "Ack"
                                end
                            end

                            u62.refetchItem(a1_2.kind)
                            u35.refetchItem("summary")
                        end
                    elseif a1.stillUnread == true or u21 then
                        if FFlagBuildExperienceUnreadMetrics then
                            kind = a1_2.kind
                            u9[kind] = (u9[kind] or 0) + 1
                            v1 = u3[kind]

                            if v1 == nil or v1 == "Other" then
                                u3[kind] = "Ack"
                            end

                            u9.summary = (u9.summary or 0) + 1
                            summary = u3.summary

                            if summary == nil or summary == "Other" then
                                u3.summary = "Ack"
                            end
                        end

                        u62.refetchItem(a1_2.kind)
                        u35.refetchItem("summary")
                    end

                    if FFlagBuildExperienceUnreadMetrics then
                        if a1.cleared or a1.stillUnread == true then
                            require(script.Parent.unreadStoreTelemetry).reportAck({
                                kind = a1_2.kind,
                                universeId = a1_2.universeId,
                                event = event,
                                trigger = trigger,
                                result = if a1.stillUnread ~= true then "Cleared" else "StillUnread",
                            })
                        end
                    end
                end,
                v2
            )

            return u59
        end,
        dispose = function() -- Line: 282; upvalues: u35 (val), u62 (val)
            u35.dispose()
            u62.dispose()
        end,
    }
end