-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.AXTooltipStore.createAXTooltipStore
-- Decompile time: 7.02 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local Signals = require(Parent.Signals)
local Constants = require(AvatarExperienceCommon.Constants)
local SafeAppStorageService = require(AvatarExperienceCommon.Lib.SafeAppStorageService)
local u21 = game:DefineFastString("AXTooltipAllowedTooltips", "")
local u27 = game:DefineFastFlag("AXTooltipUseMemStorage", false)
local u33 = game:DefineFastInt("AXTooltipMaxNumberOfTimesSeen", 2)

local function deserializeSeenTooltips(a1) -- Line: 30; types: a1: string
    local v1
    local v2 = {}
    local v3 = a1:split(",")
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = if not v2[j] then 1 else v2[j] + 1
        v2[j] = v1
    end

    return v2
end

local function serializeSeenTooltips(a1) -- Line: 42; upvalues: u33 (val); types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        for k = 1, (math.min(u33, j)) do
            table.insert(v1, i)
        end
    end

    return table.concat(v1, ",")
end

return function()
    -- Line: 54
    -- upvalues: u21 (val), SafeAppStorageService (val), Constants (val), u27 (val), deserializeSeenTooltips (val)
    -- upvalues: u33 (val), serializeSeenTooltips (val), Signals (val)
    local v1
    local v2 = u21:split(",")
    local v3 = deserializeSeenTooltips((SafeAppStorageService.getItem(Constants.AX_TOOLTIP_STORAGE_KEY, u27)))
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in v2, v6, v7 do
        v1 = v3[j] or 0

        if v1 < u33 then
            v4[j] = true
        end

        v5[j] = v1
    end

    SafeAppStorageService.setItem(Constants.AX_TOOLTIP_STORAGE_KEY, serializeSeenTooltips(v5), u27)
    SafeAppStorageService.flush()

    local u43, u44 = Signals.createSignal(v4)
    local u48, u49 = Signals.createSignal(v5)
    local u50 = {}

    return {
        getIsTooltipAllowedToBeShown = function(a1) -- Line: 87; upvalues: u50 (val), Signals (upval), u43 (val); types: a1: string
            if u50[a1] == nil then
                u50[a1] = (Signals.createComputed(function(a1_2) -- Line: 89; upvalues: u43 (upval), a1 (val)
                    return u43(a1_2)[a1] == true
                end))
            end

            return u50[a1]
        end,
        dismissTooltip = function(a1, a2)
            -- Line: 97
            -- upvalues: u43 (val), u44 (val), u48 (val), u33 (upval), SafeAppStorageService (upval), Constants (upval)
            -- upvalues: serializeSeenTooltips (upval), u27 (upval), u49 (val)
            -- types: a1: string, a2: boolean?
            local v1 = table.clone(u43(false))

            if v1[a1] ~= true then
                return
            end

            v1[a1] = false
            u44(v1)

            local v2 = u48(false)
            local v3 = v2[a1] or 0

            if not a2 then
                v2[a1] = u33
            elseif not (u33 <= v3) then
                v2[a1] = v3 + 1
            else
                v2[a1] = u33
            end

            SafeAppStorageService.setItem(Constants.AX_TOOLTIP_STORAGE_KEY, serializeSeenTooltips(v2), u27)
            SafeAppStorageService.flush()
            u49(v2)
        end,
    }
end