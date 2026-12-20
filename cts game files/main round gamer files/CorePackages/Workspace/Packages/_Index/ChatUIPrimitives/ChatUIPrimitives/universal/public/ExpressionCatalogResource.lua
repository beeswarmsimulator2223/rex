-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.public.ExpressionCatalogResource
-- Decompile time: 0.70 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Signals = require(Parent.Signals)

require(ChatUIPrimitives.UniversalMessage.Types)

local createExpressionCatalogResource = require(ChatUIPrimitives.createExpressionCatalogResource)

local function noop() -- Line: 15
end

return {
    create = function(a1) -- Line: 17; upvalues: createExpressionCatalogResource (val); types: a1: function
        return createExpressionCatalogResource(a1)
    end,
    createStatic = function(a1) -- Line: 21; upvalues: Signals (val), noop (val)
        return {
            getCatalog = Signals.createComputed(function(a1_2) -- Line: 22; upvalues: a1 (val)
                return a1
            end),
            acquire = noop,
            release = noop,
        }
    end,
}