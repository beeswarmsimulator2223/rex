-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.ReactSharedInternals.ReactDebugCurrentFrame
-- Decompile time: 1.31 ms

local Parent_3 = script.Parent.Parent.Parent
local ReactGlobals = require(Parent_3.ReactGlobals)
local u7 = {}
local u8 = nil

function u7.setExtraStackFrame(a1) -- Line: 19; upvalues: ReactGlobals (val), u8 (ref); types: a1: string?
    if ReactGlobals.__DEV__ then
        u8 = a1
    end
end

if ReactGlobals.__DEV__ then
    u7.getCurrentStack = nil

    function u7.getStackAddendum() -- Line: 36; upvalues: u8 (ref), u7 (val)
        local v1 = ""

        if u8 then
            v1 = v1 .. u8
        end

        local getCurrentStack = u7.getCurrentStack

        if getCurrentStack then
            v1 = v1 .. (getCurrentStack() or "")
        end

        return v1
    end
end

return u7