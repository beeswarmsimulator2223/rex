-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Slider["ContextualSlider.bench"]
-- Decompile time: 1.93 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ContextualSlider = require(Parent_3.ContextualSlider)
local SystemSlider = require(Parent_3.SystemSlider)
local describe = require(Parent_2.Dev.JestGlobals).describe
local benchmarks = require(Parent.Utility.benchmarks)
local mountComponentTimes = benchmarks.mountComponentTimes
local scrollComponentTimes = benchmarks.scrollComponentTimes
local u29 = React.createElement(
    ContextualSlider,
    {
        min = 0,
        max = 100,
        value = 0,
        onValueChanged = function() -- Line: 21
        end,
    }
)
local u34 = React.createElement(
    SystemSlider,
    {
        min = 0,
        max = 100,
        value = 0,
        onValueChanged = function() -- Line: 27
        end,
    }
)

describe(
    "ContextualSlider",
    function() -- Line: 30; upvalues: mountComponentTimes (val), u29 (val), scrollComponentTimes (val)
        mountComponentTimes(u29, 100, "ContextualSlider")
        scrollComponentTimes(u29, 100, "ContextualSlider")
    end
)

describe(
    "SystemSlider",
    function() -- Line: 34; upvalues: mountComponentTimes (val), u34 (val), scrollComponentTimes (val)
        mountComponentTimes(u34, 100, "SystemSlider")
        scrollComponentTimes(u34, 100, "SystemSlider")
    end
)