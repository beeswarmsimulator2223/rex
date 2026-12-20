-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.getPolicyImplementations.fromStaticSource
-- Decompile time: 0.66 ms

local function noOpt() -- Line: 1
end

return function() -- Line: 3; upvalues: noOpt (val)
    return function(a1) -- Line: 4; upvalues: noOpt (upval)
        assert(a1, "expected externalPolicy")
        return {
            read = function() -- Line: 8; upvalues: a1 (val)
                return a1
            end,
            onPolicyChanged = function(a1) -- Line: 12; upvalues: noOpt (upval)
                local v1 = a1 or noOpt
                return Instance.new("BindableEvent").Event:Connect(v1)
            end,
        }
    end
end