-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button["IconButton.bench"]
-- Decompile time: 1.42 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local IconButton = require(Parent_3.IconButton)
local describe = (require(Parent_2.Dev.JestGlobals)).describe
local benchmarks = require(Parent.Utility.benchmarks)
local mountComponentTimes = benchmarks.mountComponentTimes
local scrollComponentTimes = benchmarks.scrollComponentTimes
local u26 = React.createElement(
    IconButton,
    {
        icon = "rbxassetid://7173696656978",
        onActivated = function() -- Line: 17
        end,
    }
)

describe(
    "IconButton",
    function() -- Line: 21; upvalues: mountComponentTimes (val), u26 (val), scrollComponentTimes (val)
        mountComponentTimes(u26, 1000, "IconButton")
        scrollComponentTimes(u26, 1000, "IconButton")
    end
)