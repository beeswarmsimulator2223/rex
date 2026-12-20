-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.UnitTestHelpers.testWithComponent
-- Decompile time: 2.36 ms

local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local Roact = require(Parent.Roact)
local dumpInstanceTree = require(Parent_2.dumpInstanceTree)

local function TestApp(a1) -- Line: 34; upvalues: Roact (val)
    return Roact.createElement(
        "ScreenGui",
        {ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
        a1[Roact.Children]
    )
end

return function(a1, a2)
    -- Line: 40
    -- upvalues: Roact (val), TestApp (val), FoundationProvider (val), HttpService (val), CoreGui (val)
    -- upvalues: dumpInstanceTree (val)
    local v1 = Roact.createElement(
        TestApp,
        nil,
        {
            FoundationProvider = Roact.createElement(
                FoundationProvider,
                {theme = "Dark"},
                {TestComponent = a1}
            ),
        }
    )
    local v2 = ("TestApp-%s"):format((HttpService:GenerateGUID(false)))
    local v3 = Roact.mount(v1, CoreGui, v2)
    local u33 = ("game.CoreGui.%s.TestComponent"):format(v2)
    local success, err = pcall(function() -- Line: 51; upvalues: a2 (val), u33 (val)
        a2(u33)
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