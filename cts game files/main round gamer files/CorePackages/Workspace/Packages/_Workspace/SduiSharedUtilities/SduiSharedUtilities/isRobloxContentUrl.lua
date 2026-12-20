-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.isRobloxContentUrl
-- Decompile time: 0.59 ms

return function(a1) -- Line: 4
    local v1 = false

    if type(a1) == "string" then
        v1 = true

        if string.match(a1, "^rbxthumb://") == nil then
            v1 = string.match(a1, "^rbxasset") ~= nil
        end
    end

    return v1
end