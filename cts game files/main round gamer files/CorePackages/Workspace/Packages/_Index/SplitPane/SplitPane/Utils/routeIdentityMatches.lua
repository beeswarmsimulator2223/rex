-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.routeIdentityMatches
-- Decompile time: 1.33 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

local function getProfileType(a1) -- Line: 17; types: a1: table?
    local profileType
    local extraProps = if a1 == nil then nil else a1.extraProps

    if (if extraProps == nil then nil else extraProps.profileType) == nil then
        return "User"
    end

    return profileType
end

return function(a1, a2, a3) -- Line: 23; upvalues: AppPage (val); types: a1: table, a2: string, a3: table?
    if a1.routeName ~= a2 then
        return false
    end

    local params = a1.params
    local detail = if a3 == nil then nil else a3.detail
    local detail_2 = if params == nil then nil else params.detail

    if (tostring(detail)) ~= tostring(detail_2) then
        return false
    end

    if a2 == AppPage.ProfilePlatform then
        local extraProps = if a3 == nil then nil else a3.extraProps
        local profileType = if extraProps == nil then nil else extraProps.profileType
        local v1 = if profileType ~= nil then profileType else "User"
        local extraProps_2 = if params == nil then nil else params.extraProps
        local profileType_2 = if extraProps_2 == nil then nil else extraProps_2.profileType

        if v1 ~= (if profileType_2 ~= nil then profileType_2 else "User") then
            return false
        end
    end

    return true
end