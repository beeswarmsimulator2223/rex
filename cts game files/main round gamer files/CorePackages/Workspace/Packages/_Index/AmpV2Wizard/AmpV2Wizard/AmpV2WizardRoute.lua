-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.AmpV2WizardRoute
-- Decompile time: 6.29 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps

require(AmpV2Wizard.Types)

local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBase = require(Parent.UrlBuilder).UrlBase
local OverlayWizardHost = require(AmpV2Wizard.OverlayWizardHost)
local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local FlowApiProvider = require(AmpV2Wizard.FlowApiProvider)
local ComponentRegistry = require(AmpV2Wizard.ComponentRegistry)
local buildEntrypointRequest = require(AmpV2Wizard.buildEntrypointRequest)

local function rootFlowOf(a1) -- Line: 37
    if a1 ~= nil and a1.name ~= "" then
        return a1.name
    end

    return nil
end

return function(a1)
    -- Line: 44
    -- upvalues: useNavigation (val), useNavigationProps (val), FlowApiProvider (val), ComponentRegistry (val)
    -- upvalues: React (val), UrlBase (val), AppPage (val), buildEntrypointRequest (val), WizardSpinner (val)
    -- upvalues: OverlayWizardHost (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u5 = useNavigationProps(function(a1, a2) -- Line: 46
        return {
            initialFragment = a2.initialFragment,
            target = a2.target,
            flow = a2.flow,
            surface = a2.surface or "DeepLink",
            odpEventContext = a2.odpEventContext,
            odpEventUniverseId = a2.odpEventUniverseId,
            api = a2.api,
            registry = a2.registry,
            extraProps = a2.extraProps,
            onExit = a2.onExit,
            onEvent = a2.onEvent,
        }
    end)
    local api = u5.api

    if not api then
        api = FlowApiProvider
    end

    local registry = u5.registry

    if not registry then
        registry = ComponentRegistry.default
    end

    local initialFragment = u5.initialFragment
    local v1, u18 = React.useState(nil)
    local u19 = initialFragment or v1
    local u25 = false

    if u5.flow ~= nil then
        u25 = u5.flow.name == "OdpCheckpointResume"
    end

    local u29 = React.useRef(nil)
    local v2 = {u25, u19}
    local u38 = React.useMemo(
        function() -- Line: 72; upvalues: u25 (val), u19 (val), UrlBase (upval)
            if not u25 then
                return nil
            end

            local resumeSourcePage = if not u19 then nil else u19.resumeSourcePage
            local v1 = "my/account#!/parental-controls"

            if type(resumeSourcePage) == "string"
                and resumeSourcePage ~= ""
                and #resumeSourcePage <= 16384
                and not string.find(resumeSourcePage, "%c")
                and string.sub(resumeSourcePage, 1, 1) ~= "/"
                and not string.find(resumeSourcePage, "\\", 1, true)
                and not string.match(resumeSourcePage, "^[^?#]*:") then
                v1 = resumeSourcePage
            end

            return (UrlBase.new("www")) .. "/" .. v1
        end,
        v2
    )
    local v3 = React.useCallback(
        function(a1, a2) -- Line: 91; upvalues: u29 (val); types: a1: string, a2: string
            u29.current = {url = a1, title = a2}
        end,
        {}
    )
    local onExit = u5.onExit
    local v4 = {u2, onExit, u38}
    local v5 = React.useCallback(
        function(a1) -- Line: 96; upvalues: u38 (val), u29 (val), u2 (val), AppPage (upval), onExit (val)
            if not u38 then
                u2.pop()
            else
                local current = u29.current
                u2.replace(
                    AppPage.GenericWebPage,
                    {
                        detail = if not current then u38 else current.url,
                        extraProps = {
                            title = if not current then nil else current.title,
                            titleKey = if not current then "CommonUI.Features.Label.Settings" else nil,
                        },
                    }
                )
            end

            if onExit then
                onExit(a1)
            end
        end,
        v4
    )
    local u60 = React.useRef(v5)
    u60.current = v5
    local useMemo_2 = React.useMemo
    local v6 = {u5.target, u5.flow, u5.surface, registry, u5.extraProps}
    local u72 = useMemo_2(
        function() -- Line: 121; upvalues: buildEntrypointRequest (upval), u5 (val), registry (val)
            return buildEntrypointRequest(u5.target, u5.flow, u5.surface, registry, u5.extraProps)
        end,
        v6
    )
    local v7 = {initialFragment, api, u72}

    React.useEffect(
        function() -- Line: 125; upvalues: initialFragment (val), api (val), u72 (val), u18 (val), u60 (val)
            if initialFragment ~= nil then
                return
            end

            local u1 = false
            ;((api.entrypoint(u72)):andThen(function(a1) -- Line: 131; upvalues: u1 (ref), u18 (upval)
                if not u1 then
                    u18(a1)
                end
            end)):catch(function() -- Line: 136; upvalues: u1 (ref), u60 (upval)
                if not u1 then
                    u60.current({reason = "Error", flowId = ""})
                end
            end)

            return function() -- Line: 141; upvalues: u1 (ref)
                u1 = true
            end
        end,
        v7
    )

    if u19 == nil then
        return React.createElement(WizardSpinner)
    end

    local createElement = React.createElement
    v7 = {initialFragment = u19}
    v7.onTerminalRedirect = if not u25 then nil else v3
    v7.target = u5.target
    local resumeRootFlow = u19.resumeRootFlow

    if not resumeRootFlow then
        local flow = u5.flow
        resumeRootFlow = if flow == nil then nil else if flow.name ~= "" then flow.name else nil
    end

    v7.rootFlow = resumeRootFlow
    v7.flowProps = if not u5.flow then nil else u5.flow.props
    local resumeSurface = u19.resumeSurface or u5.surface
    v7.surface = resumeSurface
    v7.odpEventContext = u5.odpEventContext
    v7.odpEventUniverseId = u5.odpEventUniverseId
    v7.api = api
    v7.registry = registry
    v7.onExit = v5
    v7.onEvent = u5.onEvent

    return createElement(OverlayWizardHost, v7)
end