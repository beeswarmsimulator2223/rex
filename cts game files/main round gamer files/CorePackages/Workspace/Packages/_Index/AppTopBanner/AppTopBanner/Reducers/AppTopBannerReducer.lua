-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTopBanner.AppTopBanner.Reducers.AppTopBannerReducer
-- Decompile time: 2.38 ms

local AppTopBanner = script:FindFirstAncestor("AppTopBanner")
local Parent = AppTopBanner.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local AppTopBannerType = require(AppTopBanner.Enums.AppTopBannerType)
local Constants = require(AppTopBanner.Constants)
local SetAppTopBanner = require(AppTopBanner.Actions.SetAppTopBanner)
local DisableAppTopBanner = require(AppTopBanner.Actions.DisableAppTopBanner)
local u27 = {
    isDisabled = true,
    expanded = false,
    appTopBannerContentHeight = 0,
    appTopBannerType = AppTopBannerType.None,
}

function u27.onAppTopBannerClick() -- Line: 37
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[SetAppTopBanner.name] = function(a1, a2)
    -- Line: 41
    -- upvalues: Cryo (val), Constants (val), u27 (val)
    -- types: a1: table, a2: table
    local isDisabled = a1.isDisabled

    if not a2.expanded then
        if a1.expanded ~= a2.expanded then
            a1 = Cryo.Dictionary.join(
                u27,
                {isDisabled = isDisabled}
            )
        end

        return a1
    end

    local join = Cryo.Dictionary.join
    local v1 = {
        expanded = a2.expanded,
        appTopBannerType = a2.appTopBannerType,
        appTopBannerContentProps = a2.appTopBannerContentProps,
        onAppTopBannerClick = a2.onAppTopBannerClick,
    }
    local appTopBannerContentHeight = a2.appTopBannerContentHeight or Constants.CONTENT_HEIGHT
    v1.appTopBannerContentHeight = appTopBannerContentHeight
    v1.isDisabled = isDisabled

    return (join(a1, v1))
end

v1[DisableAppTopBanner.name] = function(a1, a2) -- Line: 61; upvalues: Cryo (val); types: a1: table, a2: table
    if a1.isDisabled == a2.isDisabled then
        return a1
    end

    return (Cryo.Dictionary.join(
        a1,
        {isDisabled = not a1.isDisabled}
    ))
end

return createReducer(u27, v1)