-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Utility.shouldRejectMultiTouch
-- Decompile time: 0.33 ms

return function(a1, a2) -- Line: 3; types: a1: userdata?, a2: userdata?
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.UserInputType == Enum.UserInputType.Touch then
            v1 = a2 ~= a1
        end

        return v1
    end

    return false
end