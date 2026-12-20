-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Hooks.useNavBarSize
-- Decompile time: 0.78 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local FFlagIncreaseAppNavbarWidth = require(Parent_2.Flags.FFlagIncreaseAppNavbarWidth)

return function() -- Line: 10; upvalues: useStyle (val), FFlagIncreaseAppNavbarWidth (val)
    local Tokens = useStyle().Tokens

    if FFlagIncreaseAppNavbarWidth then
        return Tokens.Size.Size_1800
    end

    return Tokens.Size.Size_1600
end