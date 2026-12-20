-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu
-- Decompile time: 0.42 ms

local Components = require(script.Components)
return {
    openPlayerContextualMenu = require(script.openPlayerContextualMenu),
    Component = Components.PlayerContextualMenu,
    installReducer = require(script.Reducers.installReducer),
    ["jest.config"] = script["jest.config"],
}