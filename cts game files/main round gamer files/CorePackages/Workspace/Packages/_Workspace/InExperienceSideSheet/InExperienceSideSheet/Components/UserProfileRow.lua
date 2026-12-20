-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.UserProfileRow
-- Decompile time: 10.19 ms

local Players = game:GetService("Players")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local ProfileCard = require(Parent.ProfileCard)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local View = Foundation.View
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagFlyoutSidePanelUseProfileFrameThumbnail = SharedFlags.FFlagFlyoutSidePanelUseProfileFrameThumbnail
local UnibarList = require(InExperienceSideSheet.Components.UnibarList)
local EngineFeature = FFlagEnableBlackbirdCheck

if EngineFeature then
    EngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
end

local u42 = if not EngineFeature then
    {"Name", "DisplayName", "MembershipType"}
else
    {"Name", "DisplayName", "MembershipType", "HasRobloxSubscription"}

local function createLocalUserModel(a1) -- Line: 31; types: a1: userdata?
    if a1 then
        return {
            id = tostring(a1.UserId),
            name = a1.Name,
            displayName = a1.DisplayName,
            membership = a1.MembershipType,
        }
    end

    return nil
end

local function isRobloxSubscriber(a1) -- Line: 42; upvalues: EngineFeature (val); types: a1: userdata?
    local v1 = EngineFeature

    if v1 then
        v1 = false

        if a1 ~= nil then
            v1 = a1.HasRobloxSubscription == true
        end
    end

    return v1
end

local function isSameLocalUserModel(a1, a2) -- Line: 48
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.id == a2.id then
            v1 = false

            if a1.name == a2.name then
                v1 = false

                if a1.displayName == a2.displayName then
                    v1 = a1.membership == a2.membership
                end
            end
        end

        return v1
    end

    return a1 == a2
end

local function useLocalUser() -- Line: 56; upvalues: React (val), Players (val), EngineFeature (val), u42 (val)
    local v1, u4 = React.useState(function() -- Line: 57; upvalues: Players (upval)
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            return {
                id = tostring(LocalPlayer.UserId),
                name = LocalPlayer.Name,
                displayName = LocalPlayer.DisplayName,
                membership = LocalPlayer.MembershipType,
            }
        end

        return nil
    end)
    local v2, u9 = React.useState(function() -- Line: 60; upvalues: Players (upval), EngineFeature (upval)
        local LocalPlayer = Players.LocalPlayer
        local v1 = EngineFeature

        if v1 then
            v1 = false

            if LocalPlayer ~= nil then
                v1 = LocalPlayer.HasRobloxSubscription == true
            end
        end

        return v1
    end)

    React.useEffect(
        function() -- Line: 64; upvalues: u4 (val), u9 (val), EngineFeature (upval), u42 (upval), Players (upval)
            local u0 = {}

            local function listenToPlayer(a1)
                -- Line: 67
                -- upvalues: u0 (val), u4 (upval), u9 (upval), EngineFeature (upval), u42 (upval)
                -- types: a1: userdata?
                for i, j in u0 do
                    j:Disconnect()
                end

                table.clear(u0)

                u4(
                    if not a1 then
                        nil
                    else
                        {
                            id = tostring(a1.UserId),
                            name = a1.Name,
                            displayName = a1.DisplayName,
                            membership = a1.MembershipType,
                        }
                )

                local v1 = u9
                local v2 = EngineFeature

                if v2 then
                    v2 = false

                    if a1 ~= nil then
                        v2 = a1.HasRobloxSubscription == true
                    end
                end

                v1(v2)

                if a1 then
                    for k, n in u42 do
                        table.insert(
                            u0,
                            ((a1:GetPropertyChangedSignal(n)):Connect(function()
                                -- Line: 80
                                -- upvalues: u4 (upval), a1 (val), u9 (upval), EngineFeature (upval)
                                u4(function(a1_2) -- Line: 81; upvalues: a1 (upval)
                                    local v1
                                    local v2 = a1
                                    local v3 = if not v2 then
                                        nil
                                    else
                                        {
                                            id = tostring(v2.UserId),
                                            name = v2.Name,
                                            displayName = v2.DisplayName,
                                            membership = v2.MembershipType,
                                        }

                                    if a1_2 == nil then
                                        v1 = a1_2 == v3
                                    elseif v3 ~= nil then
                                        v1 = false

                                        if a1_2.id == v3.id then
                                            v1 = false

                                            if a1_2.name == v3.name then
                                                v1 = false

                                                if a1_2.displayName == v3.displayName then
                                                    v1 = a1_2.membership == v3.membership
                                                end
                                            end
                                        end
                                    else
                                        v1 = a1_2 == v3
                                    end

                                    if v1 then
                                        return a1_2
                                    end

                                    return v3
                                end)

                                local v1 = u9
                                local v2 = a1
                                local v3 = EngineFeature

                                if v3 then
                                    v3 = false

                                    if v2 ~= nil then
                                        v3 = v2.HasRobloxSubscription == true
                                    end
                                end

                                v1(v3)
                            end))
                        )
                    end
                end
            end

            local u10 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
                -- Line: 94
                -- upvalues: listenToPlayer (val), Players (upval)
                listenToPlayer(Players.LocalPlayer)
            end)

            listenToPlayer(Players.LocalPlayer)

            return function() -- Line: 99; upvalues: u10 (val), u0 (val)
                u10:Disconnect()

                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        {}
    )

    return v1, v2
end

return React.memo(function(a1)
    -- Line: 110
    -- upvalues: useLocalUser (val), React (val), View (val), ProfileCard (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: FFlagFlyoutSidePanelUseProfileFrameThumbnail (val), UnibarList (val)
    -- types: a1: table
    local v1, v2 = useLocalUser()
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-top-small",
            testId = "user-profile-row",
            LayoutOrder = a1.layoutOrder,
        },
        {
            ProfileCardContainer = React.createElement(
                View,
                {tag = "fill auto-y", LayoutOrder = 0},
                {
                    ProfileCard = React.createElement(
                        ProfileCard.ProfileCard,
                        {
                            layoutOrder = 0,
                            isCompact = true,
                            localUserModel = v1,
                            isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v2,
                            useProfileFrameThumbnail = FFlagFlyoutSidePanelUseProfileFrameThumbnail,
                        }
                    ),
                }
            ),
            UnibarList = React.createElement(
                UnibarList,
                {layoutOrder = 1}
            ),
        }
    )
end)