-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.RoCaptcha.RoCaptchaTrace
-- Decompile time: 12.67 ms

local HttpService = game:GetService("HttpService")
local FFlagRoCaptchaTrace = require(script.Parent.FFlagRoCaptchaTrace)
local u10 = {chunk = true, summary = true}

local function defaultIsPlayer(a1) -- Line: 73
    local v1 = false

    if typeof(a1) == "Instance" then
        v1 = a1:IsA("Player")
    end

    return v1
end

local function defaultGetUserId(a1) -- Line: 77; types: a1: userdata
    return a1.UserId
end

local function defaultGenerateGuid() -- Line: 81; upvalues: HttpService (val)
    return HttpService:GenerateGUID(false)
end

local function defaultWarn(a1) -- Line: 85; types: a1: string
    warn(a1)
end

local function isSuccess(a1) -- Line: 89; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 >= 200 then
            v1 = a1 < 300
        end
    end

    return v1
end

local function isRetryable(a1) -- Line: 94; types: a1: number?
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= 429 then
            v1 = a1 >= 500
        end
    end

    return v1
end

local function describeFailure(a1, a2) -- Line: 98; types: a1: number?, a2: boolean
    if a2 then
        return "timeout"
    end

    if a1 then
        return string.format("HTTP %d", a1)
    end

    return "no response"
end

local function isInteger(a1) -- Line: 107
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 > (-1 / 0) then
            v1 = false

            if a1 < (1 / 0) then
                v1 = a1 % 1 == 0
            end
        end
    end

    return v1
end

local function validateChunk(a1) -- Line: 111; upvalues: u10 (val)
    if type(a1) ~= "table" then
        return nil, "bad_chunk"
    end

    local kind = a1.kind

    if type(kind) == "string" and u10[kind] then
        local index = a1.index

        if type(index) == "number" then
            local v1 = false

            if type(index) == "number" then
                v1 = false

                if index > (-1 / 0) then
                    v1 = false

                    if index < (1 / 0) then
                        v1 = index % 1 == 0
                    end
                end
            end

            if v1 and not (index < 0) and not (index > 40) then
                local format = a1.format

                if type(format) == "string" and format ~= "" then
                    local version = a1.version

                    if type(version) == "number" then
                        local v2 = false

                        if type(version) == "number" then
                            v2 = false

                            if version > (-1 / 0) then
                                v2 = false

                                if version < (1 / 0) then
                                    v2 = version % 1 == 0
                                end
                            end
                        end

                        if v2 then
                            local payload = a1.payload

                            if type(payload) == "string" and payload ~= "" then
                                if #payload > 16384 then
                                    return nil, "too_large"
                                end

                                if utf8.len(payload) == nil then
                                    return nil, "bad_chunk"
                                end

                                return {
                                    kind = kind,
                                    index = index,
                                    format = format,
                                    version = version,
                                    payload = payload,
                                }, nil
                            end

                            return nil, "bad_chunk"
                        end
                    end

                    return nil, "bad_chunk"
                end

                return nil, "bad_chunk"
            end
        end

        return nil, "bad_chunk"
    end

    return nil, "bad_chunk"
end

