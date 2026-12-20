-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control["Interactable.bench"]
-- Decompile time: 1.10 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Interactable = require(Parent_3.Interactable)
local describe = (require(Parent_2.Dev.JestGlobals)).describe
local benchmarks = require(Parent.Utility.benchmarks)
local mountComponentTimes = benchmarks.mountComponentTimes
local scrollComponentTimes = benchmarks.scrollComponentTimes
local u26 = Roact.createElement(
    Interactable,
    {
        onStateChanged = function() -- Line: 17
        end,
    }
)

describe(
    "Interactable",
    function() -- Line: 20; upvalues: mountComponentTimes (val), u26 (val), scrollComponentTimes (val)
        mountComponentTimes(u26, 100, "Interactable")
        scrollComponentTimes(u26, 100, "Interactable")
    end
)