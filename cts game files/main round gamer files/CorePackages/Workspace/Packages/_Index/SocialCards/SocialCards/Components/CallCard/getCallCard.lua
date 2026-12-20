-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.getCallCard
-- Decompile time: 4.33 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("SocialCards").Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)

require(script.Parent.parseCallCard)

local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

return function(a1, a2)
    -- Line: 18
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: logFriendsCallingTelemetry (val), FriendsCallingTelemetrySurface (val)
    -- upvalues: FriendsCallingTelemetryEvent (val), FriendsCallingTelemetryEventType (val)
    -- types: a1: string, a2: function
    local v1 = UrlBuilder.new({path = "call/v2/get-call-card", base = UrlBase.APIS, query = {callId = a1}})()
    ;(HttpService:RequestInternal({Method = "GET", Headers = {Accept = "application/json"}, Url = v1})):Start(function(a1_2, a2_2)
        -- Line: 30
        -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), HttpService (upval), logFriendsCallingTelemetry (upval)
        -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
        -- upvalues: FriendsCallingTelemetryEventType (upval), a1 (val), a2 (val)
        if a2_2.StatusCode ~= 200 then
            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallCard,
                    FriendsCallingTelemetryEvent.CallCardRefreshFailed,
                    FriendsCallingTelemetryEventType.Error,
                    a1,
                    {
                        httpStatus = a2_2.StatusCode,
                        httpError = if a2_2.HttpError == nil then nil else tostring(a2_2.HttpError),
                        error = a2_2.ErrorMessage,
                    }
                )
            end

            return
        end

        if not FFlagFriendsCallingDebugTraceLua then
            a2(HttpService:JSONDecode(a2_2.Body))
            return
        end

        local success, err = pcall(function() -- Line: 33; upvalues: HttpService (upval), a2_2 (val)
            return HttpService:JSONDecode(a2_2.Body)
        end)
        local v1 = success

        if v1 then
            v1 = false

            if typeof(err) == "table" then
                v1 = false

                if typeof(err.callCard) == "table" then
                    v1 = typeof(err.callCard.status) == "string"
                end
            end
        end

        if not v1 then
            logFriendsCallingTelemetry(
                FriendsCallingTelemetrySurface.CallCard,
                FriendsCallingTelemetryEvent.CallCardRefreshDecodeFailed,
                FriendsCallingTelemetryEventType.Error,
                a1,
                {error = if not success then tostring(err) else "invalid callCard"}
            )
            return
        end

        a2(err)
    end)
end