-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.NetworkRequests.getScheduledSquadStatus
-- Decompile time: 2.96 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local Logger = require(SquadsCore.Logger)
local serializeTable = require(SquadsCore.Utils.serializeTable)

require(SquadsCore.Types)

local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), Logger (val), serializeTable (val)
    -- types: a1: number, a2: function?, a3: function?
    local v1 = UrlBuilder.new({
        path = "group-up/v1/get-scheduled-group-up-status",
        base = UrlBase.APIS,
        query = {scheduledGroupUpId = a1},
    })()
    return (HttpService:RequestInternal({
        Method = "GET",
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        Url = v1,
    })):Start(function(a1, a2_2)
        -- Line: 38
        -- upvalues: a2 (val), HttpService (upval), Logger (upval), serializeTable (upval), a3 (val)
        if a2_2.StatusCode ~= 200 then
            if a3 then
                a3()
            end

            Logger:error("Error getting scheduled squad status: {}", a2_2.StatusMessage)

            return a2_2
        end

        local Body = a2_2.Body

        if a2 then
            a2(HttpService:JSONDecode(Body).scheduledGroupUp)
        end

        Logger:debug("Response: {}", (serializeTable(Body)))

        return a2_2
    end)
end