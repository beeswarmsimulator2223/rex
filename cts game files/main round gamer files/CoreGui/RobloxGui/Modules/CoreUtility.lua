-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CoreUtility
-- Decompile time: 1.76 ms

local v1 = {}
local u6 = game:DefineFastInt("WaitForChildOfClassTimeout", 0)

if not (u6 > 0) then
    function v1.waitForChildOfClass(a1, a2) -- Line: 15
        local v1 = a1:FindFirstChildOfClass(a2)

        while true do
            if not v1 then
                v1 = v2.ChildAdded:Wait()
                continue
            end

            if v1.ClassName == a2 then
                break
            end

            v1 = v2.ChildAdded:Wait()
        end

        return v1
    end
else
    function v1.waitForChildOfClass(a1, a2) -- Line: 5; upvalues: u6 (val)
        local v1 = a1:FindFirstChildOfClass(a2)
        local v2 = tick() + u6

        while not v1 do
            if not (tick() < v2) then
                break
            end

            task.wait()

            v1 = a1:FindFirstChildOfClass(a2)
        end

        return v1
    end
end

function v1.waitForChildWhichIsA(a1, a2) -- Line: 24
    local v1 = a1:FindFirstChildWhichIsA(a2)

    while true do
        if not v1 then
            v1 = v2.ChildAdded:Wait()
            continue
        end

        if v1:IsA(a2) then
            break
        end

        v1 = v2.ChildAdded:Wait()
    end

    return v1
end

return v1