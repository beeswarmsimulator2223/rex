-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useTypedQueryBinding
-- Decompile time: 6.87 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 9; upvalues: React (val); types: a1: string?
    local u4, u5 = React.useBinding(a1 or "")
    local u9 = React.useRef({})
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), u9 (val), u4 (val), u5 (val)
            local v1 = a1 or ""
            local current = u9.current
            local v2 = table.find(current, v1)

            if v2 ~= nil then
                for i = 1, v2 do
                    table.remove(current, 1)
                end

                return
            end

            table.clear(current)

            if u4:getValue() ~= v1 then
                u5(v1)
            end
        end,
        v1
    )

    v1 = {u5}

    return u4,
        (React.useCallback(
            function(a1) -- Line: 29; upvalues: u9 (val), u5 (val); types: a1: string
                table.insert(u9.current, a1)
                u5(a1)
            end,
            v1
        ))
end