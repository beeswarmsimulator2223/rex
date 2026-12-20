-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary
-- Decompile time: 2.38 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local ReactTreeCrashedConfig = require(Parent_2.ReactTreeCrashedConfig)
local reportCaughtError = require(Parent_2.reportCaughtError)
local v1 = React.Component:extend("CoreScriptsErrorBoundary")

function v1.getDerivedStateFromError(a1) -- Line: 23
    return {hasError = true}
end

function v1.init(a1) -- Line: 27
    a1.state = {hasError = false}
end

function v1.componentDidCatch(a1, a2, a3)
    -- Line: 31
    -- upvalues: LoggingProtocol (val), ReactTreeCrashedConfig (val), reportCaughtError (val)
    -- types: a1: table, a3: table
    local props = a1.props
    LoggingProtocol.default:logRobloxTelemetryCounter(
        ReactTreeCrashedConfig,
        1,
        {surface = props.surface}
    )

    local v1 = {surface = props.surface}
    v1.componentStack = a3 and a3.componentStack or nil

    reportCaughtError(a2, v1)
end

function v1.render(a1) -- Line: 43
    if a1.state.hasError then
        return nil
    end

    return a1.props.children
end

return v1