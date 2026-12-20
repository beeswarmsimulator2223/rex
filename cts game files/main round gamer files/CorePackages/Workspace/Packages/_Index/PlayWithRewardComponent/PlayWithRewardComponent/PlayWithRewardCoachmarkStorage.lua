-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.PlayWithRewardCoachmarkStorage
-- Decompile time: 6.93 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("PlayWithRewardComponent").Parent
local SharedFlags = require(Parent.SharedFlags)
local t = require(Parent.t)
local FFlagPlayWithRewardCoachmarkOverlayFix = SharedFlags.FFlagPlayWithRewardCoachmarkOverlayFix
local u28 = game:DefineFastFlag("PlayWithRewardCoachmarkWindowResets", false)
local u34 = game:DefineFastInt("PlayWithRewardCoachmarkMaxImpressions", 3)
local u40 = game:DefineFastInt("PlayWithRewardCoachmarkMaxImpressions2", 3)
local v1 = game:DefineFastInt("PlayWithRewardCoachmarkWindowDays", 30)
local EngineFeature = game:GetEngineFeature("PlayWithRewardCoachmarkStorageKey")
local u52 = v1 * 86400
local u58 = t.interface({windowStartTime = t.number, impressionCount = t.number, isDismissed = t.boolean})

local function getDefaultState() -- Line: 49
    return {windowStartTime = 0, impressionCount = 0, isDismissed = false}
end

local function parseState(a1) -- Line: 57; upvalues: u58 (val)
    if not u58(a1) then
        return {windowStartTime = 0, impressionCount = 0, isDismissed = false}
    end

    return a1
end

local function readStateLookup()
    -- Line: 66
    -- upvalues: EngineFeature (val), AppStorageService (val), HttpService (val)
    if not EngineFeature then
        return nil
    end

    local success, err = pcall(function() -- Line: 71; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("PlayWithRewardCoachmark")
    end)

    if success and type(err) == "string" then
        if err == "" then
            return {}
        end

        local success_2, err_2 = pcall(function() -- Line: 82; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 and type(err_2) == "table" then
            return err_2
        end

        return {}
    end

    return nil
end

local function writeStateLookup(a1)
    -- Line: 92
    -- upvalues: HttpService (val), AppStorageService (val)
    -- types: a1: table
    local success, err = pcall(function() -- Line: 93; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONEncode(a1)
    end)

    if success and type(err) == "string" then
        return (pcall(function() -- Line: 100; upvalues: AppStorageService (upval), err (val)
            AppStorageService:SetItem("PlayWithRewardCoachmark", err)
            AppStorageService:Flush()
        end))
    end

    return false
end

local function mutateStateLookup(a1, a2)
    -- Line: 107
    -- upvalues: readStateLookup (val), u58 (val), writeStateLookup (val)
    -- types: a1: number, a2: function
    local v1 = readStateLookup()

    if v1 == nil then
        return false
    end

    local v2 = tostring(a1)
    local v3 = v1[v2]
    local v4 = a2(
        if u58(v3) then v3 else {windowStartTime = 0, impressionCount = 0, isDismissed = false}
    )

    if v4 == nil then
        return false
    end

    v1[v2] = v4

    return (writeStateLookup(v1))
end

local function hasWindowExpired(a1, a2) -- Line: 126; upvalues: u52 (val); types: a1: table, a2: number
    local v1 = false

    if 0 < a1.windowStartTime then
        v1 = u52 <= a2 - a1.windowStartTime
    end

    return v1
end

return {
    consumeImpressionIfEligible = function(a1)
        -- Line: 132
        -- upvalues: FFlagPlayWithRewardCoachmarkOverlayFix (val), u40 (val), u34 (val), EngineFeature (val), u52 (val)
        -- upvalues: u28 (val), readStateLookup (val), u58 (val), writeStateLookup (val)
        -- types: a1: number
        local u3 = if not FFlagPlayWithRewardCoachmarkOverlayFix then u34 else u40

        if EngineFeature and not (u3 <= 0) and not (u52 <= 0) then
            local v1
            local u10 = os.time()
            local u11 = {impressionCount = 1, isDismissed = false, windowStartTime = u10}

            local function v2(a1) -- Line: 148; upvalues: u11 (val), u10 (val), u52 (upval), u28 (upval), u3 (val)
                if a1.windowStartTime == 0 then
                    return u11
                end

                local v1 = false

                if 0 < a1.windowStartTime then
                    local v2 = u10 - a1.windowStartTime
                    v1 = u52 <= v2
                end

                if v1 then
                    if u28 then
                        return u11
                    end

                    return nil
                end

                if not a1.isDismissed and not (u3 <= a1.impressionCount) then
                    a1.impressionCount = a1.impressionCount + 1
                    return a1
                end

                return nil
            end

            local v3 = readStateLookup()

            if v3 == nil then
                return false
            end

            local v4 = tostring(a1)
            local v5 = v3[v4]
            local v6 = if u58(v5) then v5 else {windowStartTime = 0, impressionCount = 0, isDismissed = false}

            if v6.windowStartTime ~= 0 then
                v5 = false

                if 0 < v6.windowStartTime then
                    local v7 = u10 - v6.windowStartTime
                    v5 = u52 <= v7
                end

                if v5 then
                    v1 = if not u28 then nil else u11
                elseif v6.isDismissed then
                    v1 = nil
                elseif not (u3 <= v6.impressionCount) then
                    v6.impressionCount = v6.impressionCount + 1
                    v1 = v6
                else
                    v1 = nil
                end
            else
                v1 = u11
            end

            if v1 == nil then
                return false
            end

            v3[v4] = v1

            return (writeStateLookup(v3))
        end

        return false
    end,
    dismissCurrentWindow = function(a1) -- Line: 166; upvalues: readStateLookup (val), u58 (val), writeStateLookup (val); types: a1: number
        local v1

        local function v2(a1) -- Line: 167
            if a1.windowStartTime ~= 0 and not a1.isDismissed then
                a1.isDismissed = true
                return a1
            end

            return nil
        end

        local v3 = readStateLookup()

        if v3 == nil then
            return
        end

        local v4 = tostring(a1)
        local v5 = v3[v4]
        local v6 = if u58(v5) then v5 else {windowStartTime = 0, impressionCount = 0, isDismissed = false}

        if v6.windowStartTime == 0 then
            v1 = nil
        elseif not v6.isDismissed then
            v6.isDismissed = true
            v1 = v6
        else
            v1 = nil
        end

        if v1 == nil then
            return
        end

        v3[v4] = v1
        writeStateLookup(v3)
    end,
}