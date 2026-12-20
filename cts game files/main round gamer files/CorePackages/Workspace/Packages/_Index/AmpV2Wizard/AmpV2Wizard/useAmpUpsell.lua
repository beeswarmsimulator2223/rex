-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.useAmpUpsell
-- Decompile time: 4.53 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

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
local useAmpUpsellLauncher = require(AmpV2Wizard.useAmpUpsellLauncher)

if not FFlagAmpV2WizardSharedLauncher then
    require(AmpV2Wizard.useWizardWalker)
end

local function fragmentHasEntry(a1) -- Line: 71
    local v1 = false

    if a1.entry ~= nil then
        v1 = a1.entry ~= ""
    end

    return v1
end

return function(a1)
    -- Line: 75
    -- upvalues: FFlagAmpV2WizardSharedLauncher (val), AmpV2Wizard (val), FlowApiProvider (val), ComponentRegistry (val)
    -- upvalues: React (val), buildEntrypointRequest (val), useAmpUpsellLauncher (val)
    -- types: a1: table
    local FlowApiProvider_2 = if not FFlagAmpV2WizardSharedLauncher then
        FlowApiProvider
    else
        require(AmpV2Wizard.FlowApiProvider)
    local ComponentRegistry_2 = if not FFlagAmpV2WizardSharedLauncher then
        ComponentRegistry
    else
        require(AmpV2Wizard.ComponentRegistry)
    local u18 = a1.api or FlowApiProvider_2
    local registry = a1.registry

    if not registry then
        registry = ComponentRegistry_2.default
    end

    local surface = a1.surface
    local target = a1.target
    local flow = a1.flow
    local extraProps = a1.extraProps
    local v1, u31 = React.useState({available = false, isLoading = true})
    local v2 = {u18, target, flow, surface, registry, extraProps}
    local u44 = React.useCallback(
        function()
            -- Line: 94
            -- upvalues: FFlagAmpV2WizardSharedLauncher (upval), AmpV2Wizard (upval), buildEntrypointRequest (upval)
            -- upvalues: u31 (val), u18 (val), target (val), flow (val), surface (val), registry (val), extraProps (val)
            local buildEntrypointRequest_2 = if not FFlagAmpV2WizardSharedLauncher then
                buildEntrypointRequest
            else
                require(AmpV2Wizard.buildEntrypointRequest)
            u31({available = false, isLoading = true})

            ;((u18.entrypoint((buildEntrypointRequest_2(target, flow, surface, registry, extraProps)))):andThen(function(a1)
                -- Line: 100
                -- upvalues: u31 (upval)
                local v1 = u31
                local v2 = {isLoading = false}
                local v3 = false

                if a1.entry ~= nil then
                    v3 = a1.entry ~= ""
                end

                v2.available = v3
                v2.chosenFlow = if a1.chosenFlow == "" then nil else a1.chosenFlow

                v1(v2)
            end)):catch(function() -- Line: 107; upvalues: u31 (upval)
                u31({available = false, isLoading = false})
            end)
        end,
        v2
    )
    local v3 = {u44}

    React.useEffect(
        function() -- Line: 115; upvalues: u44 (val)
            u44()
        end,
        v3
    )

    v3 = {u44}
    local u60 = useAmpUpsellLauncher({
        surface = surface,
        registry = registry,
        api = u18,
        onEvent = a1.onEvent,
        onComplete = React.useCallback(
            function() -- Line: 120; upvalues: u44 (val)
                u44()
            end,
            v3
        ),
    })
    local v4 = {u60, target, flow, extraProps}

    return {
        availability = v1,
        start = React.useCallback(
            function() -- Line: 134; upvalues: u60 (val), target (val), flow (val), extraProps (val)
                return u60({target = target, flow = flow, extraProps = extraProps})
            end,
            v4
        ),
    }
end