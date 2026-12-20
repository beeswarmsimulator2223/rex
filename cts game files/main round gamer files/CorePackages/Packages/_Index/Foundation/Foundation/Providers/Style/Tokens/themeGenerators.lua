-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.Tokens.themeGenerators
-- Decompile time: 1.07 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ColorMode = require(Foundation.Enums.ColorMode)
local RbxDesignFoundations = require(Parent.RbxDesignFoundations)
local ThemeName = require(Foundation.Enums.ThemeName)

return {
    getGenerator = function(a1, a2) -- Line: 11; upvalues: RbxDesignFoundations (val), ThemeName (val), ColorMode (val)
        local themes = RbxDesignFoundations.themes
        local v1 = (themes[a1] or themes[ThemeName.Default])()

        if a2 == ColorMode.Light then
            return v1.Light
        end

        return v1.Dark
    end,
}