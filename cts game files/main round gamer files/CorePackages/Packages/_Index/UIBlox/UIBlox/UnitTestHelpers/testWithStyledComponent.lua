-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.UnitTestHelpers.testWithStyledComponent
-- Decompile time: 2.46 ms

local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent
local Parent = Parent_3.Parent
local Roact = require(Parent.Roact)
local dumpInstanceTree = require(Parent_2.dumpInstanceTree)
local mockStyleComponent = require(Parent_3.Utility.mockStyleComponent)

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: Roact (val), mockStyleComponent (val), HttpService (val), CoreGui (val), dumpInstanceTree (val)
    local v1 = Roact.createElement(
        "ScreenGui",
        {ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
        {
            StyleProvider = mockStyleComponent({TestComponent = Roact.createElement(a1, a2)}),
        }
    )
    local v2 = ("TestApp-%s"):format((HttpService:GenerateGUID()))
    local v3 = Roact.mount(v1, CoreGui, v2)
    local u36 = ("game.CoreGui.%s.Children.TestComponent"):format(v2)
    local success, err = pcall(function() -- Line: 46; upvalues: a3 (val), u36 (val)
        a3(u36)
    end)

    if not success then
        print("Test instance tree:")
        dumpInstanceTree(CoreGui:FindFirstChild(v2))
        print("Test instance tree end\n")
    end

    Roact.unmount(v3)

    if not success then
        error(err)
    end
end