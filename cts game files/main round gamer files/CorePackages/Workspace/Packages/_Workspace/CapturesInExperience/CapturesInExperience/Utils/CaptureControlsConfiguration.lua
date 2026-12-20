-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.CaptureControlsConfiguration
-- Decompile time: 6.04 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Cryo = require(Parent.Cryo)
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local getLocalUserId = require(Parent_2.Utils.getLocalUserId)
local Constants = require(Parent_2.Constants)
local EngineFeature = game:GetEngineFeature("CaptureControlsAppStorageEnabled")
local u46 = Vector2.new(1, 0.5)
local v1 = {}
local u48 = {}
local u52 = tostring(game.GameId)
local u55 = getLocalUserId(Players)
local u61 = game:DefineFastInt("CaptureControlsStoredAnchorPoints", 100)

function v1.getStoredSnapAnchorPoint()
    -- Line: 28
    -- upvalues: EngineFeature (val), u55 (val), u46 (val), AppStorageService (val), Constants (val), HttpService (val)
    -- upvalues: u48 (ref), getDeepValue (val), u52 (val)
    if EngineFeature and u55 then
        local success, err = pcall(function() -- Line: 33; upvalues: AppStorageService (upval), Constants (upval)
            return AppStorageService:GetItem(Constants.CaptureControlsPositionStorageKey)
        end)

        if not success then
            return u46
        end

        local success_2, err_2 = pcall(function() -- Line: 41; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if not success_2 then
            return u46
        end

        u48 = err_2
        local v1 = getDeepValue(err_2, string.format("%s.%s", u55, u52))

        if not v1 then
            return u46
        end

        return (Vector2.new(v1.X, v1.Y))
    end

    return u46
end

function v1.setStoredSnapAnchorPoint(a1)
    -- Line: 62
    -- upvalues: EngineFeature (val), u55 (val), u48 (ref), u52 (val), Cryo (val), u61 (val), AppStorageService (val)
    -- upvalues: Constants (val), HttpService (val)
    -- types: a1: userdata
    if EngineFeature and u55 then
        local v1
        local v2 = {X = a1.X, Y = a1.Y, timestamp = os.time()}
        local u46 = u48[u55]

        if not u46 then
            u46 = {}
        end

        u46[u52] = v2
        local v3 = Cryo.Dictionary.keys(u46)

        if u61 < #v3 then
            v1 = Cryo.List.sort(
                v3,
                function(a1, a2) -- Line: 79; upvalues: u46 (ref)
                    local timestamp = u46[a1].timestamp
                    return u46[a2].timestamp < timestamp
                end
            )
            local u39 = Cryo.List.toSet(Cryo.List.removeRange(v1, u61 + 1, #v1))
            u46 = Cryo.Dictionary.filter(
                u46,
                function(a1, a2) -- Line: 86; upvalues: u39 (val)
                    return u39[a2]
                end
            )
        end

        v1 = Cryo.Dictionary.union(
            u48,
            {[u55] = u46}
        )
        AppStorageService:SetItem(Constants.CaptureControlsPositionStorageKey, (HttpService:JSONEncode(v1)))

        u48 = v1
    end
end

return v1