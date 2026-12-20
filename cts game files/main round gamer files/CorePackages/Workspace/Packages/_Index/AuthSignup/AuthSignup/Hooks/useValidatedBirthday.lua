-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Hooks.useValidatedBirthday
-- Decompile time: 1.86 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local React = require(Parent.React)
local buildValidatedBirthday = require(AuthSignup.Util.buildValidatedBirthday)

local function isSameDate(a1, a2) -- Line: 7
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.Month == a2.Month then
            v1 = false

            if a1.Day == a2.Day then
                v1 = a1.Year == a2.Year
            end
        end

        return v1
    end

    return a1 == a2
end

return function(a1) -- Line: 24; upvalues: React (val), buildValidatedBirthday (val); types: a1: number
    local v1, u5 = React.useState(nil)
    local u9 = React.useRef(nil)
    local v2 = {a1}

    return v1,
        (React.useCallback(
            function(a1_2, a2, a3)
                -- Line: 28
                -- upvalues: buildValidatedBirthday (upval), a1 (val), u9 (val), u5 (val)
                -- types: a1_2: number?, a2: number?, a3: number?
                local v1
                local v2 = buildValidatedBirthday(a1_2, a2, a3, a1)
                local current = u9.current

                if current == nil then
                    v1 = current == v2
                elseif v2 ~= nil then
                    v1 = false

                    if current.Month == v2.Month then
                        v1 = false

                        if current.Day == v2.Day then
                            v1 = current.Year == v2.Year
                        end
                    end
                else
                    v1 = current == v2
                end

                if v1 then
                    return
                end

                u9.current = v2
                u5(v2)
            end,
            v2
        ))
end