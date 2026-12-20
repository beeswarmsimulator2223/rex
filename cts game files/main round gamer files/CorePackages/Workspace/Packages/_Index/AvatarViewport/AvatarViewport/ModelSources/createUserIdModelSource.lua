-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ModelSources.createUserIdModelSource
-- Decompile time: 0.95 ms

local Players = game:GetService("Players")
require(script.Parent.Parent.Types)

local finishModelSetup = require(script.Parent.finishModelSetup)

return function(a1) -- Line: 10; upvalues: Players (val), finishModelSetup (val)
    return function(a1_2) -- Line: 11; upvalues: a1 (val), Players (upval), finishModelSetup (upval)
        local u3 = tonumber(a1)

        if not u3 then
            return nil
        end

        local success, err = pcall(function() -- Line: 17; upvalues: Players (upval), u3 (val)
            return Players:CreateHumanoidModelFromUserIdAsync(u3)
        end)

        if a1_2.isCancelled() then
            if success and err then
                err:Destroy()
            end

            return nil
        end

        if success and err then
            return finishModelSetup(err)
        end

        return nil
    end
end