-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SentrySdk.SentrySdk.Client
-- Decompile time: 12.58 ms

local RobloxTransport = require(script.Parent.RobloxTransport)
local Version = require(script.Parent.Version)
local u17 = game:GetService("RunService"):IsStudio()

local function isBundled() -- Line: 8
    return type(_G.LUAUWEAVE_BUNDLED_FILE_PATH) == "string"
end

local function isTableEmpty(a1) -- Line: 13; types: a1: table
    return next(a1) == nil
end

local function parseJSON(a1, a2) -- Line: 18; types: a2: string
    if type(a2) ~= "string" then
        return nil, "Input is not a string"
    end

    local success, err = pcall(function() -- Line: 23; upvalues: a1 (val), a2 (val)
        return a1:JSONDecode(a2)
    end)

    if success then
        return err, nil
    end

    return nil, (tostring(err))
end

local function createCallbackWithEventId(a1, a2) -- Line: 35; types: a2: function?
    if not a2 then
        return nil
    end

    return function(a1_2, a2_2) -- Line: 46; upvalues: a1 (val), a2 (val); types: a1_2: boolean, a2_2: table?
        local id = nil
        local v1 = nil

        if not a1_2 or not a2_2 then
            if a2_2 then
                v1 = a2_2
            end
        elseif a2_2.body then
            if type(a2_2.body) == "table" and a2_2.body.Body then
                local v2
                local u10 = a1
                local Body = a2_2.body.Body

                if type(Body) == "string" then
                    local success, err = pcall(function() -- Line: 23; upvalues: u10 (val), Body (val)
                        return u10:JSONDecode(Body)
                    end)

                    if not success then
                        v2 = nil
                        tostring(err)
                    else
                        v2 = err
                    end
                else
                    v2 = nil
                end

                if v2 and v2.id then
                    id = v2.id
                end
            end

            v1 = a2_2
        elseif a2_2 then
            v1 = a2_2
        end

        a2(a1_2, v1, id)
    end
end

local u22 = {}
u22.__index = u22

function u22.new(a1, a2, a3) -- Line: 152; upvalues: RobloxTransport (val), u22 (val); types: a1: table, a2: table
    if not a2.dsn then
        error("DSN is required")
    end

    return (setmetatable(
        {
            transport = RobloxTransport:new(a2.dsn, a3),
            httpService = a3,
            tags = {},
            extra = {},
            breadcrumbs = {},
            config = a2,
        },
        u22
    ))
end

function u22._buildDebugMeta(a1) -- Line: 183
    local LUAUWEAVE_SENTRY_DEBUG_IDS = _G.LUAUWEAVE_SENTRY_DEBUG_IDS

    if type(LUAUWEAVE_SENTRY_DEBUG_IDS) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, j in LUAUWEAVE_SENTRY_DEBUG_IDS do
        table.insert(
            v1,
            {type = "sourcemap", code_file = i, debug_id = j}
        )
    end

    if #v1 == 0 then
        return nil
    end

    return {images = v1}
end

function u22.capture_message(a1, a2, a3, a4, a5)
    -- Line: 209
    -- upvalues: Version (val)
    -- types: a1: table, a2: string, a3: string?, a4: function?, a5: table?
    local v1 = {
        platform = "roblox",
        server_name = "roblox-server",
        message = {message = a2},
        level = a3 or "info",
        timestamp = os.time(),
        environment = a1.config.environment or "production",
        release = a1.config.release or "unknown",
        sdk = {name = "sentry.lua", version = Version.SDK_VERSION},
        user = a1.user,
        tags = a1.tags,
        extra = if not (next(a1.extra) == nil) then a1.extra else nil,
        breadcrumbs = a5 or a1.breadcrumbs,
        contexts = {
            roblox = {
                version = Version.SDK_VERSION,
                place_id = tostring(game.PlaceId),
                job_id = game.JobId or "unknown",
            },
        },
    }
    local httpService = a1.httpService

    a1.transport:send(
        v1,
        if a4 then
            function(a1, a2) -- Line: 46; upvalues: httpService (val), a4 (val); types: a1: boolean, a2: table?
                local id = nil
                local v1 = nil

                if not a1 or not a2 then
                    if a2 then
                        v1 = a2
                    end
                elseif a2.body then
                    if type(a2.body) == "table" and a2.body.Body then
                        local v2
                        local u10 = httpService
                        local Body = a2.body.Body

                        if type(Body) == "string" then
                            local success, err = pcall(function() -- Line: 23; upvalues: u10 (val), Body (val)
                                return u10:JSONDecode(Body)
                            end)

                            if not success then
                                v2 = nil
                                tostring(err)
                            else
                                v2 = err
                            end
                        else
                            v2 = nil
                        end

                        if v2 and v2.id then
                            id = v2.id
                        end
                    end

                    v1 = a2
                elseif a2 then
                    v1 = a2
                end

                a4(a1, v1, id)
            end
        else
            nil
    )
end

