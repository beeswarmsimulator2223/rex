-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.BackButtonController
-- Decompile time: 5.67 ms

local AdService = game:GetService("AdService")
local TeleportService = game:GetService("TeleportService")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local Promise = require(CorePackages.Packages.Promise)
local Roact = require(CorePackages.Packages.Roact)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local u44 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local EngineFeature = game:GetEngineFeature("TeleportHistoryButtons")
local FFlagMoveTraversalButtonToSideSheet = require(CorePackages.Workspace.Packages.SharedFlags).FFlagMoveTraversalButtonToSideSheet
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local u79 = false
local u90 = 0
local AdTeleportInfo, AdTeleportInfo_2 = AdService:GetAdTeleportInfo()

if AdTeleportInfo > 0 then
    if AdTeleportInfo_2 == 0 or AdTeleportInfo_2 == game.GameId then
        u90 = AdTeleportInfo

        if EngineFeature then
            u79 = true
        end
    end
end

if EngineFeature and u90 == 0 then
    local ThirdPartyTeleportInfo = TeleportService:GetThirdPartyTeleportInfo(false)

    if ThirdPartyTeleportInfo > 0 then
        u90 = ThirdPartyTeleportInfo
    end

    u79 = false
end

local function truncateWithEllipsis(a1, a2) -- Line: 39
    if a2 < #a1 then
        return (string.sub(a1, 1, a2 - 3)) .. "..."
    end

    return a1
end

local u93 = nil
local u112 = Promise.defer(function(a1)
    -- Line: 48
    -- upvalues: u90 (ref), GetGameNameAndDescription (val), u44 (val), u93 (ref), EngineFeature (val)
    if not (u90 > 0) then
        a1()
        return
    end

    ;(GetGameNameAndDescription(u44, u90)):andThen(function(a1)
        -- Line: 50
        -- upvalues: u93 (upval), EngineFeature (upval)
        u93 = a1.Name

        if EngineFeature then
            local Name = a1.Name
            u93 = if not (#Name > 30) then Name else (string.sub(Name, 1, 27)) .. "..."
        end
    end):await()

    a1()
end)
local u113 = {}

function u113.getTooltipText() -- Line: 64; upvalues: u93 (ref), RobloxTranslator (val)
    if u93 == nil then
        return RobloxTranslator:FormatByKey("InGame.CommonUI.Label.ReturnFallback")
    end

    return RobloxTranslator:FormatByKey(
        "InGame.CommonUI.Label.ReturnTo",
        {placeName = u93}
    )
end

function u113.getTooltipTextTimeout() -- Line: 74; upvalues: u93 (ref), Promise (val), u112 (val), u113 (val)
    if u93 == nil then
        Promise.any({u112, Promise.delay(1)}):await()
    end

    return u113.getTooltipText()
end

if FFlagMoveTraversalButtonToSideSheet then
    function u113.onTooltipTextReady(a1) -- Line: 82; upvalues: u112 (val); types: a1: function
        u112:andThen(a1)
    end
end

function u113.getMenuText() -- Line: 87; upvalues: Roact (val), u113 (val), u93 (ref), u112 (val)
    local v1, u6 = Roact.createBinding(u113.getTooltipText())

    if u93 == nil then
        pcall(function() -- Line: 90; upvalues: u112 (upval), u6 (val), u113 (upval)
            u112:andThen(function() -- Line: 91; upvalues: u6 (upval), u113 (upval)
                u6(u113.getTooltipText())
            end)
        end)
    end

    return v1
end

function u113.initiateBackButtonTeleport(a1)
    -- Line: 99
    -- upvalues: EngineFeature (val), u79 (ref), AdService (val), TeleportService (val)
    if EngineFeature then
        if not u79 then
            TeleportService:TeleportTrustedBackForth(false)
        else
            AdService:ReturnToPublisherExperience(a1)
        end
    end

    AdService:ReturnToPublisherExperience(a1)
end

function u113.hasReturnUniverse() -- Line: 110; upvalues: u90 (ref)
    return u90 > 0
end

return u113