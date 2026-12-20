-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.BackHandlerRegistry
-- Decompile time: 0.94 ms

local u0 = {}
return {
    register = function(a1) -- Line: 5; upvalues: u0 (val); types: a1: function
        table.insert(u0, a1)
        return function() -- Line: 8; upvalues: u0 (upval), a1 (val)
            local v1 = table.find(u0, a1)

            if v1 then
                table.remove(u0, v1)
            end
        end
    end,
    consume = function() -- Line: 16; upvalues: u0 (val)
        local v1 = u0[#u0]

        if not v1 then
            return false
        end

        v1()

        return true
    end,
}