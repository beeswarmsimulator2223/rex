-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Tokens.dependencies
-- Decompile time: 1.82 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent.Parent
local Foundation = require(Parent_2.Foundation)
local RbxDesignFoundationsV1 = require(Parent_2.RbxDesignFoundationsV1)
local Constants = require(Parent.Constants)
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

local function createFoundationTokens(a1) -- Line: 16; upvalues: Foundation (val), Device (val)
    return function(a1_2) -- Line: 17; upvalues: Foundation (upval), a1 (val), Device (upval); types: a1_2: number
        return Foundation.Utility.getTokens(a1, Device.Desktop, a1_2)
    end
end

return {
    GetTokenGenerators = function(a1) -- Line: 23; upvalues: Constants (val), RbxDesignFoundationsV1 (val)
        local v1 = a1:lower()

        if v1 == Constants.ThemeName.Dark:lower() then
            return RbxDesignFoundationsV1.tokens.Common.Builder.Dark
        end

        if v1 == Constants.ThemeName.Light:lower() then
            return RbxDesignFoundationsV1.tokens.Common.Builder.Light
        end

        return nil
    end,
    GetFoundationTokens = function(a1) -- Line: 33; upvalues: Constants (val), ColorMode (val), Foundation (val), Device (val)
        local v1 = a1:lower()

        if v1 == Constants.ThemeName.Dark:lower() then
            local Dark = ColorMode.Dark
            return function(a1)
                -- Line: 17
                -- upvalues: Foundation (upval), Dark (val), Device (upval)
                -- types: a1: number
                return Foundation.Utility.getTokens(Dark, Device.Desktop, a1)
            end
        end

        if v1 ~= Constants.ThemeName.Light:lower() then
            return nil
        end

        local Light = ColorMode.Light

        return function(a1)
            -- Line: 17
            -- upvalues: Foundation (upval), Light (val), Device (upval)
            -- types: a1: number
            return Foundation.Utility.getTokens(Light, Device.Desktop, a1)
        end
    end,
}