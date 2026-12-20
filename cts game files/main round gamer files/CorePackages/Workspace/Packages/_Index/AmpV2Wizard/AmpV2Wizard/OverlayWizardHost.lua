-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OverlayWizardHost
-- Decompile time: 17.72 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local FoundationProvider = Foundation.FoundationProvider
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local ColorMode = Foundation.Enums.ColorMode
local ThemeName = Foundation.Enums.ThemeName
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

require(AmpV2Wizard.Types)

local useWizardWalker = require(AmpV2Wizard.useWizardWalker)
local ComponentRegistry = require(AmpV2Wizard.ComponentRegistry)
local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local GenericErrorModal = require(AmpV2Wizard.GenericErrorModal)
local UnknownNodeDebugView = require(AmpV2Wizard.UnknownNodeDebugView)
local getFFlagAmpV2WizardDebugUnknownNodes = require(AmpV2Wizard.getFFlagAmpV2WizardDebugUnknownNodes)
local isParentModeThemedNode = require(AmpV2Wizard.isParentModeThemedNode)
local FFlagAmpV2WizardParentModeNavTheme = require(Parent.SharedFlags).FFlagAmpV2WizardParentModeNavTheme
local useSyncParentModeChromeTheme = if not FFlagAmpV2WizardParentModeNavTheme then
    nil
else
    require(AmpV2Wizard.useSyncParentModeChromeTheme)
local FFlagAmpV2WizardNoCanvasGroupDim = require(AmpV2Wizard.FFlagAmpV2WizardNoCanvasGroupDim)
local FFlagAmpV2WizardVendorOverlay = require(AmpV2Wizard.FFlagAmpV2WizardVendorOverlay)
local FFlagAmpV2WizardServerParentFacing = require(AmpV2Wizard.FFlagAmpV2WizardServerParentFacing)
local FFlagAmpV2WizardAuthorizationModal = require(AmpV2Wizard.FFlagAmpV2WizardAuthorizationModal)
local usePresentedOverPage = require(AmpV2Wizard.usePresentedOverPage)
local useWizardViewportLayout = require(AmpV2Wizard.useWizardViewportLayout)

local function noopReport(a1, a2) -- Line: 71; types: a1: string, a2: table?
end

local function ParentModeTheme(a1)
    -- Line: 75
    -- upvalues: usePreferences (val), useTokens (val), ColorMode (val), React (val), View (val)
    -- upvalues: FoundationProvider (val), ThemeName (val)
    -- types: a1: table
    local v1 = usePreferences()
    local v2 = useTokens()

    return React.createElement(
        View,
        {tag = "size-full", testId = "amp-v2-wizard-parent-mode-theme"},
        {
            Theme = React.createElement(
                FoundationProvider,
                {
                    themeName = ThemeName.Default,
                    colorMode = if v2.Config.ColorMode.Name ~= ColorMode.Light then "Dark" else "Light",
                    preferences = {
                        preferredTextSize = v1.preferredTextSize,
                        preferredTransparency = v1.preferredTransparency,
                        reducedMotion = v1.reducedMotion,
                        scale = v2.Config.UI.Scale,
                    },
                },
                a1.children
            ),
        }
    )
end

local function LoadingScrim(a1) -- Line: 107; upvalues: useTokens (val), React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full",
            testId = "amp-v2-wizard-loading-scrim",
            backgroundStyle = {
                Transparency = 0.5,
                Color3 = (useTokens()).Color.Common.Backdrop.Color3,
            },
        },
        a1.children
    )
end

