-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.createManageDevProductNetwork
-- Decompile time: 15.89 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.HttpClient)

local CreatorApiHttp = require(Parent.DataHydration.CreatorApiHttp)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceMonetizationNativeUI_2 = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local u21 = FFlagBuildExperienceManageDevProduct or FFlagBuildExperienceMonetizationNativeUI_2

local function getHeader(a1, a2) -- Line: 21; types: a1: table?, a2: string
    if a1 == nil then
        return nil
    end

    for i, j in a1 do
        if (string.lower(i)) == string.lower(a2) then
            return j
        end
    end

    return nil
end

local function getCsrfToken(a1) -- Line: 33; upvalues: getHeader (val)
    return (getHeader(a1.headers, "x-csrf-token"))
end

local function withoutQuery(a1) -- Line: 37; types: a1: string
    return string.match(a1, "^[^?]+") or a1
end

local function getRequestId(a1) -- Line: 41; upvalues: getHeader (val)
    return getHeader(a1.headers, "x-request-id") or getHeader(a1.headers, "x-correlation-id")
end

local function getResponseCode(a1) -- Line: 45
    if typeof(a1) == "table" then
        return a1.statusCode
    end

    return tonumber((string.match(a1, "status:%s*(%d%d%d)")))
        or tonumber((string.match(a1, "HTTP%s+(%d%d%d)")))
end

local function classifyStartFailure(a1) -- Line: 52
    local v1 = string.lower((tostring(a1)))

    if string.find(v1, "x-api-key", 1, true) then
        return "missing-open-cloud-api-key"
    end

    if string.find(v1, "accept", 1, true) and string.find(v1, "header", 1, true) then
        return "restricted-accept-header"
    end

    return "request-start-failure"
end

local function emit(a1, a2, a3) -- Line: 63; upvalues: u21 (val); types: a1: table?, a2: string, a3: boolean?
    local log = if a1 == nil then nil else a1.log

    if log ~= nil then
        pcall(log, a2)
        return
    end

    if u21 and a3 then
        warn(a2)
    end
end

local function reportRequestStart(a1, a2, a3) -- Line: 72; upvalues: getHeader (val); types: a1: table?, a3: number
    local log
    local label = if a1 == nil then
        "DeveloperProduct"
    else
        if a1.label == nil then "DeveloperProduct" else a1.label
    local method = a2.method
    local url = a2.url
    local v1 = ("[%*] request transport=RequestInternal method=%* url=%* contentType=%* retryCount=%*"):format(label, method, string.match(url, "^[^?]+") or url, getHeader(a2.headers, "content-type") or "<none>", a3)

    if (if a1 == nil then nil else a1.log) == nil then
        return
    end

    pcall(log, v1)
end

local function reportResponse(a1, a2, a3, a4, a5, a6)
    -- Line: 81
    -- upvalues: getHeader (val), u21 (val)
    -- types: a1: table?, a3: number, a4: boolean, a6: boolean
    local label = if a1 == nil then
        "DeveloperProduct"
    else
        if a1.label == nil then "DeveloperProduct" else a1.label
    local statusCode = if typeof(a5) ~= "table" then
        tonumber((string.match(a5, "status:%s*(%d%d%d)")))
            or tonumber((string.match(a5, "HTTP%s+(%d%d%d)")))
    else
        a5.statusCode
    local method = a2.method
    local url = a2.url
    local v1 = tostring(statusCode)
    local v2 = tostring(if typeof(a5) ~= "table" then false else getHeader(a5.headers, "x-csrf-token") ~= nil)
    local v3 = tostring(a6)
    local v4 = tostring(a4)
    local v5 = ("[%*] response transport=RequestInternal method=%* url=%* responseCode=%* requestId=%* csrfTokenPresent=%* retryCount=%* willRetry=%* transportSuccess=%*"):format(label, method, string.match(url, "^[^?]+") or url, v1, (if typeof(a5) ~= "table" then nil else getHeader(a5.headers, "x-request-id") or getHeader(a5.headers, "x-correlation-id")) or "none", v2, a3, v3, v4)
    local v6 = not a4

    if not v6 then
        v6 = true

        if statusCode ~= nil then
            v6 = statusCode >= 400
        end
    end

    local log = if a1 == nil then nil else a1.log

    if log ~= nil then
        pcall(log, v5)
        return
    end

    if u21 and v6 then
        warn(v5)
    end
end

