-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetUploadStore.createUploadStore
-- Decompile time: 1.77 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 31; upvalues: createSignal (val)
    local Idle_2, Idle = createSignal("Idle")
    local v1, u7 = createSignal(nil)
    local v2, u11 = createSignal(nil)

    return {
        getState = Idle_2,
        getErrorKind = v1,
        getUploadedMoment = v2,
        setUploading = function() -- Line: 36; upvalues: Idle (val), u7 (val), u11 (val)
            Idle("Uploading")
            u7(nil)
            u11(nil)
        end,
        setSuccess = function(a1) -- Line: 42; upvalues: Idle (val), u7 (val), u11 (val)
            Idle("Success")
            u7(nil)
            u11(a1)
        end,
        setFailed = function(a1) -- Line: 48; upvalues: Idle (val), u7 (val), u11 (val); types: a1: string
            Idle("Failed")
            u7(a1)
            u11(nil)
        end,
        reset = function() -- Line: 54; upvalues: Idle (val), u7 (val), u11 (val)
            Idle("Idle")
            u7(nil)
            u11(nil)
        end,
    }
end