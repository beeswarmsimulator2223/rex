-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Interactable.getStateLayerStyle
-- Decompile time: 1.07 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local ControlState = require(Foundation.Enums.ControlState)

function guiStateToStateLayer(a1) -- Line: 15; upvalues: ControlState (val)
    if a1 == ControlState.Pressed or a1 == ControlState.SelectedPressed then
        return "Press"
    end

    if a1 == ControlState.Hover then
        return "Hover"
    end

    return "Idle"
end

function stateLayerModeToTokenNamespace(a1) -- Line: 27; upvalues: StateLayerMode (val), ColorNamespace (val)
    if a1 == StateLayerMode.Default then
        return ColorNamespace.Color
    end

    if a1 == StateLayerMode.Inverse then
        return ColorNamespace.Inverse
    end

    if a1 == StateLayerMode.Light then
        return ColorNamespace.LightMode
    end

    if a1 == StateLayerMode.Dark then
        return ColorNamespace.DarkMode
    end

    return ColorNamespace.Color
end

return function(a1, a2, a3) -- Line: 41
    local v1 = stateLayerModeToTokenNamespace(a2)
    local v2 = guiStateToStateLayer(a3)

    return a1[v1].State[v2]
end