-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Themes.getThemeFromName
-- Decompile time: 1.49 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Constants = require(Parent.Constants)
local validateTheme = require(Parent.Validator.validateTheme)
local u10 = {}
local v1 = Constants.ThemeName.Dark:lower()
u10[v1] = (require(Parent_2.DarkTheme))
v1 = Constants.ThemeName.Light:lower()
u10[v1] = (require(Parent_2.LightTheme))

return function(a1) -- Line: 15; upvalues: u10 (val), Constants (val), validateTheme (val); types: a1: string
    local v1 = nil

    if a1 ~= nil and #a1 > 0 then
        v1 = u10[a1:lower()]
    end

    if v1 == nil then
        v1 = u10[Constants.DefaultThemeName:lower()]
    end

    assert((validateTheme(v1)))

    return v1
end