-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.getCustomizedInvitePromptUserId
-- Decompile time: 0.59 ms

return function(a1) -- Line: 1; types: a1: userdata?
    if a1 and a1.InviteUser ~= 0 then
        return a1.InviteUser
    end

    return nil
end