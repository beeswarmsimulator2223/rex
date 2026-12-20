-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.NetworkRequests.getSubscribedScheduledSquads
-- Decompile time: 1.86 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local UrlBuilder = require(Parent.UrlBuilder)
local Logger = require(SquadsCore.Logger)
local serializeTable = require(SquadsCore.Utils.serializeTable)

require(SquadsCore.Types)

local u30 = UrlBuilder.UrlBuilder.new({path = "group-up/v1/get-subscribed-scheduled-group-ups", base = UrlBuilder.UrlBase.APIS})()

return function(a1, a2)
    -- Line: 22
    -- upvalues: HttpService (val), u30 (val), Logger (val), serializeTable (val)
    -- types: a1: function?, a2: function?
    return (HttpService:RequestInternal({
        Method = "GET",
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        Url = u30,
    })):Start(function(a1_2, a2_2)
        -- Line: 35
        -- upvalues: a1 (val), HttpService (upval), Logger (upval), serializeTable (upval), a2 (val)
        if a2_2.StatusCode ~= 200 then
            if a2 then
                a2()
            end

            Logger:error("Error getting subscribed scheduled squads: {}", a2_2.StatusMessage)

            return a2_2
        end

        local Body = a2_2.Body

        if a1 then
            a1(HttpService:JSONDecode(Body))
        end

        Logger:debug("Response: {}", (serializeTable(Body)))

        return a2_2
    end)
end