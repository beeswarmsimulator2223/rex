-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Rodux.installReducer
-- Decompile time: 1.72 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Rodux = require(Parent.Rodux)
local Games = require(ProfilePlatform.Rodux.Games)
local ItemDetails = require(ProfilePlatform.Rodux.ItemDetails)
local BundleDetails = require(ProfilePlatform.Rodux.BundleDetails)
local AssetDetails = require(ProfilePlatform.Rodux.AssetDetails)
local myRoduxNetworking = require(ProfilePlatform.Networking.myRoduxNetworking)
local Profiles = require(ProfilePlatform.Rodux.Profiles)

return function()
    -- Line: 16
    -- upvalues: Rodux (val), Games (val), ItemDetails (val), BundleDetails (val), AssetDetails (val)
    -- upvalues: myRoduxNetworking (val), Profiles (val)
    return Rodux.combineReducers({
        Games = Games.installReducer(),
        ItemAssets = ItemDetails,
        BundleDetails = BundleDetails,
        AssetDetails = AssetDetails,
        NetworkStatus = myRoduxNetworking.installReducer(),
        Profiles = Profiles,
    })
end