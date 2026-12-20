-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Testing.createFakeServer
-- Decompile time: 4.08 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.Http)

local Promise = require(Parent.Promise)
require(AppChat.AppChatData.Ports.createHttpPort)

local function decodeBody(a1) -- Line: 34; upvalues: HttpService (val)
    local postBody = if a1 == nil then nil else a1.postBody

    if type(postBody) ~= "string" then
        return postBody
    end

    local success, err = pcall(function() -- Line: 39; upvalues: HttpService (upval), postBody (val)
        return HttpService:JSONDecode(postBody)
    end)

    if success then
        return err
    end

    return postBody
end

return function() -- Line: 45; upvalues: HttpService (val), Promise (val)
    local u0 = {}
    local u1 = {}

    return {
        request = function(a1, a2, a3, a4)
            -- Line: 49
            -- upvalues: HttpService (upval), u1 (val), u0 (val), Promise (upval)
            -- types: a2: string, a3: string
            local v1, v2
            local v3 = {endpoint = a1, url = a2, method = a3}
            local postBody = if a4 == nil then nil else a4.postBody

            if type(postBody) == "string" then
                local success, err = pcall(function() -- Line: 39; upvalues: HttpService (upval), postBody (val)
                    return HttpService:JSONDecode(postBody)
                end)
                v1 = if not success then postBody else err
            else
                v1 = postBody
            end

            v3.body = v1
            table.insert(u1, v3)

            v1 = u0[a1]

            if v1 == nil then
                return Promise.reject((("AppChatData.Testing: no response scripted for %*"):format(a1)))
            end

            local v4 = (if type(v1) ~= "function" then v1 else v1(v3)).status or 200
            local v5 = {responseBody = v2.body, responseCode = v4, StatusCode = v4}

            if v4 >= 200 and v4 < 300 then
                return Promise.resolve(v5)
            end

            if v2.body ~= nil then
                v5.Body = HttpService:JSONEncode(v2.body)
            end

            return Promise.reject(v5)
        end,
        respond = function(a1, a2) -- Line: 81; upvalues: u0 (val)
            u0[a1] = a2
        end,
        getCalls = function(a1) -- Line: 84; upvalues: u1 (val)
            if a1 == nil then
                return table.clone(u1)
            end

            local v1 = {}

            for i, j in u1 do
                if j.endpoint == a1 then
                    table.insert(v1, j)
                end
            end

            return v1
        end,
    }
end