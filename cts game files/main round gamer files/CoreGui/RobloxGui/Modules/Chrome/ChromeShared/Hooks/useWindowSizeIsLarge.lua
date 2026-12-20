-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useWindowSizeIsLarge
-- Decompile time: 1.17 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

return function(a1) -- Line: 4; upvalues: React (val)
    local u6, u7 = React.useState(a1:getIsLarge())
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 7; upvalues: a1 (val), u7 (val), u6 (val)
            local u4 = a1:connect(function() -- Line: 8; upvalues: u7 (upval), a1 (upval)
                u7(a1:getIsLarge())
            end)

            if u6 ~= a1:getIsLarge() then
                u7(a1:getIsLarge())
            end

            return function() -- Line: 16; upvalues: u4 (val)
                u4:disconnect()
            end
        end,
        v1
    )

    return u6
end