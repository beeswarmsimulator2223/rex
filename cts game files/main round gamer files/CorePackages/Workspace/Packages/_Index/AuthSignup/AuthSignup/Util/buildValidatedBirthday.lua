-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Util.buildValidatedBirthday
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("AuthSignup")).Parent
local Birthday = require(Parent.AuthCommon).Models.Birthday
local validateBirthday = require(script.Parent.validateBirthday)

return function(a1, a2, a3, a4)
    -- Line: 10
    -- upvalues: validateBirthday (val), Birthday (val)
    -- types: a1: number?, a2: number?, a3: number?, a4: number
    if a1 ~= nil and a2 ~= nil and a3 ~= nil then
        if not validateBirthday(a1, a2, a3, a4) then
            return nil
        end

        return Birthday.new({Month = a1, Day = a2, Year = a3})
    end

    return nil
end