local function reportStartFailure(a1, a2, a3, a4)
    -- Line: 106
    -- upvalues: classifyStartFailure (val), u21 (val)
    -- types: a1: table?, a3: number
    local label = if a1 == nil then
        "DeveloperProduct"
    else
        if a1.label == nil then "DeveloperProduct" else a1.label
    local method = a2.method
    local url = a2.url
    local v1 = classifyStartFailure(a4)
    local v2 = ("[%*] request transport=RequestInternal method=%* url=%* retryCount=%* startFailure=%*"):format(label, method, string.match(url, "^[^?]+") or url, a3, v1)
    local log = if a1 == nil then nil else a1.log

    if log ~= nil then
        pcall(log, v2)
        return
    end

    if u21 then
        warn(v2)
    end
end

local function withCsrfRetry(a1, a2)
    -- Line: 122
    -- upvalues: getHeader (val), reportResponse (val), classifyStartFailure (val), u21 (val)
    -- types: a2: table?
    return {
        request = function(a1_2, a2_2)
            -- Line: 124
            -- upvalues: a2 (val), getHeader (upval), a1 (val), reportResponse (upval), classifyStartFailure (upval)
            -- upvalues: u21 (upval)
            -- types: a2_2: function
            local startAttempt
            local u2 = false
            local u3 = {}

            function startAttempt(a1_2, a2_3)
                -- Line: 131
                -- upvalues: a2 (upval), getHeader (upval), a1 (upval), u2 (ref), reportResponse (upval)
                -- upvalues: startAttempt (val), a2_2 (val), classifyStartFailure (upval), u21 (upval), u3 (val)
                -- types: a2_3: number
                local v1 = a2
                local label = if v1 == nil then
                    "DeveloperProduct"
                else
                    if v1.label == nil then "DeveloperProduct" else v1.label
                local method = a1_2.method
                local url = a1_2.url
                local v2 = ("[%*] request transport=RequestInternal method=%* url=%* contentType=%* retryCount=%*"):format(label, method, string.match(url, "^[^?]+") or url, getHeader(a1_2.headers, "content-type") or "<none>", a2_3)
                local log = if v1 == nil then nil else v1.log

                if log ~= nil then
                    pcall(log, v2)
                end

                local u40 = false
                local success_2, err = pcall(
                    a1.request,
                    a1_2,
                    function(a1, a2_4)
                        -- Line: 134
                        -- upvalues: u40 (ref), u2 (upval), a2_3 (val), getHeader (upval), reportResponse (upval)
                        -- upvalues: a2 (upval), a1_2 (val), startAttempt (upval), a2_2 (upval)
                        local v1
                        u40 = true

                        if u2 then
                            return
                        end

                        local v2 = if not a1 then
                            nil
                        else
                            if typeof(a2_4) ~= "table" then
                                nil
                            else
                                if a2_3 ~= 0 then nil else getHeader(a2_4.headers, "x-csrf-token")

                        if not a1 or typeof(a2_4) ~= "table" then
                            v1 = false
                        else
                            v1 = false

                            if a2_4.statusCode == 403 then
                                v1 = v2 ~= nil
                            end
                        end

                        reportResponse(a2, a1_2, a2_3, a1, a2_4, v1)

                        if not v1 then
                            a2_2(a1, a2_4)
                            return
                        end

                        local v3 = {}

                        if a1_2.headers ~= nil then
                            for i, j in a1_2.headers do
                                v3[i] = j
                            end
                        end

                        v3["x-csrf-token"] = v2
                        startAttempt(
                            {
                                url = a1_2.url,
                                method = a1_2.method,
                                headers = v3,
                                body = a1_2.body,
                                onMessage = a1_2.onMessage,
                                priority = a1_2.priority,
                            },
                            a2_3 + 1
                        )
                    end
                )

                if not success_2 then
                    if not u40 then
                        v2 = a2
                        local label_2 = if v2 == nil then
                            "DeveloperProduct"
                        else
                            if v2.label == nil then "DeveloperProduct" else v2.label
                        local method_2 = a1_2.method
                        local url_2 = a1_2.url
                        local v3 = classifyStartFailure(err)
                        local v4 = ("[%*] request transport=RequestInternal method=%* url=%* retryCount=%* startFailure=%*"):format(label_2, method_2, string.match(url_2, "^[^?]+") or url_2, a2_3, v3)
                        local log_2 = if v2 == nil then nil else v2.log

                        if log_2 ~= nil then
                            pcall(log_2, v4)
                        elseif u21 then
                            warn(v4)
                        end
                    end

                    error(err, 0)
                end

                table.insert(u3, err)
            end

            startAttempt(a1_2, 0)

            return function() -- Line: 184; upvalues: u2 (ref), u3 (val)
                if u2 then
                    return
                end

                u2 = true

                for i, j in u3 do
                    j()
                end
            end
        end,
    }
