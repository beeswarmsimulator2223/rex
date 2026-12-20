-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Components.DiscoverabilityOverlay.DiscoverabilityOverlayEntryPoint
-- Decompile time: 0.76 ms

local Parent = script.Parent.Parent.Parent
local React = (require(Parent.dependencies)).React
local DiscoverabilityContext = require(Parent.Components.DiscoverabilityContext.DiscoverabilityContext)
local DiscoverabilityOverlayContainer = require(Parent.Components.DiscoverabilityOverlay.DiscoverabilityOverlayContainer)

return function(a1)
    -- Line: 10
    -- upvalues: React (val), DiscoverabilityContext (val), DiscoverabilityOverlayContainer (val)
    return React.createElement(DiscoverabilityContext(DiscoverabilityOverlayContainer), a1)
end