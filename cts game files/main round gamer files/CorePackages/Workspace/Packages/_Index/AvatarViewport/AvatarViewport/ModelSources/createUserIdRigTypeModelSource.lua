-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ModelSources.createUserIdRigTypeModelSource
-- Decompile time: 0.76 ms

local Players = game:GetService("Players")
require(script.Parent.Parent.Types)

local finishModelSetup = require(script.Parent.finishModelSetup)

return function(a1, a2) -- Line: 19; upvalues: Players (val), finishModelSetup (val)
    return function(a1_2) -- Line: 20; upvalues: a1 (val), Players (upval), a2 (val), finishModelSetup (upval)
        local u3 = tonumber(a1)

        if not u3 then
            return nil
        end

        local success, err = pcall(function() -- Line: 26; upvalues: Players (upval), u3 (val), a2 (upval)
            local HumanoidDescriptionFromUserIdAsync = Players:GetHumanoidDescriptionFromUserIdAsync(u3)
            return Players:CreateHumanoidModelFromDescriptionAsync(HumanoidDescriptionFromUserIdAsync, a2)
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