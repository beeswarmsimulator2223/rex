-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions
-- Decompile time: 20.22 ms

local v1, v2, v3, v4
local AcceptFriendRequestActions = require(script.AcceptFriendRequestActions)
local AddFriendActions = require(script.AddFriendActions)
local BlockActions = require(script.BlockActions)
local CallAction = require(script.CallAction)
local ChatAction = require(script.ChatAction)
local CommunityActions = require(script.CommunityActions)
local CurrencyTransferAction = require(script.CurrencyTransferAction)
local EditAliasAction = require(script.EditAliasAction)
local EditAppearanceActions = require(script.EditAppearanceActions)
local EditProfileAction = require(script.EditProfileAction)
local FollowActions = require(script.FollowActions)
local IgnoreFriendRequestAction = require(script.IgnoreFriendRequestAction)
local JoinExperienceAction = require(script.JoinExperienceAction)
local PlayExperienceAction = require(script.PlayExperienceAction)
local PendingFriendRequestAction = require(script.PendingFriendRequestAction)
local QrCodeAction = require(script.QrCodeAction)
local ReportAction = require(script.ReportAction)
local ShareProfileAction = require(script.ShareProfileAction)
local TradeItemsAction = require(script.TradeItemsAction)
local TrustedConnectionActions = require(script.TrustedConnectionActions)
local UnfriendAction = require(script.UnfriendAction)
local UnlockChatAction = require(script.UnlockChatAction)
local ViewAboutAction = require(script.ViewAboutAction)
local ViewPlatformProfileAction = require(script.ViewPlatformProfileAction)
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Common.Enums)
require(ProfilePlatform.Components.CTARow.Types)

local SupportedProfileTypes = require(script.SupportedProfileTypes)
local SharedFlags = require(Parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagDisableProfilePlayExperienceAction = require(ProfilePlatform.Flags.FFlagDisableProfilePlayExperienceAction)
local v5 = {}
local v6 = {
    AcceptFriendRequestActions,
    AddFriendActions,
    BlockActions,
    ChatAction,
    CommunityActions,
    CurrencyTransferAction,
    EditAliasAction,
    EditAppearanceActions,
    EditProfileAction,
    FollowActions,
    IgnoreFriendRequestAction,
    JoinExperienceAction,
    PendingFriendRequestAction,
    QrCodeAction,
    ReportAction,
    ShareProfileAction,
    TradeItemsAction,
    TrustedConnectionActions,
    UnfriendAction,
    UnlockChatAction,
    ViewAboutAction,
    ViewPlatformProfileAction,
}

if FFlagFriendsCallingClientGate_DEV then
    table.insert(v6, CallAction)
end

if FFlagJoinabilityCTARefactor and not FFlagDisableProfilePlayExperienceAction then
    table.insert(v6, PlayExperienceAction)
end

local function withValidation(a1, a2) -- Line: 71; upvalues: SupportedProfileTypes (val); types: a1: string
    return function(a1_2) -- Line: 72; upvalues: a2 (val), a1 (val), SupportedProfileTypes (upval)
        local v1 = a2(a1_2)

        if v1 ~= nil then
            local v2, v3
            local v4 = a1 .. " has onActivated as " .. (type(v1.onActivated)) .. ", expected table"

            assert(type(v1.onActivated) == "table", v4)

            local v5 = nil
            v4 = nil

            for i in v1.onActivated, v5, v4 do
                v3 = SupportedProfileTypes[i]
                v2 = a1
                    .. " has onActivated for " .. (tostring(i)) .. " but is missing from SupportedProfileTypes"

                assert(v3 and table.find(v3, a1), v2)
            end
        end

        return v1
    end
end

local v7 = nil
local v8 = nil

for i, j in v6, v7, v8 do
    v1 = nil
    v2 = nil

    for k, n in j, v1, v2 do
        assert(v5[k] == nil, "Duplicate ProfileAction key: " .. (tostring(k)))

        v5[k] = function(a1) -- Line: 72; upvalues: n (val), k (val), SupportedProfileTypes (val)
            local v1 = n(a1)

            if v1 ~= nil then
                local v2, v3
                local v4 = k .. " has onActivated as " .. (type(v1.onActivated)) .. ", expected table"

                assert(type(v1.onActivated) == "table", v4)

                local v5 = nil
                v4 = nil

                for i in v1.onActivated, v5, v4 do
                    v3 = SupportedProfileTypes[i]
                    v2 = k
                        .. " has onActivated for "
                            .. (tostring(i)) .. " but is missing from SupportedProfileTypes"

                    assert(v3 and table.find(v3, k), v2)
                end
            end

            return v1
        end
    end
end

v7 = nil
v8 = nil

for m, i5 in SupportedProfileTypes, v7, v8 do
    v1 = nil
    v2 = nil

    for i6, i7 in i5, v1, v2 do
        v3 = v5[i7] ~= nil
        v4 = tostring(m)

        assert(v3, i7 .. " is listed in SupportedProfileTypes for " .. v4 .. " but has no matching factory")
    end
end

return v5