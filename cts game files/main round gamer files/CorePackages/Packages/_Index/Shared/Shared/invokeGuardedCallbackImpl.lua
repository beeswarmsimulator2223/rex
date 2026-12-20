-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.invokeGuardedCallbackImpl
-- Decompile time: 1.25 ms

local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local describeError = (require(script.Parent["ErrorHandling.roblox"])).describeError

return function(a1, a2, a3, a4, ...) -- Line: 19; upvalues: ReactGlobals (val), describeError (val)
    local v1
    local v2 = nil

    if ReactGlobals.__YOLO__ then
        v1 = true

        if a4 ~= nil then
            a3(a4, ...)
        else
            a3(...)
        end
    elseif a4 ~= nil then
        local success_2, result_2 = xpcall(a3, describeError, a4, ...)
        v1 = success_2
        v2 = result_2
    else
        local success, result = xpcall(a3, describeError, ...)
        v1 = success
        v2 = result
    end

    if not v1 then
        a1.onError(v2)
    end
end