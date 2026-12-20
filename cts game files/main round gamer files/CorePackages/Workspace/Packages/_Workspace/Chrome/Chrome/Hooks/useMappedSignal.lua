-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.Hooks.useMappedSignal
-- Decompile time: 2.58 ms

local Chrome = script:FindFirstAncestor("Chrome")
local Parent = Chrome.Parent
local React = require(Parent.React)

require(Chrome.Common.Types)

return function(a1) -- Line: 11; upvalues: React (val)
    local u9, u10 = React.useState(if a1 ~= nil then a1:get() else nil)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 14; upvalues: a1 (val), u10 (val), u9 (val)
            if a1 == nil then
                return
            end

            local u5 = a1:connect(function(a1) -- Line: 19; upvalues: u10 (upval)
                u10(a1)
            end)

            if u9 ~= a1:get() then
                u10(a1:get())
            end

            return function() -- Line: 29; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v1
    )

    return u9
end