-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.testHook
-- Decompile time: 1.01 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local ReactRoblox = require(VirtualEvents.Parent.ReactRoblox)
local withMockProviders = require(VirtualEvents.withMockProviders)

return function(a1)
    -- Line: 7
    -- upvalues: ReactRoblox (val), withMockProviders (val), React (val)
    -- types: a1: function
    local u7 = ReactRoblox.createRoot((Instance.new("ScreenGui")))
    local u15 = withMockProviders({
        HookTester = React.createElement(function() -- Line: 11; upvalues: a1 (val)
            a1()
            return nil
        end),
    })

    ReactRoblox.act(function() -- Line: 20; upvalues: u7 (val), u15 (val)
        u7:render(u15)
    end)
end