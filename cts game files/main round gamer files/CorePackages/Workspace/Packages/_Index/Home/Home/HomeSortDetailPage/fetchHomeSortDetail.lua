-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.fetchHomeSortDetail
-- Decompile time: 1.11 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local buildHomeSortDetailPageEntry = require(Home.HomeSortDetailPage.buildHomeSortDetailPageEntry)
local getHomeSortDetailPageKey = require(Home.HomeSortDetailPage.getHomeSortDetailPageKey)
local HomeSortDetailConstants = require(Home.HomeSortDetailPage.HomeSortDetailConstants)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: getHomeSortDetailPageKey (val), buildHomeSortDetailPageEntry (val), SduiSharedUtilities (val)
    -- upvalues: HomeSortDetailConstants (val)
    -- types: a1: string, a2: number?
    local v1 = getHomeSortDetailPageKey(a1, a2)
    local v2 = buildHomeSortDetailPageEntry(a1, a2)

    if v2 == nil then
        return nil, v1
    end

    local createTemplateApiRequestConfig = SduiSharedUtilities.createTemplateApiRequestConfig

    if createTemplateApiRequestConfig == nil then
        return nil, v1
    end

    local v3 = createTemplateApiRequestConfig({
        surfaceKey = HomeSortDetailConstants.SurfaceKey,
        configKey = v1,
        loadTimer = a3,
        pageEntries = {v2},
    })

    if v3 == nil then
        return nil, v1
    end

    return (SduiSharedUtilities.getSduiApiStore().fetchIfNeeded(v3)), v1
end