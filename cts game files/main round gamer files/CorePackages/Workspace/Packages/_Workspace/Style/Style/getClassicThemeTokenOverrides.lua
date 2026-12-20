-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.getClassicThemeTokenOverrides
-- Decompile time: 1.88 ms

local Parent = (script:FindFirstAncestor("Style")).Parent
local Foundation = require(Parent.Foundation)
local ColorMode = Foundation.Enums.ColorMode
local ThemeName = Foundation.Enums.ThemeName
local u13 = {}
u13["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#137F1F")
u13["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#137F1F")
u13["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#E2F8E3")
local u23 = {}
u23["Color.ActionEmphasis.Background.Color3"] = Color3.fromHex("#12891D")
u23["Color.ActionEmphasis.Foreground.Color3"] = Color3.fromHex("#FFFFFF")
u23["Color.ActionSoftEmphasis.Background.Color3"] = Color3.fromHex("#12891D")
u23["Color.ActionSoftEmphasis.Foreground.Color3"] = Color3.fromHex("#022708")

return function(a1, a2) -- Line: 22; upvalues: ThemeName (val), ColorMode (val), u23 (val), u13 (val)
    if a1 ~= ThemeName.Classic then
        return nil
    end

    if a2 == ColorMode.Light then
        return u23
    end

    return u13
end