-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useMappedObservableValueBinding
-- Decompile time: 1.11 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

require(ChromeShared.Service.ChromeUtils)

return function(a1, a2) -- Line: 7; upvalues: React (val); types: a2: function?
    if not a1 then
        warn("observableValue undefined")
        return React.useBinding(nil)
    end

    local u11 = if not a2 then
        function(a1) -- Line: 17; types: a1: userdata
            return a1
        end
    else
        a2
    local v1, u22 = React.useBinding(u11(a1:get()))
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 24; upvalues: a1 (val), u22 (val), u11 (ref)
            local u4 = a1:connect(function() -- Line: 25; upvalues: u22 (upval), u11 (upval), a1 (upval)
                u22(u11(a1:get()))
            end)
            u22(u11(a1:get()))

            return function() -- Line: 31; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v2
    )

    return v1
end