end

return function(a1, a2)
    -- Line: 197
    -- upvalues: CreatorApiHttp (val), getHeader (val), reportResponse (val), classifyStartFailure (val), u21 (val)
    -- types: a2: table?
    local u5 = CreatorApiHttp.withoutRestrictedAcceptHeader(a1)
    return {
        request = function(a1, a2_2)
            -- Line: 124
            -- upvalues: a2 (val), getHeader (upval), u5 (val), reportResponse (upval), classifyStartFailure (upval)
            -- upvalues: u21 (upval)
            -- types: a2_2: function
            local startAttempt
            local u2 = false
            local u3 = {}

            function startAttempt(a1, a2_3)
                -- Line: 131
                -- upvalues: a2 (upval), getHeader (upval), u5 (upval), u2 (ref), reportResponse (upval)
                -- upvalues: startAttempt (val), a2_2 (val), classifyStartFailure (upval), u21 (upval), u3 (val)
                -- types: a2_3: number
                local v1 = a2
                local label = if v1 == nil then
                    "DeveloperProduct"
                else
                    if v1.label == nil then "DeveloperProduct" else v1.label
                local method = a1.method
                local url = a1.url
                local v2 = ("[%*] request transport=RequestInternal method=%* url=%* contentType=%* retryCount=%*"):format(label, method, string.match(url, "^[^?]+") or url, getHeader(a1.headers, "content-type") or "<none>", a2_3)
                local log = if v1 == nil then nil else v1.log

                if log ~= nil then
                    pcall(log, v2)
                end

                local u40 = false
                local success_2, err = pcall(
                    u5.request,
                    a1,
                    function(a1_2, a2_4)
                        -- Line: 134
                        -- upvalues: u40 (ref), u2 (upval), a2_3 (val), getHeader (upval), reportResponse (upval)
                        -- upvalues: a2 (upval), a1 (val), startAttempt (upval), a2_2 (upval)
                        local v1
                        u40 = true

                        if u2 then
                            return
                        end

                        local v2 = if not a1_2 then
                            nil
                        else
                            if typeof(a2_4) ~= "table" then
                                nil
                            else
                                if a2_3 ~= 0 then nil else getHeader(a2_4.headers, "x-csrf-token")

                        if not a1_2 or typeof(a2_4) ~= "table" then
                            v1 = false
                        else
                            v1 = false

                            if a2_4.statusCode == 403 then
                                v1 = v2 ~= nil
                            end
                        end

                        reportResponse(a2, a1, a2_3, a1_2, a2_4, v1)

                        if not v1 then
                            a2_2(a1_2, a2_4)
                            return
                        end

                        local v3 = {}

                        if a1.headers ~= nil then
                            for i, j in a1.headers do
                                v3[i] = j
                            end
                        end

                        v3["x-csrf-token"] = v2
                        startAttempt(
                            {
                                url = a1.url,
                                method = a1.method,
                                headers = v3,
                                body = a1.body,
                                onMessage = a1.onMessage,
                                priority = a1.priority,
                            },
                            a2_3 + 1
                        )
                    end
                )

                if not success_2 then
                    if not u40 then
                        v2 = a2
                        local label_2 = if v2 == nil then
                            "DeveloperProduct"
                        else
                            if v2.label == nil then "DeveloperProduct" else v2.label
                        local method_2 = a1.method
                        local url_2 = a1.url
                        local v3 = classifyStartFailure(err)
                        local v4 = ("[%*] request transport=RequestInternal method=%* url=%* retryCount=%* startFailure=%*"):format(label_2, method_2, string.match(url_2, "^[^?]+") or url_2, a2_3, v3)
                        local log_2 = if v2 == nil then nil else v2.log

                        if log_2 ~= nil then
                            pcall(log_2, v4)
                        elseif u21 then
                            warn(v4)
                        end
                    end

                    error(err, 0)
                end

                table.insert(u3, err)
            end

            startAttempt(a1, 0)

            return function() -- Line: 184; upvalues: u2 (ref), u3 (val)
                if u2 then
                    return
                end

                u2 = true

                for i, j in u3 do
                    j()
                end
            end
        end,
    }
end