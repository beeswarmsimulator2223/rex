-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useWindowSize
-- Decompile time: 2.20 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

require(CorePackages.Workspace.Packages.Chrome)

return function(a1) -- Line: 7; upvalues: React (val)
    if a1 and a1.windowSize then
        local windowSize = a1.windowSize
        local u8, u9 = React.useState(windowSize:get())
        local useEffect = React.useEffect
        local v1 = {a1.id}

        useEffect(
            function() -- Line: 13; upvalues: windowSize (val), u9 (val), u8 (val)
                local u4 = windowSize:connect(function() -- Line: 14; upvalues: u9 (upval), windowSize (upval)
                    u9(windowSize:get())
                end)

                if u8 ~= windowSize:get() then
                    u9(windowSize:get())
                end

                return function() -- Line: 22; upvalues: u4 (val)
                    u4:disconnect()
                end
            end,
            v1
        )

        return u8
    end

    warn("windowSize object not found")

    return UDim2.new()
end