-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Util.validateBirthday
-- Decompile time: 0.73 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local Birthday = require(Parent.AuthCommon).Models.Birthday
local DateHelper = require(Parent.Time).DateHelper

return function(a1, a2, a3, a4) -- Line: 8; upvalues: DateHelper (val), Birthday (val)
    local v1 = DateHelper:isValidDate(a1, a2, a3)

    if Birthday.new({Month = a1, Day = a2, Year = a3}):GetAgeInYears() < a4 then
        v1 = false
    end

    return v1
end