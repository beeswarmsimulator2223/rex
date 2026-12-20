-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu
-- Decompile time: 0.50 ms

local BaseMenu = require(script.BaseMenu)
local BaseMenuContext = require(script.BaseMenuContext)
local BaseMenuGroup = require(script.BaseMenuGroup)

return {
    Root = BaseMenu,
    Item = require(script.BaseMenuItem),
    Context = BaseMenuContext,
    Group = BaseMenuGroup,
}