-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Overlay
-- Decompile time: 1.21 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local OpenOverlay = require(Parent.Actions.OpenOverlay)
local CloseOverlay = require(Parent.Actions.CloseOverlay)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OpenOverlay.name] = function(a1, a2) -- Line: 25
    return {overlay = a2.overlay, overlayProps = a2.overlayProps}
end

v1[CloseOverlay.name] = function(a1, a2) -- Line: 33
    return {overlayProps = {}}
end

return createReducer(
    {overlayProps = {}},
    v1
)