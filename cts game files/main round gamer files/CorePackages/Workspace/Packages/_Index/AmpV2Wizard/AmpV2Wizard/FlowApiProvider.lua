-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.FlowApiProvider
-- Decompile time: 4.74 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Fetch = require(Parent.Fetch)
local Promise = require(Parent.Promise)
local fetch = Fetch.fetch
local Response = Fetch.Response

require(AmpV2Wizard.Types)

local u33 = UrlBuilder.new({path = "amp-v2-wizard-service/v1/entrypoint", base = UrlBase.APIS})
local u37 = UrlBuilder.new({path = "amp-v2-wizard-service/v1/continue", base = UrlBase.APIS})

local function postForFragment(a1, a2)
    -- Line: 44
    -- upvalues: Promise (val), fetch (val), HttpService (val), Response (val)
    -- types: a1: string, a2: table
    return Promise.new(function(a1_2, a2_2)
        -- Line: 45
        -- upvalues: fetch (upval), a1 (val), HttpService (upval), a2 (val), Response (upval)
        local v1 = (fetch(
            a1,
            {
                method = "POST",
                body = HttpService:JSONEncode(a2),
                headers = {["Content-Type"] = "application/json"},
            }
        )):catch(function() -- Line: 53; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2_2((("Wizard flow request failed with status: %*"):format(v1.status)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 65
            return nil
        end):expect()

        if not v2 then
            a2_2("Failed to decode wizard flow response as JSON")
            return
        end

        a1_2(v2)
    end)
end

local function serializeEntrypoint(a1) -- Line: 80
    return {
        target = a1.target,
        flow = a1.flow,
        surface = a1.surface,
        client = a1.client,
        extraProps = a1.extraProps,
    }
end

local function serializeContinue(a1) -- Line: 90
    return {
        flowId = a1.flowId,
        state = a1.state,
        target = a1.target,
        rootFlow = a1.rootFlow,
        flowInputs = a1.flowInputs,
        history = a1.history,
        payload = a1.payload,
    }
end

return {
    entrypoint = function(a1) -- Line: 102; upvalues: postForFragment (val), u33 (val)
        return postForFragment(
            u33(),
            {
                target = a1.target,
                flow = a1.flow,
                surface = a1.surface,
                client = a1.client,
                extraProps = a1.extraProps,
            }
        )
    end,
    continue = function(a1) -- Line: 106; upvalues: postForFragment (val), u37 (val)
        return postForFragment(
            u37(),
            {
                flowId = a1.flowId,
                state = a1.state,
                target = a1.target,
                rootFlow = a1.rootFlow,
                flowInputs = a1.flowInputs,
                history = a1.history,
                payload = a1.payload,
            }
        )
    end,
}