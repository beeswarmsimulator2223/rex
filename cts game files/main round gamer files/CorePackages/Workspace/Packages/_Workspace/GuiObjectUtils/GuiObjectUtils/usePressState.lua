-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GuiObjectUtils.GuiObjectUtils.usePressState
-- Decompile time: 0.35 ms

local useGuiState = require(script.Parent.useGuiState)
return function(a1) -- Line: 9; upvalues: useGuiState (val); types: a1: table
    return useGuiState(a1) == Enum.GuiState.Press
end