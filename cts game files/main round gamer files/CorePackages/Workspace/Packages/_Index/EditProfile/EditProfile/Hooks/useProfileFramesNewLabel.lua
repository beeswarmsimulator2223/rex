-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Hooks.useProfileFramesNewLabel
-- Decompile time: 1.27 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local getAppStorageService = require(EditProfile.Common.getAppStorageService)

return function() -- Line: 11; upvalues: getAppStorageService (val), React (val)
    local u1 = getAppStorageService()
    local v1, u6 = React.useState(function() -- Line: 13; upvalues: u1 (val)
        local success, err = pcall(function() -- Line: 14; upvalues: u1 (upval)
            return u1:GetItem("ProfileFramesNewLabelSeen")
        end)
        return success and err ~= "true"
    end)
    local v2 = {u1}

    return v1,
        (React.useCallback(
            function() -- Line: 21; upvalues: u6 (val), u1 (val)
                u6(false)

                pcall(function() -- Line: 23; upvalues: u1 (upval)
                    u1:SetItem("ProfileFramesNewLabelSeen", "true")
                    u1:Flush()
                end)
            end,
            v2
        ))
end