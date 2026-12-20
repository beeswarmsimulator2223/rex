-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Tests.renderHookWithProviders
-- Decompile time: 16.51 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider

return function(a1)
    -- Line: 19
    -- upvalues: ReactRoblox (val), React (val), FoundationProvider (val)
    -- types: a1: function
    local u1 = {}
    local ScreenGui = Instance.new("ScreenGui")
    local u8 = ReactRoblox.createRoot(ScreenGui)

    local function TestHarness() -- Line: 24; upvalues: u1 (val), a1 (val)
        u1.current = a1()
        return nil
    end

    ReactRoblox.act(function()
        -- Line: 29
        -- upvalues: u8 (val), React (upval), FoundationProvider (upval), TestHarness (val)
        u8:render(
            (React.createElement(
                FoundationProvider,
                {colorMode = "Dark"},
                (React.createElement(TestHarness))
            ))
        )
    end)

    return u1,
        function() -- Line: 35; upvalues: ReactRoblox (upval), u8 (val), ScreenGui (val)
            ReactRoblox.act(function() -- Line: 36; upvalues: u8 (upval)
                u8:unmount()
            end)

            ScreenGui:Destroy()
        end
end