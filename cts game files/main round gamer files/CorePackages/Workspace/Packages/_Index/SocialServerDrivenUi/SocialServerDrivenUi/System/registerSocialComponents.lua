-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.System.registerSocialComponents
-- Decompile time: 2.84 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiComponentRegistry = SduiCoreSystem.getSduiComponentRegistry
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiRequestFriendshipAction = SharedFlags.FFlagSduiRequestFriendshipAction
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local FFlagLuaAppSduiHomePageSupport = SharedFlags.FFlagLuaAppSduiHomePageSupport
local FFlagSduiUserSearchTile = SharedFlags.FFlagSduiUserSearchTile
local FFlagSduiFriendsOwnedChip = require(SocialServerDrivenUi.Flags.FFlagSduiFriendsOwnedChip)

return function()
    -- Line: 21
    -- upvalues: SduiComponentType (val), FFlagLuaAppSduiHomeFriendCarousel (val), SocialServerDrivenUi (val)
    -- upvalues: FFlagLuaAppSduiHomePageSupport (val), FFlagSduiRequestFriendshipAction (val)
    -- upvalues: FFlagSduiUserSearchTile (val), FFlagSduiFriendsOwnedChip (val), getSduiComponentRegistry (val)
    local v1 = {}
    local FriendCarousel = SduiComponentType.FriendCarousel
    v1[FriendCarousel] = if not FFlagLuaAppSduiHomeFriendCarousel then
        nil
    else
        {
            getLazyComponent = function() -- Line: 25; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Components.SduiFriendCarousel)
            end,
        }
    local PymkCarousel = SduiComponentType.PymkCarousel
    v1[PymkCarousel] = if not FFlagLuaAppSduiHomePageSupport then
        nil
    else
        {
            getLazyComponent = function() -- Line: 32; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Components.SduiPymkCarousel)
            end,
        }
    local FriendRequestButton = SduiComponentType.FriendRequestButton
    v1[FriendRequestButton] = if not FFlagSduiRequestFriendshipAction then
        nil
    else
        {
            getLazyComponent = function() -- Line: 39; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Components.SduiFriendRequestButton)
            end,
        }
    local UserSearchTile = SduiComponentType.UserSearchTile
    v1[UserSearchTile] = if not FFlagSduiUserSearchTile then
        nil
    else
        {
            getLazyComponent = function() -- Line: 46; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Components.SduiUserSearchTile)
            end,
        }
    local FriendsOwnedChip = SduiComponentType.FriendsOwnedChip
    v1[FriendsOwnedChip] = if not FFlagSduiFriendsOwnedChip then
        nil
    else
        {
            getLazyComponent = function() -- Line: 53; upvalues: SocialServerDrivenUi (upval)
                return require(SocialServerDrivenUi.Components.SduiFriendsOwnedChip)
            end,
        }

    getSduiComponentRegistry().registerComponentDefinitions(v1)
end