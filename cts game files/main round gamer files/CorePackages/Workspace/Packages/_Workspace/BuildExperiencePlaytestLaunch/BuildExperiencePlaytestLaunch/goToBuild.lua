-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.goToBuild
-- Decompile time: 1.07 ms

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local Parent = BuildExperiencePlaytestLaunch.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Logger = require(Parent.Loggers).Logger
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local canViewBuild = require(BuildExperiencePlaytestLaunch.canViewBuild)
local openDeepLink = require(BuildExperiencePlaytestLaunch.openDeepLink)

return function(a1, a2)
    -- Line: 16
    -- upvalues: canViewBuild (val), UniversalAppPolicy (val), Logger (val), AppPage (val), openDeepLink (val)
    -- types: a1: boolean, a2: table?
    if not canViewBuild(UniversalAppPolicy.getAppFeaturePolicies()) then
        Logger:warning("goToBuild: dropped a request because the user cannot view Build")
        return
    end

    if a1 then
        openDeepLink("roblox://navigation/build", true)
        return
    end

    if a2 == nil then
        error("goToBuild needs a navigation object outside an experience")
    end

    a2.navigate(AppPage.Build)
end