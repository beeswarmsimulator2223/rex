-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button["Button.bench"]
-- Decompile time: 1.66 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Button = require(Parent_3.Button)
local describe = (require(Parent_2.Dev.JestGlobals)).describe
local benchmarks = require(Parent.Utility.benchmarks)
local mountComponentTimes = benchmarks.mountComponentTimes
local scrollComponentTimes = benchmarks.scrollComponentTimes
local u26 = React.createElement(
    Button,
    {
        text = "Button",
        onActivated = function() -- Line: 17
        end,
    }
)

describe(
    "Button",
    function() -- Line: 21; upvalues: mountComponentTimes (val), u26 (val), scrollComponentTimes (val)
        mountComponentTimes(u26, 100, "Button")
        scrollComponentTimes(u26, 100, "Button")
    end
)