-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.NetworkRequests.unsubscribeFromScheduledSquad
-- Decompile time: 7.35 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local UrlBuilder = require(Parent.UrlBuilder)
local t = require(Parent.t)
local Logger = require(SquadsCore.Logger)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local UrlBuilder_2 = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase
local u29 = t.strictInterface({scheduledGroupUpId = t.number})
local u34 = UrlBuilder_2.new({path = "group-up/v1/unsubscribe-from-scheduled-group-up", base = UrlBase.APIS})()

return function(a1, a2, a3)
    -- Line: 28
    -- upvalues: u29 (val), HttpService (val), u34 (val), Logger (val), serializeTable (val)
    -- types: a1: table, a2: function?, a3: function?
    assert((u29(a1)))
    return (HttpService:RequestInternal({
        Method = "POST",
        Body = HttpService:JSONEncode({scheduledGroupUpId = a1.scheduledGroupUpId}),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        Url = u34,
    })):Start(function(a1_2, a2_2)
        -- Line: 47
        -- upvalues: a2 (val), HttpService (upval), Logger (upval), serializeTable (upval), a3 (val), a1 (val)
        if a2_2.StatusCode ~= 200 then
            if a3 then
                a3()
            end

            Logger:error("Error unsubscribing from scheduledSquadId: {}. Status: {}", a1.scheduledGroupUpId, a2_2.StatusMessage)

            return a2_2
        end

        local Body = a2_2.Body

        if a2 then
            a2(HttpService:JSONDecode(Body))
        end

        Logger:debug("Response: {}", (serializeTable(Body)))

        return a2_2
    end)
end