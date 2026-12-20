-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Actions.SetLuauHeapState
-- Decompile time: 0.36 ms

local Action = require(script.Parent.Parent.Action)
require(script.Parent.Parent.Components.LuauHeap.LuauHeapTypes)

return Action(
    script.Name,
    function(a1, a2) -- Line: 8; types: a1: boolean
        return {isClientState = a1, sessionState = a2}
    end
)