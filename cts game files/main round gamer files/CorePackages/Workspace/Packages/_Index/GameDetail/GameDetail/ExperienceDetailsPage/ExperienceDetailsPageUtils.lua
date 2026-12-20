-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsPageUtils
-- Decompile time: 2.04 ms

local Parent = (script:FindFirstAncestor("GameDetail")).Parent
require(Parent.Navigation)

return {
    getFromPropsOrNavigationParams = function(a1, a2) -- Line: 14; types: a1: table, a2: string
        local navigation = a1.navigation and a1.navigation.getParam("extraProps")
        return a1[a2] or navigation and navigation[a2]
    end,
    getUniverseId = function(a1) -- Line: 20; types: a1: table
        local navigation = a1.navigation and a1.navigation.getParam("extraProps")
        local universeId = a1.universeId or navigation and navigation.universeId

        if universeId then
            return universeId
        end

        return a1.navigation and a1.navigation.getParam("detail")
    end,
    getAnalyticsSource = function(a1) -- Line: 28; types: a1: table
        local navigation = a1.navigation and a1.navigation.getParam("extraProps")
        local source = a1.source or navigation and navigation.source

        return source or "None"
    end,
    getTilePositionIndex = function(a1) -- Line: 32; types: a1: table
        local navigation = a1.navigation and a1.navigation.getParam("extraProps")
        local index = a1.index or navigation and navigation.index

        if type(index) == "number" then
            return index
        end

        if type(index) == "string" then
            local v1 = tonumber(index)

            if v1 then
                return v1
            end
        end

        return -1
    end,
    getResolvedIdentifier = function(a1, a2) -- Line: 47; types: a1: string, a2: string
        return a1 .. "_" .. a2
    end,
}