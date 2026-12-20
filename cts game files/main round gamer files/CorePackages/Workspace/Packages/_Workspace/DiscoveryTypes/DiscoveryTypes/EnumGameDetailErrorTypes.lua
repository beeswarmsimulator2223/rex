-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.EnumGameDetailErrorTypes
-- Decompile time: 0.58 ms

local Parent_2 = script.Parent.Parent
return {
    ExperienceUnavailable = "ExperienceUnavailable",
    NetworkError = if not require(Parent_2.SharedFlags).FFlagLuaAppInExperienceDetailsPrompt then
        nil
    else
        "NetworkError",
}