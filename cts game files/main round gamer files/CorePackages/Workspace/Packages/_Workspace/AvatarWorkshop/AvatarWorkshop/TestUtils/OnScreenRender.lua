-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.OnScreenRender
-- Decompile time: 3.22 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
require(Parent.React)

local ReactTestingLibrary = require(Parent.Dev.ReactTestingLibrary)
local render = ReactTestingLibrary.render
local act = ReactTestingLibrary.act
local CoreGui = game:GetService("CoreGui")
local u20 = {}

return {
    render = function(a1, a2, a3)
        -- Line: 29
        -- upvalues: CoreGui (val), u20 (val), render (val), act (val)
        -- types: a2: number?, a3: number?
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Parent = CoreGui

        table.insert(u20, ScreenGui)

        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.fromOffset(a2 or 1000, a3 or 600)
        Frame.Parent = ScreenGui
        local v1 = render(
            a1,
            {container = Frame}
        )

        act(function() -- Line: 43
            task.wait()
        end)

        act(function() -- Line: 46
            task.wait()
        end)

        return v1
    end,
    cleanup = function() -- Line: 53; upvalues: u20 (val)
        for i, j in u20 do
            j:Destroy()
        end

        table.clear(u20)
    end,
}