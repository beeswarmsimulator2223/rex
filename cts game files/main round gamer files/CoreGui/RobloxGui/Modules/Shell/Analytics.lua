-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Analytics
-- Decompile time: 15.87 ms

local RobloxGui = game:GetService("CoreGui"):FindFirstChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Shell = RobloxGui:FindFirstChild("Modules"):FindFirstChild("Shell")
local EventStream = (require(CorePackages.Workspace.Packages.Analytics)).AnalyticsReporters.EventStream
local userInteractions = require(CorePackages.Workspace.Packages.Analytics).Events.userInteractions
local pageHeartbeat = require(CorePackages.Workspace.Packages.Analytics).Events.pageHeartbeat
local contentHistory = require(Shell.XboxPrimaryNav:FindFirstChild("contentHistory"))
local XboxPrimaryNavIXPTest = require(Shell.Experiment.XboxPrimaryNavIXPTest)
local GetFIntXboxPrimaryNavABLogging = require(Shell.Flags.GetFIntXboxPrimaryNavABLogging)
local u58 = nil

pcall(function() -- Line: 22; upvalues: u58 (ref)
    u58 = game:GetService("RbxAnalyticsService")
end)

local EventIngestService = game:GetService("EventIngestService")
local UserInputService = game:GetService("UserInputService")
local u74 = EventStream.new(u58)
local v1 = {}
local u76 = {TenFoot = "tenFoot", Classic = "classic"}

local function getNavigationVersion() -- Line: 35; upvalues: XboxPrimaryNavIXPTest (val)
    if XboxPrimaryNavIXPTest.isUserEnrolled() then
        return "tenFoot"
    end

    return "classic"
end

