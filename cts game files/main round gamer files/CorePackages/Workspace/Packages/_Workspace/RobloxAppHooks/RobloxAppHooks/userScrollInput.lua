-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.userScrollInput
-- Decompile time: 2.52 ms

return {
    isUserInput = function(a1) -- Line: 4; types: a1: userdata
        local v1 = false

        if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            v1 = false

            if a1.UserInputType ~= Enum.UserInputType.Focus then
                v1 = a1.UserInputType ~= Enum.UserInputType.None
            end
        end

        return v1
    end,
    isUserScroll = function(a1) -- Line: 10; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseWheel then
            if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
                v1 = 0.2 < a1.Position.Magnitude
            else
                v1 = false

                if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
                    v1 = 0.2 < a1.Position.Magnitude
                end
            end
        end

        return v1
    end,
}