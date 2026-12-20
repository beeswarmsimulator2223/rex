-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useMappedObservableValue
-- Decompile time: 1.60 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

require(ChromeShared.Service.ChromeUtils)

return function(a1, a2) -- Line: 11; upvalues: React (val); types: a2: function
    if not a1 then
        warn("observableValue undefined")
        return nil
    end

    local u13, u14 = React.useState(a2(a1:get()))
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), u14 (val), a2 (val), u13 (val)
            local u4 = a1:connect(function() -- Line: 19; upvalues: u14 (upval), a2 (upval), a1 (upval)
                u14(a2(a1:get()))
            end)
            local v1 = a2(a1:get())

            if u13 ~= v1 then
                u14(v1)
            end

            return function() -- Line: 28; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v1
    )

    return u13
end