-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiConfigTypes
-- Decompile time: 5.44 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)

require(SduiCoreSystem.SduiErrors)
require(SduiCoreSystem.SduiComponentType)

local ConditionalPropsInterface = (require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes)).ConditionalPropsInterface
local v1 = {
    actionType = t.string,
    actionParams = t.optional(t.table),
    telemetryHandler = t.optional(t.string),
    skipUnifiedLogging = t.optional(t.boolean),
}
local v2 = {
    componentType = t.string,
    props = t.optional(t.table),
    templateKey = t.optional(t.string),
    analyticsData = t.optional(t.table),
    children = t.optional(t.table),
    conditionalProps = t.optional(t.array(t.interface(ConditionalPropsInterface))),
    feedItemKey = t.optional(t.string),
    __processed = t.optional(t.boolean),
    __isClientBinding = t.optional(t.boolean),
    __usageRecorded = t.optional(t.boolean),
}

return {
    ActionInterface = v1,
    UiComponentInterface = v2,
    SduiTemplateInterface = Cryo.Dictionary.join(
        v2,
        {componentType = t.optional(t.string)}
    ),
}