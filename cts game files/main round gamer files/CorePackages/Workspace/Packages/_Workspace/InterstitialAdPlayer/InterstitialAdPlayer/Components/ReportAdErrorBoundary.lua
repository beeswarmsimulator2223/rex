-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.ReportAdErrorBoundary
-- Decompile time: 1.57 ms

local Parent = (script:FindFirstAncestor("InterstitialAdPlayer")).Parent
local v1 = require(Parent.React).Component:extend("ReportAdErrorBoundary")

function v1.getDerivedStateFromError(a1) -- Line: 20
    return {hasError = true}
end

function v1.init(a1) -- Line: 24
    a1.state = {hasError = false}
end

function v1.componentDidCatch(a1) -- Line: 28
    a1.props.onError()
end

function v1.render(a1) -- Line: 32
    if a1.state.hasError then
        return nil
    end

    return a1.props.children
end

return v1