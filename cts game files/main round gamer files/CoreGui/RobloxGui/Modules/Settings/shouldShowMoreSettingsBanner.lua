-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.shouldShowMoreSettingsBanner
-- Decompile time: 2.58 ms

local CorePackages = game:GetService("CorePackages")
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local u11 = nil

local function getAccessResponseEnum() -- Line: 12; upvalues: u11 (ref), CorePackages (val)
    local v1 = u11

    if v1 then
        return v1
    end

    local AccessResponseEnum = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
    u11 = AccessResponseEnum

    return AccessResponseEnum
end

local function defaultGetAvailability() -- Line: 28; upvalues: CorePackages (val)
    return (require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility)).getAvailability((require(CorePackages.Workspace.Packages.AccountUpgrade.AccountUpgradeFlow)).Pioneer)
end

local u17 = setmetatable(
    {},
    {__mode = "k"}
)

local function getAvailabilityOnce(a1)
    -- Line: 36
    -- upvalues: u17 (val), u11 (ref), CorePackages (val)
    -- types: a1: function
    local v1 = u17[a1]

    if v1 then
        return v1
    end

    local v2 = a1()
    local access = v2.access
    local AccessResponseEnum = u11

    if not AccessResponseEnum then
        u11 = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
    end

    if access == AccessResponseEnum.Denied then
        u17[a1] = v2
    end

    return v2
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: isPioneerLaunch (val), defaultGetAvailability (val), u17 (val), u11 (ref), CorePackages (val)
    -- types: a1: function?, a2: function?
    local v1

    if not (a1 or isPioneerLaunch)() then
        return false
    end

    local v2 = a2 or defaultGetAvailability
    local v3 = u17[v2]

    if not v3 then
        local v4 = v2()
        local access = v4.access
        local AccessResponseEnum = u11

        if not AccessResponseEnum then
            u11 = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
        end

        if access == AccessResponseEnum.Denied then
            u17[v2] = v4
        end

        v1 = v4
    else
        v1 = v3
    end

    local access_2 = v1.access
    local AccessResponseEnum_2 = u11

    if not AccessResponseEnum_2 then
        u11 = require(CorePackages.Workspace.Packages.AccountUpgrade.Eligibility).AccessResponseEnum
    end

    return access_2 == AccessResponseEnum_2.Denied
end