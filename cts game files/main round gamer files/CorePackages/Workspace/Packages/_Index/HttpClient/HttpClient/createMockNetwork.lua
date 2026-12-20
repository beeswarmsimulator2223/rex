-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.createMockNetwork
-- Decompile time: 2.13 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.types)

local function noopCancel() -- Line: 12
end

local function normalizeResponse(a1) -- Line: 14; upvalues: HttpService (val)
    if typeof(a1) == "string" then
        return {statusCode = 200, responseBody = a1}
    end

    if typeof(a1) ~= "table" then
        return {statusCode = 200}
    end

    if a1.statusCode == nil then
        return {statusCode = 200, responseBody = HttpService:JSONEncode(a1)}
    end

    return a1
end

return function(a1) -- Line: 27; upvalues: HttpService (val), noopCancel (val), normalizeResponse (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local routes = u2.routes

    if not routes then
        routes = {}
    end

    return {
        request = function(a1, a2)
            -- Line: 31
            -- upvalues: routes (val), u2 (val), HttpService (upval), noopCancel (upval), normalizeResponse (upval)
            -- types: a2: function
            local respond = nil

            for i, j in routes do
                if string.find(a1.url, j.pattern, 1, true) then
                    respond = j.respond
                    break
                end
            end

            local v1 = respond or u2.fallback

            if v1 == nil then
                a2(
                    true,
                    {
                        statusCode = 404,
                        responseBody = HttpService:JSONEncode({code = 5, message = "createMockNetwork: no route matched " .. a1.url}),
                    }
                )
                return noopCancel
            end

            local success, err = pcall(v1, a1)

            if success then
                a2(true, (normalizeResponse(err)))
            else
                a2(false, (tostring(err)))
            end

            return noopCancel
        end,
    }
end