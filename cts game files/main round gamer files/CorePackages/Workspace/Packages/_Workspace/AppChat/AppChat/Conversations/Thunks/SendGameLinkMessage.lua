-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendGameLinkMessage
-- Decompile time: 7.12 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local SendTextMessage = require(script.Parent.SendTextMessage)
local u34 = (require(AppChat.Logger)):new(script.Name)
local Url = Http.Url
local u49 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 25; upvalues: HttpRequest (val); types: a1: string, a2: string
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then nil else game:DefineFastInt("SendGameLinkMessageHttpRetryCount", 4),
})

local function fetchRootPlaceId(a1) -- Line: 33; upvalues: Url (val), u49 (val); types: a1: number
    return (u49(("%*v1/games?universeIds=%*"):format(Url.GAME_URL, a1), "GET")):andThen(function(a1) -- Line: 36
        local responseBody = a1 and a1.responseBody and a1.responseBody.data
        local v1 = responseBody and responseBody[1]

        return v1 and v1.rootPlaceId or nil
    end)
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: Url (val), u49 (val), Promise (val), SendTextMessage (val), u34 (val)
    -- types: a1: string, a2: number
    return function(a1_2)
        -- Line: 44
        -- upvalues: a2 (val), Url (upval), u49 (upval), Promise (upval), SendTextMessage (upval), a1 (val), u34 (upval)
        local v1 = a2
        local v2 = ("%*v1/games?universeIds=%*"):format(Url.GAME_URL, v1)

        return (((u49(v2, "GET")):andThen(function(a1) -- Line: 36
            local responseBody = a1 and a1.responseBody and a1.responseBody.data
            local v1 = responseBody and responseBody[1]

            return v1 and v1.rootPlaceId or nil
        end)):andThen(function(a1_3)
            -- Line: 46
            -- upvalues: Promise (upval), a2 (upval), Url (upval), a1_2 (val), SendTextMessage (upval), a1 (upval)
            -- types: a1_3: number?
            if not a1_3 then
                return Promise.reject((("no root place id for universe %*"):format(a2)))
            end

            local v1 = ("%*games/%*"):format(Url.BASE_URL, a1_3)

            return a1_2:dispatch((SendTextMessage(a1, v1, nil)))
        end)):catch(function(a1) -- Line: 55; upvalues: u34 (upval), a2 (upval), Promise (upval)
            u34:warning((("SendGameLinkMessage failed for universe %*: %*"):format(a2, (tostring(a1)))))
            return Promise.reject(a1)
        end)
    end
end