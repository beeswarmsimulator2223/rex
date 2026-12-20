-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileCardWidth
-- Decompile time: 4.63 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local InputUi = require(Parent.InputUi)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactUtils = require(Parent.RoactUtils)
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getSafeAreaSize = InputUi.getSafeAreaSize
local useNavBarSize = require(Parent.AppNavBar).useNavBarSize
local Constants = require(ProfilePlatform.Common.Constants)

return function(a1)
    -- Line: 13
    -- upvalues: useScreenSize (val), useSelector (val), getSafeAreaSize (val), useNavBarSize (val), Constants (val)
    -- types: a1: boolean
    local v1 = getSafeAreaSize(
        useScreenSize(),
        (useSelector(function(a1) -- Line: 15
            return a1.GlobalGuiInset
        end))
    )
    local v2 = useNavBarSize()

    if a1 then
        return (math.max(Constants.MINIMUN_CONTAINER_WIDTH, (math.floor((v1.X.Offset - v2) / 3))))
    end

    return (math.min(v1.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH))
end