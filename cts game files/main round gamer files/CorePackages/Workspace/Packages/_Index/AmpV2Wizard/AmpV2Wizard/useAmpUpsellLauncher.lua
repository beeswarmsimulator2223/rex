-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.useAmpUpsellLauncher
-- Decompile time: 5.14 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(AmpV2Wizard.Types)

local FFlagAmpV2WizardSharedLauncher = require(AmpV2Wizard.FFlagAmpV2WizardSharedLauncher)
local FlowApiProvider = if FFlagAmpV2WizardSharedLauncher then
    nil
else
    require(AmpV2Wizard.FlowApiProvider)
local ComponentRegistry = if FFlagAmpV2WizardSharedLauncher then
    nil
else
    require(AmpV2Wizard.ComponentRegistry)
local buildEntrypointRequest = if FFlagAmpV2WizardSharedLauncher then
    nil
else
    require(AmpV2Wizard.buildEntrypointRequest)

if not FFlagAmpV2WizardSharedLauncher then
    require(AmpV2Wizard.useWizardWalker)
end

local FFlagAmpV2WizardRateLimitedOutcome = require(AmpV2Wizard.FFlagAmpV2WizardRateLimitedOutcome)
local FFlagAmpV2WizardTerminalOutcome = require(AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome)

local function fragmentHasEntry(a1) -- Line: 52
    local v1 = false

    if a1.entry ~= nil then
        v1 = a1.entry ~= ""
    end

    return v1
end

return function(a1)
    -- Line: 56
    -- upvalues: FFlagAmpV2WizardSharedLauncher (val), useNavigation (val), React (val), AmpV2Wizard (val)
    -- upvalues: AppPage (val), FlowApiProvider (val), ComponentRegistry (val), Promise (val)
    -- upvalues: buildEntrypointRequest (val), FFlagAmpV2WizardRateLimitedOutcome (val)
    -- upvalues: FFlagAmpV2WizardTerminalOutcome (val)
    if FFlagAmpV2WizardSharedLauncher then
        local u3 = useNavigation()
        local api = a1.api
        local registry = a1.registry
        local surface = a1.surface
        local onEvent = a1.onEvent
        local onComplete = a1.onComplete
        local odpEventContext = a1.odpEventContext
        local odpEventUniverseId = a1.odpEventUniverseId

        return React.useCallback(
            function(a1)
                -- Line: 63
                -- upvalues: AmpV2Wizard (upval), api (val), registry (val), surface (val), onEvent (val)
                -- upvalues: onComplete (val), odpEventContext (val), odpEventUniverseId (val), u3 (val)
                -- upvalues: AppPage (upval)
                return require(AmpV2Wizard.startAmpUpsell)(
                    {
                        api = api,
                        registry = registry,
                        surface = surface,
                        onEvent = onEvent,
                        onComplete = onComplete,
                        odpEventContext = odpEventContext,
                        odpEventUniverseId = odpEventUniverseId,
                    },
                    a1,
                    function(a1) -- Line: 75; upvalues: u3 (upval), AppPage (upval)
                        return u3.push(
                            AppPage.AmpV2Wizard,
                            {extraProps = a1}
                        )
                    end,
                    true
                )
            end,
            {
                api,
                u3,
                onComplete,
                onEvent,
                registry,
                surface,
                odpEventContext,
                odpEventUniverseId,
            }
        )
    end

    local api_2 = a1.api

    if not api_2 then
        api_2 = FlowApiProvider
    end

    local registry_2 = a1.registry

    if not registry_2 then
        registry_2 = ComponentRegistry.default
    end

    local surface_2 = a1.surface
    local odpEventContext_2 = a1.odpEventContext
    local odpEventUniverseId_2 = a1.odpEventUniverseId
    local onEvent_2 = a1.onEvent
    local onComplete_2 = a1.onComplete
    local u37 = useNavigation()

    return (React.useCallback(
        function(a1)
            -- Line: 95
            -- upvalues: Promise (upval), api_2 (val), buildEntrypointRequest (upval), surface_2 (val), registry_2 (val)
            -- upvalues: FFlagAmpV2WizardRateLimitedOutcome (upval), FFlagAmpV2WizardTerminalOutcome (upval), u37 (val)
            -- upvalues: AppPage (upval), odpEventContext_2 (val), odpEventUniverseId_2 (val), onEvent_2 (val)
            -- upvalues: onComplete_2 (val)
            local target = a1.target
            local flow = a1.flow
            local extraProps = a1.extraProps

            return Promise.new(function(a1)
                -- Line: 100
                -- upvalues: api_2 (upval), buildEntrypointRequest (upval), target (val), flow (val), surface_2 (upval)
                -- upvalues: registry_2 (upval), extraProps (val), FFlagAmpV2WizardRateLimitedOutcome (upval)
                -- upvalues: FFlagAmpV2WizardTerminalOutcome (upval), u37 (upval), AppPage (upval)
                -- upvalues: odpEventContext_2 (upval), odpEventUniverseId_2 (upval), onEvent_2 (upval)
                -- upvalues: onComplete_2 (upval)
                ((api_2.entrypoint((buildEntrypointRequest(target, flow, surface_2, registry_2, extraProps)))):andThen(function(a1_2)
                    -- Line: 102
                    -- upvalues: FFlagAmpV2WizardRateLimitedOutcome (upval), a1 (val)
                    -- upvalues: FFlagAmpV2WizardTerminalOutcome (upval), u37 (upval), AppPage (upval), target (upval)
                    -- upvalues: flow (upval), surface_2 (upval), odpEventContext_2 (upval)
                    -- upvalues: odpEventUniverseId_2 (upval), api_2 (upval), registry_2 (upval), onEvent_2 (upval)
                    -- upvalues: onComplete_2 (upval)
                    local v1 = a1_2.outcome == "Error"

                    if FFlagAmpV2WizardRateLimitedOutcome and a1_2.outcome == "RateLimited" then
                        v1 = true
                    end

                    local v2 = false

                    if a1_2.entry ~= nil then
                        v2 = a1_2.entry ~= ""
                    end

                    if not v2 and not v1 then
                        a1({
                            reason = "Completed",
                            flowId = a1_2.flowId,
                            outcome = if not FFlagAmpV2WizardTerminalOutcome then nil else a1_2.outcome,
                        })
                        return
                    end

                    u37.push(
                        AppPage.AmpV2Wizard,
                        {
                            extraProps = {
                                initialFragment = a1_2,
                                target = target,
                                flow = flow,
                                surface = surface_2,
                                odpEventContext = odpEventContext_2,
                                odpEventUniverseId = odpEventUniverseId_2,
                                api = api_2,
                                registry = registry_2,
                                onEvent = onEvent_2,
                                onExit = function(a1_2) -- Line: 129; upvalues: a1 (upval), onComplete_2 (upval)
                                    a1(a1_2)

                                    if onComplete_2 then
                                        onComplete_2(a1_2)
                                    end
                                end,
                            },
                        }
                    )
                end)):catch(function() -- Line: 138; upvalues: a1 (val)
                    a1({reason = "Error", flowId = ""})
                end)
            end)
        end,
        {
            api_2,
            u37,
            onComplete_2,
            onEvent_2,
            registry_2,
            surface_2,
            odpEventContext_2,
            odpEventUniverseId_2,
        }
    ))
end