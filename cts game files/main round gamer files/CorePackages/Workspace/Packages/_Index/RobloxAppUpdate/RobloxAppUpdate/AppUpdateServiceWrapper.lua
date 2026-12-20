-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppUpdate.RobloxAppUpdate.AppUpdateServiceWrapper
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("RobloxAppUpdate")).Parent
local Promise = require(Parent.Promise)
local u9 = {}
u9.__index = u9

function u9.new(a1) -- Line: 9; upvalues: u9 (val)
    local v1 = {_appUpdate = a1}
    setmetatable(v1, u9)

    return v1
end

function u9.checkForUpdate(a1) -- Line: 18; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2) -- Line: 19; upvalues: a1 (val)
        local success, err = pcall(function() -- Line: 20; upvalues: a1 (upval), a1_2 (val)
            a1._appUpdate:CheckForUpdate(function(a1) -- Line: 21; upvalues: a1_2 (upval)
                a1_2({appUpdateStatus = a1})
            end)
        end)

        if not success then
            a1_2({errorMessage = err})
        end
    end)
end

function u9.performManagedUpdate(a1) -- Line: 36
    a1._appUpdate:PerformManagedUpdate()
end

function u9.canPerformBinaryUpdate(a1) -- Line: 40
    return a1._appUpdate:CanPerformBinaryUpdate()
end

return u9