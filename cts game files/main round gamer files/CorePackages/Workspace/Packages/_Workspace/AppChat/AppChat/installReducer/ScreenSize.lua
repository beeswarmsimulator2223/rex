-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.ScreenSize
-- Decompile time: 0.99 ms

return function(a1, a2) -- Line: 3; types: a1: userdata?
    local v1 = a1 or Vector2.new(0, 0)
    assert(v1, "")

    if a2 and a2.screenSize then
        return a2.screenSize
    end

    return v1
end