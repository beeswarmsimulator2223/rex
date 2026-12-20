-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpSignals.HttpSignals.fetch
-- Decompile time: 1.29 ms

local Parent_2 = script.Parent.Parent
local createSignal = (require(Parent_2.Signals)).createSignal

require(script.Parent.types)

local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 16; upvalues: createSignal (val), HttpService (val)
    local v1, u4 = createSignal(function() -- Line: 17
        return {status = "pending"}
    end)
    local u9 = HttpService:RequestInternal(a1)

    u9:Start(function(a1, a2) -- Line: 23; upvalues: u4 (val); types: a1: boolean
        if a1 then
            u4({status = "success", data = a2})
            return
        end

        u4({status = "error", error = a2})
    end)

    return v1,
        function() -- Line: 31; upvalues: u9 (val)
            u9:Cancel()
        end
end