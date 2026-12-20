-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.reportGameImpressionCounts
-- Decompile time: 2.36 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("GameCollections").Parent
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local u23 = "Other"

pcall(function() -- Line: 12; upvalues: UserInputService (val), u23 (ref)
    local Platform = UserInputService:GetPlatform()

    if Platform == Enum.Platform.Android then
        u23 = "Android"
        return
    end

    if Platform == Enum.Platform.IOS then
        u23 = "iOS"
        return
    end

    if Platform == Enum.Platform.Windows then
        u23 = "Win"
        return
    end

    if Platform == Enum.Platform.UWP then
        u23 = "UWP"
        return
    end

    if Platform == Enum.Platform.OSX then
        u23 = "Mac"
        return
    end

    if Platform ~= Enum.Platform.XBox360 and Platform ~= Enum.Platform.XBoxOne then
        if Platform == Enum.Platform.PS4
            or game:GetEngineFeature("PlatformEnumPS5") and Platform == Enum.Platform.PS5 then
            u23 = "PS"
        end

        return
    end

    u23 = "XBox"
end)

return function(a1, a2, a3, a4)
    -- Line: 33
    -- upvalues: AppPage (val), FFlagAppIaHomeCampaignSubTab (val), u23 (ref), IsVRAppBuild (val)
    -- types: a2: string, a3: number, a4: number?
    if a1 and a1.Diag then
        if not a2 then
            return
        end

        local v1 = "Other"

        if a2 == AppPage.Home then
            if a4 == 1 then
                v1 = "GamesList"
            elseif a2 ~= AppPage.Home then
                assert(a2 == AppPage.Games, (("%* should always be Games here"):format(a2)))

                v1 = "Games"
            else
                v1 = "Home"
            end
        elseif a2 ~= AppPage.Games then
            if a2 == "recommended" then
                v1 = "GameDetail"
            elseif a2 == AppPage.SearchPage then
                v1 = "SearchPage"
            elseif FFlagAppIaHomeCampaignSubTab and a2 == AppPage.Campaign then
                v1 = if a4 ~= 1 then "Campaign" else "GamesList"
            end
        elseif a4 == 1 then
            v1 = "GamesList"
        elseif a2 ~= AppPage.Home then
            assert(a2 == AppPage.Games, (("%* should always be Games here"):format(a2)))

            v1 = "Games"
        else
            v1 = "Home"
        end

        local v2 = u23

        if IsVRAppBuild() then
            v2 = "VR"
        end

        a1.Diag:reportCounterSimple(v2 .. "-GameImps-" .. v1, a3)
    end
end