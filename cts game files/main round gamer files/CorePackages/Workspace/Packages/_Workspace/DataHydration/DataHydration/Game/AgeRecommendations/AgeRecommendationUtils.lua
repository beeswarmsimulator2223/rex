-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.AgeRecommendations.AgeRecommendationUtils
-- Decompile time: 2.10 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local EnumIgrsRating = require(Parent.DiscoveryTypes).EnumIgrsRating
local FFlagLuaAppAddIgrsImages = (require(Parent.SharedFlags)).FFlagLuaAppAddIgrsImages
local u18 = {
    [EnumIgrsRating.IgrsThirteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-13.png",
    [EnumIgrsRating.IgrsFifteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-15.png",
    [EnumIgrsRating.IgrsEighteenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-18.png",
    [EnumIgrsRating.IgrsUnrated] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-pending.png",
}

if FFlagLuaAppAddIgrsImages then
    if EnumIgrsRating.IgrsThreePlus then
        u18[EnumIgrsRating.IgrsThreePlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-3.png"
    end

    if EnumIgrsRating.IgrsSevenPlus then
        u18[EnumIgrsRating.IgrsSevenPlus] = "rbxasset://textures/ui/LuaApp/icons/GameDetails/contentRating/igrs-7.png"
    end
end

return {
    getIgrsImage = function(a1) -- Line: 31; upvalues: u18 (val), DiscoveryEventErrorLogger (val)
        if u18[a1] then
            return u18[a1]
        end

        DiscoveryEventErrorLogger.reportError("getIgrsImage", (("Invalid IGRS rating: %*"):format(a1)))

        return nil
    end,
}