local function setRBXEvent(a1, a2) -- Line: 44; upvalues: UserInputService (val), EventIngestService (val)
    local u2 = nil
    local u3 = nil

    return (pcall(function()
        -- Line: 46
        -- upvalues: UserInputService (upval), u2 (ref), u3 (ref), a1 (ref), a2 (ref), EventIngestService (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u2 = "console"
            u3 = "XboxOne"
            a1 = a1 or ""
            a2 = a2 or {}

            EventIngestService:SetRBXEvent(u2, u3, a1, a2)
        end
    end))
end

local function setRBXEventStream(a1, a2) -- Line: 59; upvalues: UserInputService (val), EventIngestService (val)
    local u2 = nil
    local u3 = nil

    return (pcall(function()
        -- Line: 61
        -- upvalues: UserInputService (upval), u2 (ref), u3 (ref), a1 (ref), a2 (ref), EventIngestService (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u2 = "console"
            u3 = "XboxOne"
            a1 = a1 or ""
            a2 = a2 or {}

            EventIngestService:SetRBXEventStream(u2, u3, a1, a2)
        end
    end))
end

local function releaseRBXEventStream(a1) -- Line: 74; upvalues: UserInputService (val), u58 (ref)
    local u1 = nil
    return (pcall(function() -- Line: 76; upvalues: UserInputService (upval), u1 (ref), u58 (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u1 = "console"
            u58:ReleaseRBXEventStream(u1)
        end
    end))
end

local function updateHeartbeatObject(a1) -- Line: 86; upvalues: u58 (ref)
    return (pcall(function() -- Line: 87; upvalues: u58 (upval), a1 (val)
        u58:UpdateHeartbeatObject(a1)
    end))
end

local function reportCounter(a1, a2) -- Line: 94; upvalues: UserInputService (val), u58 (ref)
    return (pcall(function() -- Line: 95; upvalues: UserInputService (upval), a1 (ref), a2 (ref), u58 (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            a1 = a1 or ""
            a1 = "Xbox-" .. tostring(a1)
            a2 = a2 or 1

            u58:ReportCounter(a1, a2)
        end
    end))
end

function v1.SetRBXEvent(a1, a2) -- Line: 108; upvalues: UserInputService (val), EventIngestService (val)
    local u2 = a1
    local u3 = a2
    local u4 = nil
    local u5 = nil

    pcall(function()
        -- Line: 46
        -- upvalues: UserInputService (upval), u4 (ref), u5 (ref), u2 (ref), u3 (ref), EventIngestService (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u4 = "console"
            u5 = "XboxOne"
            u2 = u2 or ""
            u3 = u3 or {}

            EventIngestService:SetRBXEvent(u4, u5, u2, u3)
        end
    end)
end

function v1.SetRBXEventStream(a1, a2) -- Line: 113; upvalues: UserInputService (val), EventIngestService (val)
    local u2 = a1
    local u3 = a2
    local u4 = nil
    local u5 = nil

    pcall(function()
        -- Line: 61
        -- upvalues: UserInputService (upval), u4 (ref), u5 (ref), u2 (ref), u3 (ref), EventIngestService (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u4 = "console"
            u5 = "XboxOne"
            u2 = u2 or ""
            u3 = u3 or {}

            EventIngestService:SetRBXEventStream(u4, u5, u2, u3)
        end
    end)
end

function v1.UpdateHeartbeatObject(a1) -- Line: 117; upvalues: u58 (ref)
    pcall(function() -- Line: 87; upvalues: u58 (upval), a1 (val)
        u58:UpdateHeartbeatObject(a1)
    end)
end

function v1.ReportCounter(a1, a2) -- Line: 122; upvalues: UserInputService (val), u58 (ref)
    local u2 = a1
    local u3 = a2

    pcall(function() -- Line: 95; upvalues: UserInputService (upval), u2 (ref), u3 (ref), u58 (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u2 = u2 or ""
            u2 = "Xbox-" .. tostring(u2)
            u3 = u3 or 1

            u58:ReportCounter(u2, u3)
        end
    end)
end

function v1.reportPageChanged() -- Line: 126; upvalues: userInteractions (val), u74 (val)
    userInteractions(u74, "luaPage")
end

function v1.reportPageHeartbeat(a1, a2) -- Line: 131; upvalues: pageHeartbeat (val), u74 (val)
    pageHeartbeat(u74, a1, a2)
end

function v1.reportNavigation(a1, a2, a3)
    -- Line: 135
    -- upvalues: contentHistory (val), XboxPrimaryNavIXPTest (val), u76 (val), UserInputService (val)
    -- upvalues: EventIngestService (val), GetFIntXboxPrimaryNavABLogging (val)
    local v1 = contentHistory:getLastContentName()

    if a2 ~= v1 then
        local u7 = "Navigation"
        local u8 = {activationType = a1, toContent = a2, fromContent = v1, contentType = a3}
        local TenFoot = if not XboxPrimaryNavIXPTest.isUserEnrolled() then
            u76.Classic
        else
            u76.TenFoot
        u8.navigationVersion = TenFoot
        local u18 = nil
        local u19 = nil

        pcall(function()
            -- Line: 61
            -- upvalues: UserInputService (upval), u18 (ref), u19 (ref), u7 (ref), u8 (ref), EventIngestService (upval)
            if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
                u18 = "console"
                u19 = "XboxOne"
                u7 = u7 or ""
                u8 = u8 or {}

                EventIngestService:SetRBXEventStream(u18, u19, u7, u8)
            end
        end)

        if 1 < GetFIntXboxPrimaryNavABLogging() then
            print("[ANALYTICS] Navigation", "ActivationType:", a1, "| ContentName:", a2, "| ContentType:", a3, "| PrevContentName:", v1, "| NavigationVersion:", if not XboxPrimaryNavIXPTest.isUserEnrolled() then u76.Classic else u76.TenFoot)
        end
    end
end

local function reportNavigationLoaded(a1)
    -- Line: 153
    -- upvalues: contentHistory (val), XboxPrimaryNavIXPTest (val), u76 (val), UserInputService (val)
    -- upvalues: EventIngestService (val), GetFIntXboxPrimaryNavABLogging (val)
    local v1 = contentHistory:getLastContentName()

    if a1 ~= v1 then
        local u5 = "NavigationLoaded"
        local u6 = {toContent = a1, fromContent = v1}
        local TenFoot = if not XboxPrimaryNavIXPTest.isUserEnrolled() then
            u76.Classic
        else
            u76.TenFoot
        u6.navigationVersion = TenFoot
        local u16 = nil
        local u17 = nil

        pcall(function()
            -- Line: 61
            -- upvalues: UserInputService (upval), u16 (ref), u17 (ref), u5 (ref), u6 (ref), EventIngestService (upval)
            if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
                u16 = "console"
                u17 = "XboxOne"
                u5 = u5 or ""
                u6 = u6 or {}

                EventIngestService:SetRBXEventStream(u16, u17, u5, u6)
            end
        end)

        if 1 < GetFIntXboxPrimaryNavABLogging() then
            print("[ANALYTICS] NavigationLoaded ContentName:", a1, "| PrevContentName:", v1, "| NavigationVersion:", if not XboxPrimaryNavIXPTest.isUserEnrolled() then u76.Classic else u76.TenFoot)
        end
    end
end

function v1.reportNavigationLoaded(a1)
    -- Line: 174
    -- upvalues: XboxPrimaryNavIXPTest (val), reportNavigationLoaded (val)
    if XboxPrimaryNavIXPTest.isUserEnrolled() then
        reportNavigationLoaded(a1)
        return
    end

    spawn(function() -- Line: 178; upvalues: reportNavigationLoaded (upval), a1 (val)
        reportNavigationLoaded(a1)
    end)
end

function v1.reportBackNavigation(a1)
    -- Line: 182
    -- upvalues: contentHistory (val), XboxPrimaryNavIXPTest (val), u76 (val), UserInputService (val)
    -- upvalues: EventIngestService (val), GetFIntXboxPrimaryNavABLogging (val)
    local v1 = contentHistory:getLastContentName()
    local u5 = "NavigationBack"
    local u6 = {fromContent = a1, toContent = v1}
    local TenFoot = if not XboxPrimaryNavIXPTest.isUserEnrolled() then
        u76.Classic
    else
        u76.TenFoot
    u6.navigationVersion = TenFoot
    local u16 = nil
    local u17 = nil

    pcall(function()
        -- Line: 61
        -- upvalues: UserInputService (upval), u16 (ref), u17 (ref), u5 (ref), u6 (ref), EventIngestService (upval)
        if (UserInputService:GetPlatform()) == Enum.Platform.XBoxOne then
            u16 = "console"
            u17 = "XboxOne"
            u5 = u5 or ""
            u6 = u6 or {}

            EventIngestService:SetRBXEventStream(u16, u17, u5, u6)
        end
    end)

    if 1 < GetFIntXboxPrimaryNavABLogging() then
        print("[ANALYTICS] NavigationBack FromContent:", a1, "| ToContent:", v1, "| NavigationVersion:", if not XboxPrimaryNavIXPTest.isUserEnrolled() then u76.Classic else u76.TenFoot)
    end
end

local u93 = {
    WidgetId = "WidgetName",
    AppHubId = "AppHub",
    AvatarEditorScreenId = "AvatarEditorScreen",
    AvatarPaneId = "AvatarPane",
    AvatarTileId = "AvatarTile",
    BadgeOverlayId = "BadgeOverlay",
    BaseCarouselScreenId = "BaseCarouselScreen",
    BaseOverlayId = "BaseOverlay",
    BaseTileId = "BaseTile",
    ConfirmPromptId = "ConfirmPrompt",
    DisableCrossplayOverlayId = "DisableCrossplayOverlay",
    EnableCrossplayOverlayId = "EnableCrossplayOverlay",
    EngagementScreenId = "EngagementScreen",
    ErrorOverlayId = "ErrorOverlay",
    GameDetailId = "GameDetail",
    GameGenreScreenId = "GameGenreScreen",
    GamesPaneId = "GamesPane",
    GameSearchScreenId = "GameSearchScreen",
    HomePaneId = "HomePane",
    ImageOverlayId = "ImageOverlay",
    LinkAccountScreenId = "LinkAccountScreen",
    NoActionOverlayId = "NoActionOverlay",
    OutfitTileId = "OutfitTile",
    OverscanScreenId = "OverscanScreen",
    PurchasePackagePromptId = "PurchasePackagePrompt",
    ReportOverlayId = "ReportOverlay",
    RobuxBalanceOverlayId = "RobuxBalanceOverlay",
    SetAccountCredentialsScreenId = "SetAccountCredentialsScreen",
    SettingsScreenId = "SettingsScreen",
    SideBarId = "SideBar",
    SignInScreenId = "SignInScreen",
    SocialPaneId = "SocialPane",
    StorePaneId = "StorePane",
    TabDockId = "TabDock",
    UnlinkAccountOverlayId = "UnlinkAccountOverlay",
    UnlinkAccountScreenId = "UnlinkAccountScreen",
    TwoFactorScreen = "TwoFactorScreen",
    CrossDeviceLoginScreen = "CrossDeviceLoginScreen",
    StoreScreenId = "StoreScreen",
    SearchScreenId = "SearchScreen",
    PartyUiId = "PartyUi",
}
local u135 = {
    HomeId = "HomeTab",
    AvatarId = "AvatarTab",
    DiscoverId = "DiscoverTab",
    FriendsId = "FriendsTab",
    StoreId = "StoreTab",
    SearchId = "SearchTab",
    SettingsId = "SettingsTab",
}

function v1.WidgetNames(a1) -- Line: 251; upvalues: u93 (val)
    return u93 and u93[a1] or a1
end

function v1.TabNames(a1) -- Line: 259; upvalues: u135 (val)
    return u135 and u135[a1] or a1
end

return v1