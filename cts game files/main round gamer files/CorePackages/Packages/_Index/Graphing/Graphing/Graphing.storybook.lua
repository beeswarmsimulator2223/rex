-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing["Graphing.storybook"]
-- Decompile time: 0.60 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)

return {
    name = "Graphing",
    storyRoots = {Graphing.Components},
    roact = React,
    reactRoblox = ReactRoblox,
}