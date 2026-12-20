-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer
-- Decompile time: 0.83 ms

return {
    Constants = require(script.Constants),
    DrawerContainer = require(script.Components.DrawerContainer),
    Hooks = {
        useDrawerVisible = require(script.Hooks.useDrawerVisible),
        useSetDrawerVisible = require(script.Hooks.useSetDrawerVisible),
        useDrawerShouldMount = require(script.Hooks.useDrawerShouldMount),
        useDrawerAnimating = require(script.Hooks.useDrawerAnimating),
        useSetDrawerAnimating = require(script.Hooks.useSetDrawerAnimating),
    },
    Stores = {GetDrawerVisibleStore = require(script.Stores.GetDrawerVisibleStore)},
    ["jest.config"] = script["jest.config"],
}