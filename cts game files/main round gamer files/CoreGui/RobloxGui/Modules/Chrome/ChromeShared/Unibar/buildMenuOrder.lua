-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.buildMenuOrder
-- Decompile time: 8.31 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Constants = require(script.Parent.Constants)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local isConnectDropdownEnabled = require(Chrome.Integrations.Connect.isConnectDropdownEnabled)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isTenFootInterface = require(CorePackages.Workspace.Packages.AppCommonLib).isTenFootInterface
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableInExperienceAvatarSwitcher = SharedFlags.FFlagEnableInExperienceAvatarSwitcher
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlags.FFlagIntegrateTraversalHistoryInSideSheet
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagRemoveFriendsChatUnibarEntrypoints = SharedFlags.FFlagRemoveFriendsChatUnibarEntrypoints
local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagEnableSideSheetRobuxWidget = require(Chrome.Flags.FFlagEnableSideSheetRobuxWidget)
local FFlagSideSheetUnifiedMenuOrder = SharedFlags.FFlagSideSheetUnifiedMenuOrder
local Traversal = if not FFlagIntegrateTraversalHistoryInSideSheet then
    nil
else
    require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal
local FFlagAddTraversalHistory = if not Traversal then
    false
else
    Traversal.Flags.FFlagAddTraversalHistory

local function reorder(a1, a2, a3) -- Line: 36; types: a1: table, a2: string, a3: number
    if a1[a2] ~= nil then
        a1[a2] = a3
    end
end

local function removePioneerEntries(a1)
    -- Line: 43
    -- upvalues: IntegrationIds (val), Constants (val)
    -- types: a1: table
    a1[IntegrationIds.ConnectDropdown] = nil
    a1[Constants.AVATAR_SWITCHER_ID] = nil
    a1.emotes = nil
    a1.traversal_history = nil
    a1.camera_entrypoint = nil
    a1.gallery = nil
end

