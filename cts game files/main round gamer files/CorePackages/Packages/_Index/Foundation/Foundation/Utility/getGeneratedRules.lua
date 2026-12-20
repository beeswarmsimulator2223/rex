-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getGeneratedRules
-- Decompile time: 10.67 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.ColorMode)

local Device = require(Foundation.Enums.Device)
local Flags = require(Foundation.Utility.Flags)
local FontName = require(Foundation.Enums.FontName)
local ThemeName = require(Foundation.Enums.ThemeName)
local TypographyVariants = require(Foundation.Generated.StyleRules.TypographyVariants)
local u30 = {}

function u30.Common() -- Line: 16; upvalues: Foundation (val)
    return require(Foundation.Generated.StyleRules.CommonAttribute)
end

function u30.Console() -- Line: 19; upvalues: Foundation (val)
    return require(Foundation.Generated.StyleRules.ConsoleAttribute)
end

function u30.Desktop() -- Line: 22; upvalues: Foundation (val)
    return require(Foundation.Generated.StyleRules.DesktopAttribute)
end

local u34 = {}
u34[ThemeName.Christmas2026] = {
    Dark = function() -- Line: 29; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Christmas2026.DarkAttribute)
    end,
    Light = function() -- Line: 32; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Christmas2026.LightAttribute)
    end,
}
u34[ThemeName.CircuitRush] = {
    Dark = function() -- Line: 37; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.CircuitRush.DarkAttribute)
    end,
    Light = function() -- Line: 40; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.CircuitRush.LightAttribute)
    end,
}
u34[ThemeName.Classic] = {
    Dark = function() -- Line: 45; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Classic.DarkAttribute)
    end,
    Light = function() -- Line: 48; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Classic.LightAttribute)
    end,
}
u34[ThemeName.CosmicDust] = {
    Dark = function() -- Line: 53; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.CosmicDust.DarkAttribute)
    end,
    Light = function() -- Line: 56; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.CosmicDust.LightAttribute)
    end,
}
u34[ThemeName.Default] = {
    Dark = function() -- Line: 61; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Default.DarkAttribute)
    end,
    Light = function() -- Line: 64; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Default.LightAttribute)
    end,
}
u34[ThemeName.ElectricLime] = {
    Dark = function() -- Line: 69; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.ElectricLime.DarkAttribute)
    end,
    Light = function() -- Line: 72; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.ElectricLime.LightAttribute)
    end,
}
u34[ThemeName.Halloween2026] = {
    Dark = function() -- Line: 77; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Halloween2026.DarkAttribute)
    end,
    Light = function() -- Line: 80; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Halloween2026.LightAttribute)
    end,
}
u34[ThemeName.HyperPlum] = {
    Dark = function() -- Line: 85; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.HyperPlum.DarkAttribute)
    end,
    Light = function() -- Line: 88; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.HyperPlum.LightAttribute)
    end,
}
u34[ThemeName.InfernoBlast] = {
    Dark = function() -- Line: 93; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.InfernoBlast.DarkAttribute)
    end,
    Light = function() -- Line: 96; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.InfernoBlast.LightAttribute)
    end,
}
u34[ThemeName.Kids] = {
    Dark = function() -- Line: 101; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Kids.DarkAttribute)
    end,
    Light = function() -- Line: 104; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Kids.LightAttribute)
    end,
}
u34[ThemeName.KineticEnergy] = {
    Dark = function() -- Line: 109; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.KineticEnergy.DarkAttribute)
    end,
    Light = function() -- Line: 112; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.KineticEnergy.LightAttribute)
    end,
}
u34[ThemeName.LavaGlow] = {
    Dark = function() -- Line: 117; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.LavaGlow.DarkAttribute)
    end,
    Light = function() -- Line: 120; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.LavaGlow.LightAttribute)
    end,
}
u34[ThemeName.NebulaDrift] = {
    Dark = function() -- Line: 125; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.NebulaDrift.DarkAttribute)
    end,
    Light = function() -- Line: 128; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.NebulaDrift.LightAttribute)
    end,
}
u34[ThemeName.NitroFrost] = {
    Dark = function() -- Line: 133; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.NitroFrost.DarkAttribute)
    end,
    Light = function() -- Line: 136; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.NitroFrost.LightAttribute)
    end,
}
u34[ThemeName.PixelPop] = {
    Dark = function() -- Line: 141; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.PixelPop.DarkAttribute)
    end,
    Light = function() -- Line: 144; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.PixelPop.LightAttribute)
    end,
}
u34[ThemeName.PolarFreeze] = {
    Dark = function() -- Line: 149; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.PolarFreeze.DarkAttribute)
    end,
    Light = function() -- Line: 152; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.PolarFreeze.LightAttribute)
    end,
}
u34[ThemeName.QuantumPulse] = {
    Dark = function() -- Line: 157; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.QuantumPulse.DarkAttribute)
    end,
    Light = function() -- Line: 160; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.QuantumPulse.LightAttribute)
    end,
}
u34[ThemeName.StarBurst] = {
    Dark = function() -- Line: 165; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.StarBurst.DarkAttribute)
    end,
    Light = function() -- Line: 168; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.StarBurst.LightAttribute)
    end,
}
u34[ThemeName.SuperCharge] = {
    Dark = function() -- Line: 173; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.SuperCharge.DarkAttribute)
    end,
    Light = function() -- Line: 176; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.SuperCharge.LightAttribute)
    end,
}
local BuilderSans = FontName.BuilderSans
local u112 = {}
u112[FontName.BuilderSans] = {
    Desktop = function() -- Line: 186; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Typography.BuilderSans.DesktopAttribute)
    end,
    Console = function() -- Line: 189; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Typography.BuilderSans.ConsoleAttribute)
    end,
}
u112[FontName.Cartoon] = {
    Desktop = function() -- Line: 194; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Typography.Cartoon.DesktopAttribute)
    end,
    Console = function() -- Line: 197; upvalues: Foundation (val)
        return require(Foundation.Generated.StyleRules.Typography.Cartoon.ConsoleAttribute)
    end,
}

return function(a1, a2, a3)
    -- Line: 203
    -- upvalues: ThemeName (val), u30 (val), u34 (val), Device (val), Flags (val), TypographyVariants (val)
    -- upvalues: BuilderSans (val), u112 (val)
    local Default = a1 or ThemeName.Default
    local v1 = u30.Common()
    local v2 = u34[Default] or u34[ThemeName.Default]
    local v3 = v2[a2]()
    local v4 = if a3 ~= Device.Console then
        u30[Device.Desktop]()
    else
        if Flags.FoundationDisableTokenScaling then
            u30[Device.Desktop]()
        else
            u30[Device.Console]()

    if v3 and v4 and v1 then
        local v5 = table.clone(v4)

        for i, j in v1 do
            v5[i] = j
        end

        for k, n in v3 do
            v5[k] = n
        end

        local v6 = TypographyVariants[Default] or BuilderSans
        local v7 = u112[v6] or u112[BuilderSans]
        local Console = if a3 ~= Device.Console then
            Device.Desktop
        else
            if Flags.FoundationDisableTokenScaling then Device.Desktop else Device.Console
        local v8 = v7[Console]

        if v8 then
            local v9 = v8()

            if v9 then
                for m, i5 in v9 do
                    v5[m] = i5
                end
            end
        end

        return v5
    end

    return {}
end