-- Script path: game:GetService("ReplicatedStorage").customize_room.yaarhoonk.Desk.Screen.tv
-- Decompile time: 1.71 ms

local u1 = 1
task.defer(function() -- Line: 5; upvalues: u1 (ref)
    local Children, Children_2, _next, v1, v2

    while true do
        if not script.Parent:IsDescendantOf(workspace) then
            break
        end

        v1 = 0
        _next = next
        Children, Children_2 = script.Parent:GetChildren()

        for k, v in _next, Children, Children_2 do
            if string.find(v.Name, "screen") then
                v2 = u1

                if v.Name ~= "screen" .. tostring(v2) then
                    v.Transparency = 1
                else
                    v.Transparency = 0
                end

                v1 = v1 + 1
            end
        end

        task.wait(math.random(4, 8))

        u1 = u1 + 1

        if v1 < u1 then
            u1 = u1 - v1
        end
    end
end)

return {}