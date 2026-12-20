-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useObservableValue
-- Decompile time: 1.25 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

require(ChromeShared.Service.ChromeUtils)

return function(a1) -- Line: 7; upvalues: React (val)
    if not a1 then
        warn("observableValue undefined")
        return nil
    end

    local u10, u11 = React.useState(a1:get())
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 14; upvalues: a1 (val), u11 (val), u10 (val)
            local u4 = a1:connect(function() -- Line: 15; upvalues: u11 (upval), a1 (upval)
                u11(a1:get())
            end)

            if u10 ~= a1:get() then
                u11(a1:get())
            end

            return function() -- Line: 23; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v1
    )

    return u10
end