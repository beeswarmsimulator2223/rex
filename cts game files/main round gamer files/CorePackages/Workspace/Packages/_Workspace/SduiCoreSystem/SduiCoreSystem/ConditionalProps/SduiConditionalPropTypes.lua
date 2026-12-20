-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes
-- Decompile time: 1.95 ms

local Parent = script:FindFirstAncestor("SduiCoreSystem").Parent
local t = require(Parent.t)
local FFlagSduiConditionalPropsAppPolicyCondition = (require(Parent.SharedFlags)).FFlagSduiConditionalPropsAppPolicyCondition
local v1 = t.union(t.literal("Touch"), t.literal("Pointer"), t.literal("Directional"))

return {
    SduiConditionKey = {
        appPolicy = "appPolicy",
        friendInGame = "friendInGame",
        imageQualityLevel = "imageQualityLevel",
        isPortrait = "isPortrait",
        lastInput = "lastInput",
        maxScreenWidth = "maxScreenWidth",
        minScreenWidth = "minScreenWidth",
        performanceLevel = "performanceLevel",
        preferredInput = "preferredInput",
        isSpatial = "isSpatial",
    },
    SduiResponsiveKey = {
        imageQualityLevel = "imageQualityLevel",
        isPortrait = "isPortrait",
        lastInput = "lastInput",
        maxScreenWidth = "maxScreenWidth",
        minScreenWidth = "minScreenWidth",
        performanceLevel = "performanceLevel",
        preferredInput = "preferredInput",
        isSpatial = "isSpatial",
    },
    ConditionalPropsInterface = {
        propOverrides = t.table,
        conditions = t.optional(
            (t.interface({
                appPolicy = if not FFlagSduiConditionalPropsAppPolicyCondition then
                    nil
                else
                    t.optional(t.array(t.string)),
                imageQualityLevel = t.optional(t.string),
                isPortrait = t.optional(t.boolean),
                isSpatial = t.optional(t.boolean),
                lastInput = t.optional(v1),
                maxScreenWidth = t.optional(t.number),
                minScreenWidth = t.optional(t.number),
                performanceLevel = t.optional(t.string),
                preferredInput = t.optional(v1),
            }))
        ),
    },
}