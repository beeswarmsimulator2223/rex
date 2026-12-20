-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.AbuseReportErrorBoundary
-- Decompile time: 1.82 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local forwardErrorToScriptContext = require(GenericAbuseReporting.BeduiV2.Analytics.forwardErrorToScriptContext)
local v1 = React.Component:extend("AbuseReportErrorBoundary")

function v1.getDerivedStateFromError(a1) -- Line: 36
    return {hasError = true}
end

function v1.init(a1) -- Line: 40
    a1.state = {hasError = false}
end

function v1.componentDidCatch(a1, a2, a3)
    -- Line: 44
    -- upvalues: forwardErrorToScriptContext (val)
    -- types: a1: table, a3: table
    local onError = a1.props.onError

    if onError then
        onError(a2, a3)
    end

    forwardErrorToScriptContext(a2, a3 and a3.componentStack or nil)
end

function v1.render(a1) -- Line: 53
    local props = a1.props

    if a1.state.hasError then
        return props.fallback
    end

    return props.children
end

return v1