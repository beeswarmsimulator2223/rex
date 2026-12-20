-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Utilities.setAndForwardRef
-- Decompile time: 0.96 ms

local Parent = script.Parent.Parent.Parent
require(Parent.React)

return function(a1) -- Line: 57
    local getForwardedRef = a1.getForwardedRef
    local setLocalRef = a1.setLocalRef

    return function(a1) -- Line: 59; upvalues: getForwardedRef (val), setLocalRef (val)
        local v1 = getForwardedRef()
        setLocalRef(a1)

        if typeof(v1) == "function" then
            v1(a1)
            return
        end

        if typeof(v1) == "table" then
            v1.current = a1
        end
    end
end