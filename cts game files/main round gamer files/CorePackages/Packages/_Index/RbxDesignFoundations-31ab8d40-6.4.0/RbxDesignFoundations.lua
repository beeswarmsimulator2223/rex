-- Script path: game:GetService("CorePackages").Packages._Index["RbxDesignFoundations-31ab8d40-6.4.0"].RbxDesignFoundations
-- Decompile time: 1.34 ms

local Default = require(script.Default)
local enums = require(script.enums)

require(script.types)

return {
    ColorMode = enums.ColorMode,
    Theme = enums.Theme,
    themes = {
        Christmas2026 = function() -- Line: 17
            return require(script.Christmas2026)
        end,
        CircuitRush = function() -- Line: 20
            return require(script.CircuitRush)
        end,
        Classic = function() -- Line: 23
            return require(script.Classic)
        end,
        CosmicDust = function() -- Line: 26
            return require(script.CosmicDust)
        end,
        Default = function() -- Line: 29; upvalues: Default (val)
            return Default
        end,
        ElectricLime = function() -- Line: 32
            return require(script.ElectricLime)
        end,
        Halloween2026 = function() -- Line: 35
            return require(script.Halloween2026)
        end,
        HyperPlum = function() -- Line: 38
            return require(script.HyperPlum)
        end,
        InfernoBlast = function() -- Line: 41
            return require(script.InfernoBlast)
        end,
        Kids = function() -- Line: 44
            return require(script.Kids)
        end,
        KineticEnergy = function() -- Line: 47
            return require(script.KineticEnergy)
        end,
        LavaGlow = function() -- Line: 50
            return require(script.LavaGlow)
        end,
        NebulaDrift = function() -- Line: 53
            return require(script.NebulaDrift)
        end,
        NitroFrost = function() -- Line: 56
            return require(script.NitroFrost)
        end,
        PixelPop = function() -- Line: 59
            return require(script.PixelPop)
        end,
        PolarFreeze = function() -- Line: 62
            return require(script.PolarFreeze)
        end,
        QuantumPulse = function() -- Line: 65
            return require(script.QuantumPulse)
        end,
        StarBurst = function() -- Line: 68
            return require(script.StarBurst)
        end,
        SuperCharge = function() -- Line: 71
            return require(script.SuperCharge)
        end,
    },
}