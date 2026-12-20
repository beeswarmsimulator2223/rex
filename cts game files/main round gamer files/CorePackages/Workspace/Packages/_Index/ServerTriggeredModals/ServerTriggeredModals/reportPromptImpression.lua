-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.reportPromptImpression
-- Decompile time: 4.63 ms

local HttpService = game:GetService("HttpService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local Promise = require(Parent.Promise)
local Logger = require(ServerTriggeredModals.Logger)
local logResponseStatus = require(ServerTriggeredModals.logResponseStatus)
local logResponseLatency = require(ServerTriggeredModals.logResponseLatency)
local FFlagServerTriggeredModalsAccepts2xxImpressionResponses = require(ServerTriggeredModals.Flags.FFlagServerTriggeredModalsAccepts2xxImpressionResponses)
local u38 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "modals-api/v1/prompts/impression",
    base = (require(Parent.UrlBuilder)).UrlBase.APIS,
})

return function(a1, a2)
    -- Line: 23
    -- upvalues: u38 (val), HttpService (val), Promise (val)
    -- upvalues: FFlagServerTriggeredModalsAccepts2xxImpressionResponses (val), logResponseStatus (val), Logger (val)
    -- upvalues: logResponseLatency (val)
    -- types: a1: string, a2: string?
    local u15 = HttpService:RequestInternal({
        Method = "POST",
        Url = u38(),
        Headers = {["Content-Type"] = "application/json"},
        Body = HttpService:JSONEncode({promptType = a1, promptId = a2}),
    })
    return Promise.new(function(a1, a2)
        -- Line: 34
        -- upvalues: u15 (val), FFlagServerTriggeredModalsAccepts2xxImpressionResponses (upval)
        -- upvalues: logResponseStatus (upval), Logger (upval), logResponseLatency (upval)
        u15:Start(function(a1_2, a2_2)
            -- Line: 35
            -- upvalues: FFlagServerTriggeredModalsAccepts2xxImpressionResponses (upval), logResponseStatus (upval)
            -- upvalues: Logger (upval), a2 (val), logResponseLatency (upval), a1 (val)
            local v1
            local StatusCode = a2_2 and a2_2.StatusCode

            if not FFlagServerTriggeredModalsAccepts2xxImpressionResponses then
                v1 = a1_2 and StatusCode == 200
            else
                v1 = a1_2

                if v1 then
                    v1 = false

                    if StatusCode ~= nil then
                        v1 = false

                        if StatusCode >= 200 then
                            v1 = StatusCode < 300
                        end
                    end
                end
            end

            if not v1 then
                logResponseStatus("modals-api/v1/prompts/impression", StatusCode)
                Logger:error((("Report Prompt Impression request error with status code: %*"):format(StatusCode)))
                a2()

                return
            end

            local Stats = a2_2 and a2_2.Stats and a2_2.Stats.RoundTripTime
            local v2 = Stats and Stats * 1000

            if v2 then
                logResponseLatency("modals-api/v1/prompts/impression", v2, StatusCode)
            end

            a1()
        end)
    end)
end