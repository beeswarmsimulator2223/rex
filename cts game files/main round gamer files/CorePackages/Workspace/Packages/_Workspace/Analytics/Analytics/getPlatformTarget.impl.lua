-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics["getPlatformTarget.impl"]
-- Decompile time: 5.61 ms

return function(a1) -- Line: 1; types: a1: userdata
    return function() -- Line: 2; upvalues: a1 (val)
        local v1
        local None = Enum.Platform.None

        pcall(function() -- Line: 8; upvalues: None (ref), a1 (upval)
            None = a1:GetPlatform()
        end)

        local v2 = true

        if None ~= Enum.Platform.Windows then
            v2 = None == Enum.Platform.OSX
        end

        local v3 = true

        if None ~= Enum.Platform.IOS then
            v3 = None == Enum.Platform.Android
        end

        v3 = v3 or None == Enum.Platform.UWP
        local v4 = true

        if None ~= Enum.Platform.XBox360 then
            v4 = None == Enum.Platform.XBoxOne
        end

        local EngineFeature = v4

        if not EngineFeature then
            EngineFeature = true

            if None ~= Enum.Platform.PS3 then
                EngineFeature = true

                if None ~= Enum.Platform.PS4 then
                    EngineFeature = game:GetEngineFeature("PlatformEnumPS5")
                        and None == Enum.Platform.PS5
                end
            end
        end

        local v5 = EngineFeature or None == Enum.Platform.WiiU

        if v2 then
            v1 = "client"
        elseif v3 then
            v1 = "mobile"
        elseif not v5 then
            local v6 = None
            v1 = "unknownLua" .. tostring(v6)
        else
            v1 = "console"
        end

        return v1
    end
end