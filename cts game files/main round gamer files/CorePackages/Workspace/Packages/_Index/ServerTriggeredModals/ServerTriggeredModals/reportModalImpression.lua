-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.reportModalImpression
-- Decompile time: 2.83 ms

local HttpService = game:GetService("HttpService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local UrlBase = (require(Parent.UrlBuilder)).UrlBase
local Logger = require(ServerTriggeredModals.Logger)
local logResponseStatus = require(ServerTriggeredModals.logResponseStatus)
local logResponseLatency = require(ServerTriggeredModals.logResponseLatency)
local u31 = UrlBuilder_3.new({path = "modals-api/v1/impression", base = UrlBase.APIS})

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: Logger (val), u31 (val), HttpService (val), logResponseLatency (val), logResponseStatus (val)
    -- types: a2: string, a3: string
    if not a1 then
        Logger:error("Missing networking implementation")
        return
    end

    local success, err = pcall(function()
        -- Line: 26
        -- upvalues: u31 (upval), HttpService (upval), a2 (val), a3 (val), a1 (val)
        return a1(
            u31(),
            "POST",
            {postBody = HttpService:JSONEncode({modalId = a2, modalType = a3})}
        )
    end)

    if not success then
        Logger:error((("Report impression request failed to start: %*"):format(err)))
        return
    end

    ;(err:andThen(function(a1) -- Line: 38; upvalues: logResponseLatency (upval), Logger (upval)
        local responseCode = a1 and a1.responseCode or nil
        logResponseLatency("modals-api/v1/impression", a1.responseTimeMs, responseCode)

        if responseCode ~= nil and responseCode ~= 200 then
            Logger:error((("Unexpected responseCode when reporting impression: %*"):format(responseCode)))
        end
    end)):catch(function(a1) -- Line: 45; upvalues: logResponseStatus (upval), Logger (upval)
        logResponseStatus("modals-api/v1/impression", a1.StatusCode)
        Logger:error((("Report Impression request error: %*"):format(a1)))
    end)
end