function u22.capture_exception(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 253
    -- upvalues: Version (val), u17 (val)
    -- types: a1: table, a2: table, a3: string?, a4: table?, a6: function?, a7: table?, a8: number?, a9: table?
    local v1 = {
        roblox = {
            version = Version.SDK_VERSION,
            place_id = tostring(game.PlaceId),
            job_id = game.JobId or "unknown",
        },
    }

    if a4 then
        for k, v in pairs(a4) do
            v1[k] = v
        end
    end

    local v2 = {type = a2.type or "RobloxError"}
    local message = a2.message or tostring(a2)
    v2.value = message

    if a2.stacktrace and a2.stacktrace.frames and #a2.stacktrace.frames > 0 then
        v2.stacktrace = a2.stacktrace

        if type(_G.LUAUWEAVE_BUNDLED_FILE_PATH) == "string" then
            for i, j in a2.stacktrace.frames do
                j.platform = "javascript"
            end
        end
    end

    local v3 = {values = {v2}}

    if u17 then
        print("🔍 Exception structure:", v3)
    end

    local v4 = {platform = "roblox", server_name = "roblox-server", exception = v3, level = a3 or "error"}
    v4.timestamp = a8 or os.time()
    v4.environment = a1.config.environment or "production"
    v4.release = a1.config.release or "unknown"
    v4.sdk = {name = "sentry.lua", version = Version.SDK_VERSION}
    v4.user = a1.user
    v4.tags = a1.tags
    v4.extra = if not (next(a1.extra) == nil) then a1.extra else nil
    v4.breadcrumbs = a7 or a1.breadcrumbs
    v4.contexts = v1

    if a9 then
        v4.tags = table.clone(a1.tags)

        for k2, n in a9 do
            v4.tags[k2] = n
        end
    end

    if a5 then
        v4.threads = a5
    end

    v4.debug_meta = a1:_buildDebugMeta()
    local httpService = a1.httpService

    a1.transport:send(
        v4,
        if a6 then
            function(a1, a2) -- Line: 46; upvalues: httpService (val), a6 (val); types: a1: boolean, a2: table?
                local id = nil
                local v1 = nil

                if not a1 or not a2 then
                    if a2 then
                        v1 = a2
                    end
                elseif a2.body then
                    if type(a2.body) == "table" and a2.body.Body then
                        local v2
                        local u10 = httpService
                        local Body = a2.body.Body

                        if type(Body) == "string" then
                            local success, err = pcall(function() -- Line: 23; upvalues: u10 (val), Body (val)
                                return u10:JSONDecode(Body)
                            end)

                            if not success then
                                v2 = nil
                                tostring(err)
                            else
                                v2 = err
                            end
                        else
                            v2 = nil
                        end

                        if v2 and v2.id then
                            id = v2.id
                        end
                    end

                    v1 = a2
                elseif a2 then
                    v1 = a2
                end

                a6(a1, v1, id)
            end
        else
            nil
    )
end

function u22.send_event_with_attachments(a1, a2, a3, a4)
    -- Line: 354
    -- types: a1: table, a2: string, a3: table, a4: function?
    if a2 and #a3 ~= 0 then
        local httpService = a1.httpService
        a1.transport:send_attachments(
            a2,
            a3,
            if a4 then
                function(a1, a2) -- Line: 46; upvalues: httpService (val), a4 (val); types: a1: boolean, a2: table?
                    local id = nil
                    local v1 = nil

                    if not a1 or not a2 then
                        if a2 then
                            v1 = a2
                        end
                    elseif a2.body then
                        if type(a2.body) == "table" and a2.body.Body then
                            local v2
                            local u10 = httpService
                            local Body = a2.body.Body

                            if type(Body) == "string" then
                                local success, err = pcall(function() -- Line: 23; upvalues: u10 (val), Body (val)
                                    return u10:JSONDecode(Body)
                                end)

                                if not success then
                                    v2 = nil
                                    tostring(err)
                                else
                                    v2 = err
                                end
                            else
                                v2 = nil
                            end

                            if v2 and v2.id then
                                id = v2.id
                            end
                        end

                        v1 = a2
                    elseif a2 then
                        v1 = a2
                    end

                    a4(a1, v1, id)
                end
            else
                nil
        )

        return
    end

    if a4 then
        a4(
            false,
            {error = "eventId and attachments are required"},
            nil
        )
    end
end

function u22.set_user(a1, a2) -- Line: 376
    a1.user = a2
end

function u22.set_tag(a1, a2, a3) -- Line: 381; types: a1: table, a2: string
    a1.tags[a2] = (tostring(a3))
end

function u22.set_extra(a1, a2, a3) -- Line: 386; types: a1: table, a2: string
    a1.extra[a2] = a3
end

function u22.add_breadcrumb(a1, a2) -- Line: 391
    a2.timestamp = os.time()
    table.insert(a1.breadcrumbs, a2)

    if #a1.breadcrumbs > 50 then
        table.remove(a1.breadcrumbs, 1)
    end
end

return u22