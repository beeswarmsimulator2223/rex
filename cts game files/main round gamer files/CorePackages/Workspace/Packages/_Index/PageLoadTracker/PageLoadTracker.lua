-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker
-- Decompile time: 0.39 ms

require(script.createPageTracker)

local usePageTracker = require(script.Hooks.usePageTracker)
local ComponentTracker = require(script.Components.ComponentTracker)

return {
    ["jest.config"] = script["jest.config"],
    usePageTracker = usePageTracker,
    ComponentTracker = ComponentTracker,
}