return {
    mount = function(a1)
        -- Line: 162
        -- upvalues: FFlagRoCaptchaTrace (val), defaultGenerateGuid (val), defaultWarn (val), defaultIsPlayer (val)
        -- upvalues: defaultGetUserId (val), validateChunk (val), HttpService (val)
        -- types: a1: table
        if not FFlagRoCaptchaTrace then
            return nil
        end

        local generateGuid = a1.generateGuid

        if not generateGuid then
            generateGuid = defaultGenerateGuid
        end

        local delay = a1.delay

        if not delay then
            delay = task.delay
        end

        local cancel = a1.cancel

        if not cancel then
            cancel = task.cancel
        end

        local wait = a1.wait

        if not wait then
            wait = task.wait
        end

        local warn_2 = a1.warn

        if not warn_2 then
            warn_2 = defaultWarn
        end

        local isPlayer = a1.isPlayer

        if not isPlayer then
            isPlayer = defaultIsPlayer
        end

        local getUserId = a1.getUserId

        if not getUserId then
            getUserId = defaultGetUserId
        end

        local u23 = {}
        local u24 = 0

        local function hold(a1) -- Line: 180; upvalues: u24 (ref); types: a1: table
            a1.holds = a1.holds + 1
            u24 = u24 + 1
        end

        local function release(a1) -- Line: 185; upvalues: u24 (ref); types: a1: table
            a1.holds = a1.holds - 1
            u24 = u24 - 1
        end

        local function sleep(a1) -- Line: 190; upvalues: delay (val); types: a1: number
            local u2 = coroutine.running()
            delay(
                a1,
                function() -- Line: 192; upvalues: u2 (val)
                    task.spawn(u2)
                end
            )

            coroutine.yield()
        end

        local function postOnce(a1_2, a2)
            -- Line: 199
            -- upvalues: u24 (ref), a1 (val), delay (val), cancel (val)
            -- types: a1_2: table, a2: string
            local u2 = false
            local u3 = nil
            local u4 = false
            local u6 = coroutine.running()

            local function finish(a1, a2)
                -- Line: 205
                -- upvalues: u2 (ref), u3 (ref), u4 (ref), u6 (val)
                -- types: a1: number?, a2: boolean
                if u2 then
                    return
                end

                u2 = true
                u3 = a1
                u4 = a2

                if coroutine.status(u6) == "suspended" then
                    task.spawn(u6)
                end
            end

            a1_2.holds = a1_2.holds + 1
            u24 = u24 + 1

            task.spawn(function()
                -- Line: 219
                -- upvalues: a1 (upval), a2 (val), a1_2 (val), u24 (upval), u2 (ref), u3 (ref), u4 (ref), u6 (val)
                local success, err = pcall(a1.postTrace, a1.traceUrl, a2)
                a1_2.holds = a1_2.holds - 1
                u24 = u24 - 1

                if u2 then
                    return
                end

                u2 = true
                u3 = if not success then nil else err
                u4 = false

                if coroutine.status(u6) == "suspended" then
                    task.spawn(u6)
                end
            end)

            if not u2 then
                local v1 = delay(
                    10,
                    function() -- Line: 226; upvalues: u2 (ref), u3 (ref), u4 (ref), u6 (val)
                        if u2 then
                            return
                        end

                        u2 = true
                        u3 = nil
                        u4 = true

                        if coroutine.status(u6) == "suspended" then
                            task.spawn(u6)
                        end
                    end
                )
                coroutine.yield()

                if v1 and coroutine.status(v1) == "suspended" then
                    cancel(v1)
                end
            end

            return u3, u4
        end

        a1.bindToClose(function() -- Line: 344; upvalues: u24 (ref), wait (val)
            while u24 > 0 do
                wait()
            end
        end)

        local BindableFunction = Instance.new("BindableFunction")
        BindableFunction.Name = "RoCaptchaTrace"

        function BindableFunction.OnInvoke(a1_2, a2)
            -- Line: 266
            -- upvalues: isPlayer (val), u23 (val), validateChunk (upval), HttpService (upval), a1 (val), u24 (ref)
            -- upvalues: postOnce (val), delay (val), warn_2 (val)
            if not isPlayer(a1_2) then
                return {ok = false, reason = "no_session"}
            end

            local v1 = u23[a1_2]

            if not v1 then
                return {ok = false, reason = "no_session"}
            end

            local v2, v3 = validateChunk(a2)

            if not v2 then
                return {ok = false, reason = v3}
            end

            if 0 < v1.holds then
                return {ok = false, reason = "busy"}
            end

            if not (41 <= v1.uploadCount) and not (82 <= v1.attemptCount) then
                local v4, v5, v6
                local v7 = #v2.payload
                local v8 = HttpService
                local v9 = {
                    challengeId = v1.challengeId,
                    userId = v1.userId,
                    recordingId = v1.recordingId,
                    jobId = a1.getJobId(),
                    placeId = a1.getPlaceId(),
                    kind = v2.kind,
                    index = v2.index,
                    format = v2.format,
                    version = v2.version,
                    payload = v2.payload,
                }
                v8 = v8:JSONEncode(v9)
                v1.holds = v1.holds + 1
                u24 = u24 + 1
                local v10 = 0
                local v11 = "http_error"

                while true do
                    v10 = v10 + 1
                    v1.attemptCount = v1.attemptCount + 1
                    v4, v5 = postOnce(v1, v8)
                    v9 = v4
                    v6 = v5
                    v4 = if not v1.ending then 2 else 1
                    v5 = false

                    if v9 ~= nil then
                        v5 = false

                        if v9 >= 200 then
                            v5 = v9 < 300
                        end
                    end

                    if not v5 then
                        v5 = true

                        if v9 ~= nil then
                            v5 = true

                            if v9 ~= 429 then
                                v5 = v9 >= 500
                            end
                        end

                        if v5 and not (v4 <= v10) then
                            if not (82 <= v1.attemptCount) then
                                v5 = 2 + math.random() * 0.5
                                local u99 = coroutine.running()

                                delay(
                                    v5,
                                    function() -- Line: 192; upvalues: u99 (val)
                                        task.spawn(u99)
                                    end
                                )

                                coroutine.yield()

                                if not v1.ending then
                                    continue
                                end
                            else
                                v11 = "rate_limited"
                            end
                        end
                    end

                    v1.holds = v1.holds - 1
                    u24 = u24 - 1
                    v4 = false

                    if v9 ~= nil then
                        v4 = false

                        if v9 >= 200 then
                            v4 = v9 < 300
                        end
                    end

                    if v4 then
                        v1.uploadCount = v1.uploadCount + 1
                        return {ok = true}
                    end

                    warn_2((string.format("[RoCaptcha] trace failed: reason=%s last=%s attempts=%d bytes=%d", v11, if not v6 then if not v9 then "no response" else string.format("HTTP %d", v9) else "timeout", v10, v7)))

                    return {ok = false, reason = v11}
                end
            end

            return {ok = false, reason = "rate_limited"}
        end

        BindableFunction.Parent = a1.ServerStorage

        return {
            startSession = function(a1, a2)
                -- Line: 238
                -- upvalues: u23 (val), getUserId (val), generateGuid (val)
                -- types: a1: userdata, a2: string
                if u23[a1] ~= nil then
                    return
                end

                u23[a1] = {
                    uploadCount = 0,
                    attemptCount = 0,
                    holds = 0,
                    ending = false,
                    challengeId = a2,
                    userId = getUserId(a1),
                    recordingId = generateGuid(),
                }
            end,
            endSession = function(a1) -- Line: 253; upvalues: u23 (val), delay (val); types: a1: userdata
                local u2 = u23[a1]

                if u2 and not u2.ending then
                    u2.ending = true
                    delay(
                        30,
                        function() -- Line: 259; upvalues: u23 (upval), a1 (val), u2 (val)
                            if u23[a1] == u2 then
                                u23[a1] = nil
                            end
                        end
                    )
                end
            end,
        }
    end,
}