return function()
    -- Line: 53
    -- upvalues: isConnectDropdownEnabled (val), FFlagRemoveFriendsChatUnibarEntrypoints (val)
    -- upvalues: FFlagExpChatCanShowFriendsTab (val), isSpatial (val), isTenFootInterface (val)
    -- upvalues: isInExperienceUIVREnabled (val), FFlagAddTraversalHistory (val)
    -- upvalues: FFlagIntegrateTraversalHistoryInSideSheet (val), FFlagEnableSideSheetRobuxWidget (val)
    -- upvalues: isSideSheetEnabled (val), IntegrationIds (val), FFlagAddInviteFriendsIntegration (val), Constants (val)
    -- upvalues: FFlagEnableInExperienceAvatarSwitcher (val), FFlagShowSwitchServerButton (val), isPioneerLaunch (val)
    -- upvalues: FFlagEnableInExperienceShop (val), InExperienceSideSheet (val), FFlagSideSheetUnifiedMenuOrder (val)
    local AVATAR_SWITCHER_ID_3, ConnectDropdown_3, IN_EXPERIENCE_SHOP_ID_3, SWITCH_SERVER_ID_3
    local v1 = isConnectDropdownEnabled()
        and not (FFlagRemoveFriendsChatUnibarEntrypoints and FFlagExpChatCanShowFriendsTab)
    local v2 = not isSpatial() and not isTenFootInterface()
    local v3 = not isInExperienceUIVREnabled or not isSpatial()
    local u19 = {
        RobuxWidget = if not FFlagEnableSideSheetRobuxWidget then nil else if not isSideSheetEnabled then nil else 5,
    }
    local v4 = if not FFlagAddInviteFriendsIntegration then nil else 10
    u19[IntegrationIds.InviteFriends] = v4
    u19[IntegrationIds.People] = 20
    u19.settings = 30
    u19.trust_and_safety = 40
    v4 = if not v1 then nil else 50
    u19[IntegrationIds.ConnectDropdown] = v4
    v4 = if not FFlagEnableInExperienceAvatarSwitcher then nil else 60
    u19[Constants.AVATAR_SWITCHER_ID] = v4
    local SWITCH_SERVER_ID = Constants.SWITCH_SERVER_ID
    u19[SWITCH_SERVER_ID] = if FFlagShowSwitchServerButton then
        65
    else
        if not isPioneerLaunch() then nil else 65
    v4 = if not FFlagEnableInExperienceShop then nil else 70
    u19[Constants.IN_EXPERIENCE_SHOP_ID] = v4
    u19.leaderboard = 80
    u19.emotes = 90
    u19.backpack = 100
    u19.traversal_history = if not FFlagAddTraversalHistory
        or not FFlagIntegrateTraversalHistoryInSideSheet then
        nil
    else
        110
    u19.help = 120
    u19.camera_entrypoint = if not v3 then nil else 130
    u19.gallery = 140
    u19.selfie_view = if not v3 then nil else 150
    u19.music_entrypoint = if not v2 then nil else 160
    u19.AccountUpsell = if not isPioneerLaunch() then nil else 170
    u19[InExperienceSideSheet.Enums.ActionBinding.Leave] = 180
    u19[InExperienceSideSheet.Enums.ActionBinding.Respawn] = 190

    if not FFlagSideSheetUnifiedMenuOrder then
        if isPioneerLaunch() then
            u19[IntegrationIds.ConnectDropdown] = nil
            u19[Constants.AVATAR_SWITCHER_ID] = nil
            u19.emotes = nil
            u19.traversal_history = nil
            u19.camera_entrypoint = nil
            u19.gallery = nil
            SWITCH_SERVER_ID_3 = Constants.SWITCH_SERVER_ID

            if u19[SWITCH_SERVER_ID_3] ~= nil then
                u19[SWITCH_SERVER_ID_3] = 200
            end
        elseif not isSideSheetEnabled then
            ConnectDropdown_3 = IntegrationIds.ConnectDropdown

            if u19[ConnectDropdown_3] ~= nil then
                u19[ConnectDropdown_3] = 10
            end

            IN_EXPERIENCE_SHOP_ID_3 = Constants.IN_EXPERIENCE_SHOP_ID

            if u19[IN_EXPERIENCE_SHOP_ID_3] ~= nil then
                u19[IN_EXPERIENCE_SHOP_ID_3] = 20
            end

            if u19.selfie_view ~= nil then
                u19.selfie_view = 30
            end

            AVATAR_SWITCHER_ID_3 = Constants.AVATAR_SWITCHER_ID

            if u19[AVATAR_SWITCHER_ID_3] ~= nil then
                u19[AVATAR_SWITCHER_ID_3] = 40
            end

            if u19.music_entrypoint ~= nil then
                u19.music_entrypoint = 50
            end

            if u19.camera_entrypoint ~= nil then
                u19.camera_entrypoint = 60
            end

            if u19.trust_and_safety ~= nil then
                u19.trust_and_safety = 70
            end

            u19.respawn = 110
            u19[IntegrationIds.InviteFriends] = nil
            u19[IntegrationIds.People] = nil
            u19.settings = nil
            u19.traversal_history = nil
            u19.help = nil
            u19.gallery = nil
            u19[InExperienceSideSheet.Enums.ActionBinding.Leave] = nil
            u19[InExperienceSideSheet.Enums.ActionBinding.Respawn] = nil
            u19[Constants.SWITCH_SERVER_ID] = nil
        end
    elseif isSideSheetEnabled then
        if isPioneerLaunch() then
            u19[IntegrationIds.ConnectDropdown] = nil
            u19[Constants.AVATAR_SWITCHER_ID] = nil
            u19.emotes = nil
            u19.traversal_history = nil
            u19.camera_entrypoint = nil
            u19.gallery = nil

            if u19.AccountUpsell ~= nil then
                u19.AccountUpsell = 185
            end
        end

        local People = IntegrationIds.People

        if u19[People] ~= nil then
            u19[People] = 20
        end

        local ConnectDropdown_2 = IntegrationIds.ConnectDropdown

        if u19[ConnectDropdown_2] ~= nil then
            u19[ConnectDropdown_2] = 30
        end

        local InviteFriends_2 = IntegrationIds.InviteFriends

        if u19[InviteFriends_2] ~= nil then
            u19[InviteFriends_2] = 40
        end

        if u19.settings ~= nil then
            u19.settings = 50
        end

        if u19.leaderboard ~= nil then
            u19.leaderboard = 60
        end

        if u19.emotes ~= nil then
            u19.emotes = 70
        end

        local AVATAR_SWITCHER_ID_2 = Constants.AVATAR_SWITCHER_ID

        if u19[AVATAR_SWITCHER_ID_2] ~= nil then
            u19[AVATAR_SWITCHER_ID_2] = 80
        end

        if u19.backpack ~= nil then
            u19.backpack = 90
        end

        local IN_EXPERIENCE_SHOP_ID_2 = Constants.IN_EXPERIENCE_SHOP_ID

        if u19[IN_EXPERIENCE_SHOP_ID_2] ~= nil then
            u19[IN_EXPERIENCE_SHOP_ID_2] = 100
        end

        if u19.gallery ~= nil then
            u19.gallery = 110
        end

        if u19.camera_entrypoint ~= nil then
            u19.camera_entrypoint = 120
        end

        if u19.help ~= nil then
            u19.help = 130
        end

        if u19.trust_and_safety ~= nil then
            u19.trust_and_safety = 140
        end

        if u19.music_entrypoint ~= nil then
            u19.music_entrypoint = 150
        end

        if u19.selfie_view ~= nil then
            u19.selfie_view = 160
        end

        local SWITCH_SERVER_ID_2 = Constants.SWITCH_SERVER_ID

        if u19[SWITCH_SERVER_ID_2] ~= nil then
            u19[SWITCH_SERVER_ID_2] = 170
        end

        if u19.traversal_history ~= nil then
            u19.traversal_history = 180
        end

        local Leave = InExperienceSideSheet.Enums.ActionBinding.Leave

        if u19[Leave] ~= nil then
            u19[Leave] = 190
        end

        local Respawn = InExperienceSideSheet.Enums.ActionBinding.Respawn

        if u19[Respawn] ~= nil then
            u19[Respawn] = 200
        end
    elseif isPioneerLaunch() then
        u19[IntegrationIds.ConnectDropdown] = nil
        u19[Constants.AVATAR_SWITCHER_ID] = nil
        u19.emotes = nil
        u19.traversal_history = nil
        u19.camera_entrypoint = nil
        u19.gallery = nil
        SWITCH_SERVER_ID_3 = Constants.SWITCH_SERVER_ID

        if u19[SWITCH_SERVER_ID_3] ~= nil then
            u19[SWITCH_SERVER_ID_3] = 200
        end
    elseif not isSideSheetEnabled then
        ConnectDropdown_3 = IntegrationIds.ConnectDropdown

        if u19[ConnectDropdown_3] ~= nil then
            u19[ConnectDropdown_3] = 10
        end

        IN_EXPERIENCE_SHOP_ID_3 = Constants.IN_EXPERIENCE_SHOP_ID

        if u19[IN_EXPERIENCE_SHOP_ID_3] ~= nil then
            u19[IN_EXPERIENCE_SHOP_ID_3] = 20
        end

        if u19.selfie_view ~= nil then
            u19.selfie_view = 30
        end

        AVATAR_SWITCHER_ID_3 = Constants.AVATAR_SWITCHER_ID

        if u19[AVATAR_SWITCHER_ID_3] ~= nil then
            u19[AVATAR_SWITCHER_ID_3] = 40
        end

        if u19.music_entrypoint ~= nil then
            u19.music_entrypoint = 50
        end

        if u19.camera_entrypoint ~= nil then
            u19.camera_entrypoint = 60
        end

        if u19.trust_and_safety ~= nil then
            u19.trust_and_safety = 70
        end

        u19.respawn = 110
        u19[IntegrationIds.InviteFriends] = nil
        u19[IntegrationIds.People] = nil
        u19.settings = nil
        u19.traversal_history = nil
        u19.help = nil
        u19.gallery = nil
        u19[InExperienceSideSheet.Enums.ActionBinding.Leave] = nil
        u19[InExperienceSideSheet.Enums.ActionBinding.Respawn] = nil
        u19[Constants.SWITCH_SERVER_ID] = nil
    end

    local v5 = {}

    for i in u19 do
        table.insert(v5, i)
    end

    table.sort(
        v5,
        function(a1, a2) -- Line: 144; upvalues: u19 (val)
            return u19[a1] < u19[a2]
        end
    )

    return v5
end