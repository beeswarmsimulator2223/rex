-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing["GraphingExamples.storybook"]
-- Decompile time: 0.44 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)

return {
    name = "Graphing Examples",
    storyRoots = {Graphing.Stories},
    roact = React,
    reactRoblox = ReactRoblox,
}