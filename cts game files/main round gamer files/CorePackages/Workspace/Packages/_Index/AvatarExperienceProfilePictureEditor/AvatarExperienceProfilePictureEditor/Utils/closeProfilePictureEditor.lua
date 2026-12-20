-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.closeProfilePictureEditor
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local FFlagAXPPEReturnToEntrySurface = require(Parent.SharedFlags).FFlagAXPPEReturnToEntrySurface
local entrySurface = require(script.Parent.entrySurface)

return function(a1) -- Line: 11; upvalues: entrySurface (val), FFlagAXPPEReturnToEntrySurface (val)
    if not a1 then
        return
    end

    local v1, v2 = entrySurface.resolve(a1)

    if v1 and a1.navigate then
        if FFlagAXPPEReturnToEntrySurface then
            entrySurface.park(a1, v1)
        end

        if v2 then
            a1.navigate(v1, v2)
            return
        end

        a1.navigate(v1)

        return
    end

    if a1.goBack then
        a1.goBack()
        return
    end

    if a1.pop then
        a1.pop()
    end
end