-- Script path: game:GetService("CoreGui").RobloxGui.Modules.LuobuWarningToast
-- Decompile time: 1.12 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local LuobuWarningToastComponent = require(script.LuobuWarningToastComponent)
local u18 = {}
u18.__index = u18

function u18.new() -- Line: 11; upvalues: u18 (val), Roact (val), LuobuWarningToastComponent (val), CoreGui (val)
    local u3 = setmetatable(
        {},
        u18
    )
    u3.element = Roact.createElement(LuobuWarningToastComponent)
    u3.root = Roact.mount(u3.element, CoreGui, "LuobuWarningToast")

    task.delay(
        10,
        function() -- Line: 18; upvalues: Roact (upval), u3 (val)
            Roact.unmount(u3.root)
        end
    )

    return u3
end

return u18.new()