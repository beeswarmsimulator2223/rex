-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.Flags.GetFIntLuaAppRecommendedGamesCount
-- Decompile time: 0.65 ms

game:DefineFastInt("LuaAppRecommendedGamesCount", 6)
return function() -- Line: 3
    local FastInt = game:GetFastInt("LuaAppRecommendedGamesCount")

    if FastInt > 20 then
        warn("Maximum Recommended Games Fetch Count has exceeded 20: ", FastInt)
    end

    return FastInt
end