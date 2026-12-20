-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.getExpressionCooldownStore
-- Decompile time: 0.89 ms

local createExpressionCooldownStore = require(script.Parent.createExpressionCooldownStore)
local expressionCooldownStore = require(script.Parent.expressionCooldownStore)
local u10 = {}

return {
    getExpressionCooldownStore = function(a1)
        -- Line: 12
        -- upvalues: expressionCooldownStore (val), u10 (val), createExpressionCooldownStore (val)
        -- types: a1: string?
        if a1 == nil then
            return expressionCooldownStore
        end

        local v1 = u10[a1]

        if v1 == nil then
            u10[a1] = (createExpressionCooldownStore())
        end

        return v1
    end,
    _resetForTesting = function() -- Line: 25; upvalues: expressionCooldownStore (val), u10 (val)
        expressionCooldownStore._resetForTesting()
        table.clear(u10)
    end,
}