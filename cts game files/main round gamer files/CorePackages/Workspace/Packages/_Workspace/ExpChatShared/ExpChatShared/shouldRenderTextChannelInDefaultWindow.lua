-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.shouldRenderTextChannelInDefaultWindow
-- Decompile time: 0.68 ms

return function(a1, a2) -- Line: 13; types: a1: userdata?
    if a2 ~= nil and a2.Value == 1 then
        if a1 == nil then
            return true
        end

        return a1.IsDefaultTextChannel == true
    end

    return true
end