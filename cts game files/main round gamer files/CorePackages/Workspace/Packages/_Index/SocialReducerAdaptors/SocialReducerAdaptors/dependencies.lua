-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialReducerAdaptors.SocialReducerAdaptors.dependencies
-- Decompile time: 0.48 ms

local Parent = script.Parent.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)

return {
    Players = game:GetService("Players"),
    llama = LuaSocialLibrariesDeps.llama,
    Rodux = require(Parent.Rodux),
}