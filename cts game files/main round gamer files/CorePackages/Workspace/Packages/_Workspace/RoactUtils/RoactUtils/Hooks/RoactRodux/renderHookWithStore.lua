-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.RoactRodux.renderHookWithStore
-- Decompile time: 4.41 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local RoactRodux = require(Parent.RoactRodux)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local act = ReactRoblox.act

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: React (val), RoactRodux (val), ReactRoblox (val), act (val)
    -- types: a2: function
    local u3 = {}

    local function u4(a1) -- Line: 15; upvalues: u3 (val), a2 (val)
        u3.current = a2(a1)
        return nil
    end

    local function createRootElement(a1_2)
        -- Line: 20
        -- upvalues: React (upval), u4 (val), a1 (val), RoactRodux (upval)
        local v1 = React.createElement(u4, a1_2)

        if a1 ~= nil then
            v1 = React.createElement(
                RoactRodux.StoreProvider,
                {store = a1},
                {Wrapper = v1}
            )
        end

        return v1
    end

    local u12 = ReactRoblox.createRoot((Instance.new("Frame")))

    act(function() -- Line: 35; upvalues: u12 (val), createRootElement (val), a3 (val)
        u12:render(
            (createRootElement(
                a3 or {}
            ))
        )
    end)

    return {
        result = u3,
        rerender = function(a1) -- Line: 39; upvalues: act (upval), u12 (val), createRootElement (val)
            act(function() -- Line: 40; upvalues: u12 (upval), createRootElement (upval), a1 (val)
                u12:render((createRootElement(a1)))
            end)
        end,
        cleanup = function() -- Line: 45; upvalues: u12 (val)
            u12:unmount()
        end,
    }
end