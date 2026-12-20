-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfilePlatformCommon.ProfilePlatformCommon.Hooks.useProfileCardWidth
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local InputUi = require(Parent.InputUi)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactUtils = require(Parent.RoactUtils)
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getSafeAreaSize = InputUi.getSafeAreaSize
local useNavBarSize = require(Parent.AppNavBar).useNavBarSize
local FFlagProfilePlatformNewProfileHeader = (require(Parent.SharedFlags)).FFlagProfilePlatformNewProfileHeader

return function()
    -- Line: 16
    -- upvalues: useScreenSize (val), useSelector (val), getSafeAreaSize (val), useNavBarSize (val)
    -- upvalues: FFlagProfilePlatformNewProfileHeader (val)
    local v1 = getSafeAreaSize(
        useScreenSize(),
        (useSelector(function(a1) -- Line: 18
            return a1.GlobalGuiInset
        end))
    )
    local v2 = v1.Y.Offset < v1.X.Offset
    local v3 = useNavBarSize()

    if not FFlagProfilePlatformNewProfileHeader then
        return (math.min(v1.X.Offset, 640))
    end

    if v2 then
        return (math.max(456, (math.floor((v1.X.Offset - v3) / 3))))
    end

    return (math.min(v1.X.Offset, 640))
end