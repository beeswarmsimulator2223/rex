-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunk
-- Decompile time: 3.20 ms

local v1 = {}
local ThunkTag = (require(script.Parent.Symbols.Symbol)).named("ThunkTag")

function v1.middleware(a1) -- Line: 16; upvalues: ThunkTag (val)
    local u4 = a1 or {}
    return function(a1, a2) -- Line: 19; upvalues: ThunkTag (upval), u4 (ref)
        return function(a1_2) -- Line: 24; upvalues: ThunkTag (upval), u4 (upval), a2 (val), a1 (val)
            local v1

            if a1_2[ThunkTag] ~= true then
                return a1(a1_2)
            end

            local v2 = {}

            for k, v in pairs(a1_2.requiredServices) do
                v1 = u4[v]

                if v1 == nil then
                    error(("Service with key %s is a dependency but was not provided"):format((tostring(v))))
                end

                v2[v] = v1
            end

            return a1_2(a2, v2)
        end
    end
end

function v1.new(a1, a2, a3) -- Line: 52; upvalues: ThunkTag (val)
    assert(typeof(a1) == "string", "Bad arg #1: name must be a string")

    local v1 = true

    if a2 ~= nil then
        v1 = typeof(a2) == "table"
    end

    assert(v1, "Bad arg #2: requiredServices must be a table or nil")
    assert(typeof(a3) == "function", "Bad arg #3: onInvoke must be a function")

    return (setmetatable(
        {[ThunkTag] = true, ["type"] = a1, ["requiredServices"] = a2 or {}},
        {
            __call = function(a1, ...) -- Line: 67; upvalues: a3 (val)
                return a3(...)
            end,
        }
    ))
end

function v1.test(a1, a2, a3) -- Line: 73; upvalues: ThunkTag (val)
    local v1, v2, v3
    local v4 = false

    if typeof(a1) == "table" then
        v4 = a1[ThunkTag] == true
    end

    assert(v4, "Test Error - Bad arg #1: Must provide a valid thunk")

    if not (#a1.requiredServices > 0) then
        v1, v2, v3 = a1, a2, a3
    else
        v3, v1, v2 = a3, a1, a2

        for i, v in ipairs(a1.requiredServices) do
            assert(v3[v] ~= nil, "Test Error - Bad arg #3: Missing required service " .. (tostring(v)))
        end
    end

    return v1(v2, v3)
end

return v1