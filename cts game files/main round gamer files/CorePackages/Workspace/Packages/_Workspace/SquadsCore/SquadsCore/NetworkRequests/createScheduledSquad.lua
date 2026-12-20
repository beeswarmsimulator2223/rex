-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.NetworkRequests.createScheduledSquad
-- Decompile time: 3.12 ms

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local UrlBuilder = require(Parent.UrlBuilder)
local t = require(Parent.t)
local Logger = require(SquadsCore.Logger)
local ScheduledSquadModel = require(SquadsCore.Models.ScheduledSquadModel)
local serializeTable = require(SquadsCore.Utils.serializeTable)

require(SquadsCore.Types)

local UrlBuilder_2 = UrlBuilder.UrlBuilder
local UrlBase = UrlBuilder.UrlBase
local u38 = t.strictInterface({parentChannelId = t.string, title = t.string, startTime = t.string})
local u43 = UrlBuilder_2.new({path = "group-up/v1/create-scheduled-group-up", base = UrlBase.APIS})()

return function(a1, a2, a3)
    -- Line: 36
    -- upvalues: u38 (val), HttpService (val), u43 (val), ScheduledSquadModel (val), Logger (val), serializeTable (val)
    -- types: a1: table, a2: function?, a3: function?
    assert((u38(a1)))
    return (HttpService:RequestInternal({
        Method = "POST",
        Body = HttpService:JSONEncode({
            parentChannelId = a1.parentChannelId,
            title = a1.title,
            startTime = a1.startTime,
        }),
        Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        Url = u43,
    })):Start(function(a1, a2_2)
        -- Line: 57
        -- upvalues: a2 (val), ScheduledSquadModel (upval), HttpService (upval), Logger (upval), serializeTable (upval)
        -- upvalues: a3 (val)
        if a2_2.StatusCode ~= 200 then
            if a3 then
                a3(a2_2.StatusCode)
            end

            Logger:error("Error creating scheduled squad: {}", a2_2.StatusMessage)

            return a2_2
        end

        local Body = a2_2.Body

        if a2 then
            a2(ScheduledSquadModel.format(HttpService:JSONDecode(Body)))
        end

        Logger:debug("Response: {}", (serializeTable(Body)))

        return a2_2
    end)
end