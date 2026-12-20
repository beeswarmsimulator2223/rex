-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useProgressiveRowCap
-- Decompile time: 3.37 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: React (val)
    -- types: a1: number, a2: number?, a3: number?, a4: number?
    local u5 = a2 ~= nil
    local u10 = math.max(1, a3 or 1)
    local v1, u18 = React.useState(function() -- Line: 26; upvalues: u5 (val), a1 (val), a2 (val)
        if not u5 then
            return a1
        end

        return (math.min(math.max(0, a2), a1))
    end)
    local v2 = if not u5 then a1 else math.min(v1, a1)
    local u29 = u5

    if u29 then
        u29 = v2 < a1
    end

    local v3 = {u29, u10, v1, a4}
    React.useEffect(
        function() -- Line: 36; upvalues: u29 (val), u18 (val), u10 (val), a4 (val)
            if not u29 then
                return nil
            end

            local u2 = nil

            local function advance() -- Line: 41; upvalues: u2 (ref), u18 (upval), u10 (upval)
                if u2 then
                    return
                end

                u18(function(a1) -- Line: 45; upvalues: u10 (upval); types: a1: number
                    return a1 + u10
                end)
            end

            if not a4 or not (a4 > 0) then
                task.defer(advance)
            else
                task.delay(a4 / 1000, advance)
            end

            return function() -- Line: 56; upvalues: u2 (ref)
                u2 = true
            end
        end,
        v3
    )

    return v2, u29
end