-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.startAmpUpsell
-- Decompile time: 4.03 ms

local Parent = script.Parent
local Promise = require(Parent.Parent.Promise)

require(Parent.Parent.LuauPolyfill)
require(Parent.Types)

local FFlagAmpV2WizardRateLimitedOutcome = require(Parent.FFlagAmpV2WizardRateLimitedOutcome)
local FFlagAmpV2WizardTerminalOutcome = require(Parent.FFlagAmpV2WizardTerminalOutcome)

local function errorResult() -- Line: 9
    return {reason = "Error", flowId = ""}
end

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: Promise (val), Parent (val), FFlagAmpV2WizardRateLimitedOutcome (val)
    -- upvalues: FFlagAmpV2WizardTerminalOutcome (val), errorResult (val)
    -- types: a3: function, a4: boolean
    return Promise.new(function(a1_2)
        -- Line: 20
        -- upvalues: a1 (val), a2 (val), a4 (val), a3 (val), Parent (upval), FFlagAmpV2WizardRateLimitedOutcome (upval)
        -- upvalues: FFlagAmpV2WizardTerminalOutcome (upval)
        -- types: a1_2: function
        local u1 = false

        local function finish(a1_3, a2) -- Line: 22; upvalues: u1 (ref), a1_2 (val), a1 (upval); types: a2: boolean
            if u1 then
                return
            end

            u1 = true
            a1_2(a1_3)

            if a2 and a1.onComplete then
                a1.onComplete(a1_3)
            end
        end

        local u3 = {target = a2.target, flow = a2.flow}
        u3.surface = a1.surface
        u3.odpEventContext = a1.odpEventContext
        u3.odpEventUniverseId = a1.odpEventUniverseId
        u3.api = a1.api
        u3.registry = a1.registry
        u3.extraProps = if not a4 then a2.extraProps else nil
        u3.onEvent = a1.onEvent

        function u3.onExit(a1_3) -- Line: 42; upvalues: u1 (ref), a1_2 (val), a1 (upval)
            if u1 then
                return
            end

            u1 = true
            a1_2(a1_3)

            if a1.onComplete then
                a1.onComplete(a1_3)
            end
        end

        local function open(a1) -- Line: 46; upvalues: u3 (val), a3 (upval), u1 (ref), a1_2 (val)
            u3.initialFragment = a1

            if a3(u3) == false then
                if u1 then
                    return
                end

                u1 = true
                a1_2({reason = "Error", flowId = ""})
            end
        end

        if not a4 then
            u3.initialFragment = nil

            if a3(u3) == false and not u1 then
                u1 = true
                a1_2({reason = "Error", flowId = ""})
            end

            return
        end

        local api = a1.api or require(Parent.FlowApiProvider)
        local registry = a1.registry or require(Parent.ComponentRegistry).default
        local buildEntrypointRequest = require(Parent.buildEntrypointRequest)
        u3.api = api
        u3.registry = registry

        ;((api.entrypoint((buildEntrypointRequest(a2.target, a2.flow, a1.surface, registry, a2.extraProps)))):andThen(function(a1)
            -- Line: 64
            -- upvalues: FFlagAmpV2WizardRateLimitedOutcome (upval), FFlagAmpV2WizardTerminalOutcome (upval), u1 (ref)
            -- upvalues: a1_2 (val), u3 (val), a3 (upval)
            local v1 = a1.outcome == "Error"

            if FFlagAmpV2WizardRateLimitedOutcome and a1.outcome == "RateLimited" then
                v1 = true
            end

            if a1.entry ~= nil and a1.entry ~= "" then
                u3.initialFragment = a1

                if a3(u3) == false then
                    if u1 then
                        return
                    end

                    u1 = true
                    a1_2({reason = "Error", flowId = ""})
                end

                return
            end

            if not v1 then
                local v2 = {
                    reason = "Completed",
                    flowId = a1.flowId,
                    outcome = if not FFlagAmpV2WizardTerminalOutcome then nil else a1.outcome,
                }

                if u1 then
                    return
                end

                u1 = true
                a1_2(v2)

                return
            end

            u3.initialFragment = a1

            if a3(u3) == false then
                if u1 then
                    return
                end

                u1 = true
                a1_2({reason = "Error", flowId = ""})
            end
        end)):catch(function() -- Line: 80; upvalues: u1 (ref), a1_2 (val)
            if u1 then
                return
            end

            u1 = true
            a1_2({reason = "Error", flowId = ""})
        end)
    end):catch(errorResult)
end