return function(a1)
    -- Line: 136
    -- upvalues: ComponentRegistry (val), useWizardViewportLayout (val), useWizardWalker (val), React (val)
    -- upvalues: getFFlagAmpV2WizardDebugUnknownNodes (val), FFlagAmpV2WizardVendorOverlay (val)
    -- upvalues: usePresentedOverPage (val), FFlagAmpV2WizardAuthorizationModal (val)
    -- upvalues: FFlagAmpV2WizardParentModeNavTheme (val), useSyncParentModeChromeTheme (val), View (val)
    -- upvalues: GenericErrorModal (val), WizardSpinner (val), UnknownNodeDebugView (val), noopReport (val)
    -- upvalues: FFlagAmpV2WizardNoCanvasGroupDim (val), StateLayerAffordance (val), LoadingScrim (val)
    -- upvalues: FFlagAmpV2WizardServerParentFacing (val), ParentModeTheme (val), isParentModeThemedNode (val)
    -- types: a1: table
    local v1, v2
    local registry = a1.registry or ComponentRegistry.default
    local v3, v4 = useWizardViewportLayout()
    local u17 = useWizardWalker({
        initialFragment = a1.initialFragment,
        surface = a1.surface,
        target = a1.target,
        rootFlow = a1.rootFlow,
        api = a1.api,
        onExit = a1.onExit,
        onEvent = a1.onEvent,
    })
    local u21 = React.useRef(false)
    local currentNode = u17.currentNode
    local u29 = if not currentNode then
        nil
    else
        ComponentRegistry.get(registry, currentNode.type)
    local useEffect = React.useEffect
    local v5 = {currentNode, u29, u17.exited, u17.report}

    useEffect(
        function()
            -- Line: 155
            -- upvalues: getFFlagAmpV2WizardDebugUnknownNodes (upval), currentNode (val), u29 (val), u17 (val)
            -- upvalues: u21 (val)
            if getFFlagAmpV2WizardDebugUnknownNodes() then
                return
            end

            if currentNode ~= nil and u29 == nil and not u17.exited and not u21.current then
                u21.current = true
                u17.report("__unrenderable__")
            end
        end,
        v5
    )

    local v6 = false

    if currentNode ~= nil then
        v6 = ComponentRegistry.ownsLoadingState(registry, currentNode.type)
    end

    local v7 = false

    if currentNode ~= nil then
        v7 = ComponentRegistry.fillsViewport(registry, currentNode.type)
    end

    v5 = nil

    if FFlagAmpV2WizardVendorOverlay then
        v5 = usePresentedOverPage(currentNode, u29, v7)
    end

    local v8 = FFlagAmpV2WizardAuthorizationModal

    if v8 then
        v8 = false

        if currentNode ~= nil then
            v8 = currentNode.type == "SessionPolling"
        end
    end

    local v9 = v5 ~= nil
    local u87 = u17.isLoading or v9
    local u104 = if not v9 then
        v6
    else
        ComponentRegistry.ownsLoadingState(registry, v5.node.type)

    if v8 then
        u104 = true
    end

    local v10, u113 = React.useBinding(0)
    local v11 = {u87, u104}

    React.useEffect(
        function() -- Line: 193; upvalues: u87 (val), u104 (ref), u113 (val)
            u113(if not u87 or u104 then 0 else 0.5)
        end,
        v11
    )

    if FFlagAmpV2WizardParentModeNavTheme then
        useSyncParentModeChromeTheme(u17.exited, u17.presentingError, currentNode, u17.currentNodeId, u29, v5)
    end

    if u17.exited then
        return nil
    end

    if u17.presentingError then
        return (React.createElement(
            View,
            {tag = "col align-x-center align-y-center size-full padding-large"},
            {
                ErrorModal = React.createElement(
                    GenericErrorModal,
                    {onClose = u17.acknowledgeError}
                ),
            }
        ))
    end

    local v12 = getFFlagAmpV2WizardDebugUnknownNodes()

    if v12 then
        v12 = false

        if currentNode ~= nil then
            v12 = u29 == nil
        end
    end

    if currentNode == nil then
        return (React.createElement(WizardSpinner))
    end

    if u29 == nil and not v12 then
        return (React.createElement(WizardSpinner))
    end

    local node = if not v9 then currentNode else v5.node
    local component = if not v9 then u29 else v5.component
    local flowProps = a1.flowProps

    if a1.odpEventUniverseId ~= nil and a1.odpEventUniverseId ~= "" then
        v1 = if flowProps == nil then {} else table.clone(flowProps)
        v1.universeId = a1.odpEventUniverseId
        flowProps = v1
    end

    v1 = {}
    v1.onTerminalRedirect = a1.onTerminalRedirect
    v1.analytics = u17.eventContext
    v1.logEvent = u17.logEvent
    v1.odpEventContext = a1.odpEventContext
    v1.launchProps = flowProps
    v1.analyticsStrings = u17.analyticsStrings
    v1.analyticsSessionId = u17.analyticsSessionId
    local v13 = if not v12 then
        React.createElement(
            component,
            {
                props = node.details,
                ctx = v1,
                report = if not v9 then u17.report else noopReport,
                transitions = node.transitions,
                dismiss = if not v8 then nil else u17.dismissPresentation,
            }
        )
    else
        React.createElement(
            UnknownNodeDebugView,
            {
                nodeType = currentNode.type,
                details = currentNode.details,
                transitions = currentNode.transitions,
                report = u17.report,
            }
        )
    local v14 = if not v9 then v7 else ComponentRegistry.fillsViewport(registry, node.type)
    local v15 = nil

    if v9 then
        v15 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Visible = v8,
                ZIndex = if not v8 then nil else 3,
            },
            {
                Node = React.createElement(
                    u29,
                    {
                        props = currentNode.details,
                        ctx = v1,
                        report = u17.report,
                        transitions = currentNode.transitions,
                        dismiss = if not v8 then nil else u17.dismissPresentation,
                    }
                ),
            }
        )
    end

    local v16 = if not v14 then nil else v3
    local v17 = {Position = if not v16 then nil else v16.contentPosition}
    v17.Size = if not v16 then nil else v16.contentSize
    v17.ZIndex = if not v14 then nil else 1
    v17.tag = {
        ["size-full"] = true,
        col = not v14,
        ["align-x-center"] = not v14,
        ["align-y-center"] = not v14,
        ["padding-large"] = not v14,
    }
    v17.GroupTransparency = if not FFlagAmpV2WizardNoCanvasGroupDim then v10 else nil
    local v18 = {
        Background = if not v14 then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full bg-surface-0",
                    ZIndex = 0,
                    testId = "amp-v2-wizard-viewport-background",
                    Position = if not v16 then nil else v16.backgroundPosition,
                    Size = if not v16 then nil else v16.backgroundSize,
                }
            ),
    }
    local v19 = {Node = v13}
    v18.Content = React.createElement(View, v17, v19)

    if not u87 then
        v2 = nil
    else
        local createElement_9, v20

        if not v8 then
            createElement_9 = React.createElement
            v20 = {
                tag = "size-full",
                ZIndex = 2,
                testId = "amp-v2-wizard-loading-overlay",
                Position = if not v16 then nil else v16.backgroundPosition,
            }
            v20.Size = if not v16 then nil else v16.backgroundSize

            function v20.onActivated() -- Line: 329
            end

            v20.stateLayer = {affordance = StateLayerAffordance.None}
            v19 = {
                Spinner = if u104 then
                    nil
                else
                    if not FFlagAmpV2WizardNoCanvasGroupDim then
                        React.createElement(WizardSpinner)
                    else
                        nil,
            }
            v19.Scrim = if v8 then
                React.createElement(
                    LoadingScrim,
                    {children = {}}
                )
            else
                if not FFlagAmpV2WizardNoCanvasGroupDim or u104 then
                    nil
                else
                    React.createElement(
                        LoadingScrim,
                        {children = {Spinner = React.createElement(WizardSpinner)}}
                    )
            v2 = createElement_9(View, v20, v19)
        elseif not v9 then
            v2 = nil
        else
            createElement_9 = React.createElement
            v20 = {
                tag = "size-full",
                ZIndex = 2,
                testId = "amp-v2-wizard-loading-overlay",
                Position = if not v16 then nil else v16.backgroundPosition,
            }
            v20.Size = if not v16 then nil else v16.backgroundSize

            function v20.onActivated() -- Line: 329
            end

            v20.stateLayer = {affordance = StateLayerAffordance.None}
            v19 = {
                Spinner = if u104 then
                    nil
                else
                    if not FFlagAmpV2WizardNoCanvasGroupDim then
                        React.createElement(WizardSpinner)
                    else
                        nil,
            }
            v19.Scrim = if v8 then
                React.createElement(
                    LoadingScrim,
                    {children = {}}
                )
            else
                if not FFlagAmpV2WizardNoCanvasGroupDim or u104 then
                    nil
                else
                    React.createElement(
                        LoadingScrim,
                        {children = {Spinner = React.createElement(WizardSpinner)}}
                    )
            v2 = createElement_9(View, v20, v19)
        end
    end

    v18.LoadingOverlay = v2

    if v15 ~= nil then
        v18.PresentingNode = v15
    end

    v2 = React.createElement(
        View,
        {tag = "size-full", ref = v4, onAbsolutePositionChanged = v4, onAbsoluteSizeChanged = v4},
        v18
    )

    if not FFlagAmpV2WizardServerParentFacing then
        if isParentModeThemedNode(node.type, u17.currentNodeId) then
            return (React.createElement(ParentModeTheme, nil, v2))
        end

        return v2
    end

    if node.behavior ~= nil and node.behavior.parentFacing == true then
        return (React.createElement(ParentModeTheme, nil, v2))
    end

    return v2
end