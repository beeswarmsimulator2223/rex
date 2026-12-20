-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.RNAdapterThunk
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("NavigationRodux").Parent
local ArgCheck = require(Parent.ArgCheck)
local v1 = {}
local RNAdapterThunkTag = require(Parent.AppCommonLib).Symbol.named("RNAdapterThunkTag")

function v1.middleware(a1) -- Line: 19; upvalues: ArgCheck (val), RNAdapterThunkTag (val)
    ArgCheck.isType(a1, "function", "rnDispatcher")
    return function(a1_2, a2) -- Line: 22; upvalues: RNAdapterThunkTag (upval), a1 (val)
        return function(a1_3) -- Line: 23; upvalues: RNAdapterThunkTag (upval), a2 (val), a1 (upval), a1_2 (val)
            if typeof(a1_3) == "table" and a1_3[RNAdapterThunkTag] == true then
                return a1_3(a2, a1)
            end

            return a1_2(a1_3)
        end
    end
end

function v1.new(a1, a2) -- Line: 33; upvalues: ArgCheck (val), RNAdapterThunkTag (val)
    ArgCheck.isNonEmptyString(a1, "name")
    ArgCheck.isType(a2, "function", "onInvoke")

    return (setmetatable(
        {[RNAdapterThunkTag] = true, ["type"] = a1},
        {
            __call = function(a1, ...) -- Line: 41; upvalues: a2 (val)
                a2(...)
            end,
        }
    ))
end

function v1.test(a1, a2, a3) -- Line: 47; upvalues: ArgCheck (val), RNAdapterThunkTag (val)
    local assert = ArgCheck.assert
    local v1 = false

    if type(a1) == "table" then
        v1 = a1[RNAdapterThunkTag] == true
    end

    assert(v1, "'thunk' must be a valid RNAdapterThunk")

    return a1(a2, a3)
end

function v1.is(a1) -- Line: 56; upvalues: RNAdapterThunkTag (val)
    if type(a1) == "table" then
        return a1[RNAdapterThunkTag] == true
    end

    return false
end

return v1