-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.FrontButtonController
-- Decompile time: 4.78 ms

local TeleportService = game:GetService("TeleportService")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local Promise = require(CorePackages.Packages.Promise)
local Roact = require(CorePackages.Packages.Roact)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local u39 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local EngineFeature = game:GetEngineFeature("TeleportHistoryButtons")
local u69 = 0
local v1 = 0

if EngineFeature then
    local ThirdPartyTeleportInfo, ThirdPartyTeleportInfo_2 = TeleportService:GetThirdPartyTeleportInfo(true)
    v1 = ThirdPartyTeleportInfo
end

if EngineFeature and v1 > 0 then
    u69 = v1
end

local function truncateWithEllipsis(a1, a2) -- Line: 30
    if a2 < #a1 then
        return (string.sub(a1, 1, a2 - 3)) .. "..."
    end

    return a1
end

local u71 = nil
local u82 = Promise.defer(function(a1)
    -- Line: 39
    -- upvalues: u69 (ref), GetGameNameAndDescription (val), u39 (val), u71 (ref)
    if not (u69 > 0) then
        a1()
        return
    end

    ;(GetGameNameAndDescription(u39, u69)):andThen(function(a1) -- Line: 41; upvalues: u71 (upval)
        local Name = a1.Name
        u71 = if not (#Name > 30) then Name else (string.sub(Name, 1, 27)) .. "..."
    end):await()

    a1()
end)
local u83 = {}

function u83.getTooltipText() -- Line: 51; upvalues: u71 (ref), RobloxTranslator (val)
    if u71 == nil then
        return RobloxTranslator:FormatByKey("InGame.CommonUI.Label.ReturnFallback")
    end

    return RobloxTranslator:FormatByKey(
        "InGame.CommonUI.Label.ReturnTo",
        {placeName = u71}
    )
end

function u83.getTooltipTextTimeout() -- Line: 61; upvalues: u71 (ref), Promise (val), u82 (val), u83 (val)
    if u71 == nil then
        Promise.any({u82, Promise.delay(1)}):await()
    end

    return u83.getTooltipText()
end

function u83.getMenuText() -- Line: 67; upvalues: Roact (val), u83 (val), u71 (ref), u82 (val)
    local v1, u6 = Roact.createBinding(u83.getTooltipText())

    if u71 == nil then
        pcall(function() -- Line: 70; upvalues: u82 (upval), u6 (val), u83 (upval)
            u82:andThen(function() -- Line: 71; upvalues: u6 (upval), u83 (upval)
                u6(u83.getTooltipText())
            end)
        end)
    end

    return v1
end

function u83.initiateFrontButtonTeleport() -- Line: 78; upvalues: EngineFeature (val), TeleportService (val)
    if EngineFeature then
        TeleportService:TeleportTrustedBackForth(true)
    end
end

function u83.hasReturnUniverse() -- Line: 83; upvalues: u69 (ref)
    return u69 > 0
end

return u83