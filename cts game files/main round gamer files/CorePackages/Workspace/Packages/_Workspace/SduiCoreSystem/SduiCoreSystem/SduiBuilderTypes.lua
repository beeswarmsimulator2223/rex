-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiBuilderTypes
-- Decompile time: 1.48 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.React)
require(Parent.UnifiedLogging)
require(Parent.Foundation)
require(Parent.CollectionViews)
require(Parent.Signals)
require(SduiCoreSystem.SduiActionType)
require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiErrors)
require(SduiCoreSystem.SduiConfigTypes)
require(SduiCoreSystem.SduiDataStoreTypes)
require(Parent.DataHydration)

return {SduiBuilderProcessingPhase = {Eager = "Eager", Render = "Render", Lazy = "Lazy"}}