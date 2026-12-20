-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useMakeupFtux
-- Decompile time: 5.93 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local SafeAppStorageService = AvatarExperienceCommon.Lib.SafeAppStorageService
local FFlagAXMakeupReleaseFTUX = AvatarExperienceFlags.FFlagAXMakeupReleaseFTUX
local u25 = game:DefineFastFlag("AXCatalogMakeupFtuxUseMemStorage", false)
local FFlagAXMakeupLayeringTooltipFTUX = AvatarExperienceFlags.FFlagAXMakeupLayeringTooltipFTUX
local FFlagAXSkipMakeupFTUX = AvatarExperienceFlags.FFlagAXSkipMakeupFTUX
local u33 = game:DefineFastInt("AXMakeupLayeringTooltipMaxSeenCount", 2)
local u39 = game:DefineFastInt("AXMakeupMax6LayersPromptMaxSeenCount", 3)
local u41 = if not FFlagAXMakeupLayeringTooltipFTUX then nil else false

local function getStorage() -- Line: 29; upvalues: SafeAppStorageService (val), u25 (val), HttpService (val)
    local u5 = SafeAppStorageService.getItem("AXCatalogMakeupFTUX", u25)

    if not u5 or u5 == "" then
        u5 = "{}"
    end

    local u6 = {}
    pcall(function() -- Line: 36; upvalues: u6 (ref), HttpService (upval), u5 (ref)
        u6 = HttpService:JSONDecode(u5)
    end)

    return u6
end

local function setStorage(a1)
    -- Line: 44
    -- upvalues: HttpService (val), SafeAppStorageService (val), u25 (val)
    -- types: a1: table
    pcall(function() -- Line: 45; upvalues: HttpService (upval), a1 (val), SafeAppStorageService (upval), u25 (upval)
        local v1 = HttpService:JSONEncode(a1)
        SafeAppStorageService.setItem("AXCatalogMakeupFTUX", v1, u25)
        SafeAppStorageService.flush()
    end)
end

return function()
    -- Line: 52
    -- upvalues: getStorage (val), HttpService (val), SafeAppStorageService (val), u25 (val)
    -- upvalues: FFlagAXSkipMakeupFTUX (val), u39 (val), FFlagAXMakeupLayeringTooltipFTUX (val), u41 (ref), u33 (val)
    -- upvalues: FFlagAXMakeupReleaseFTUX (val)
    local v1 = if not FFlagAXMakeupLayeringTooltipFTUX then
        nil
    else
        function() -- Line: 83; upvalues: FFlagAXSkipMakeupFTUX (upval), u41 (upval), getStorage (upval), u33 (upval)
            if FFlagAXSkipMakeupFTUX or u41 then
                return false
            end

            return (getStorage().makeupLayeringTooltipSeenCount or 0) < u33
        end
    local v2 = if not FFlagAXMakeupLayeringTooltipFTUX then
        nil
    else
        function()
            -- Line: 99
            -- upvalues: u41 (upval), getStorage (upval), HttpService (upval), SafeAppStorageService (upval)
            -- upvalues: u25 (upval)
            u41 = true
            local u2 = getStorage()
            u2.makeupLayeringTooltipSeenCount = (u2.makeupLayeringTooltipSeenCount or 0) + 1

            pcall(function()
                -- Line: 45
                -- upvalues: HttpService (upval), u2 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u2)
                SafeAppStorageService.setItem("AXCatalogMakeupFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end
    local v3 = if not FFlagAXMakeupReleaseFTUX then
        nil
    else
        function() -- Line: 110; upvalues: FFlagAXSkipMakeupFTUX (upval), getStorage (upval)
            if FFlagAXSkipMakeupFTUX then
                return false
            end

            return not getStorage().shownMakeupReleasePrompt
        end
    local v4 = if not FFlagAXMakeupReleaseFTUX then
        nil
    else
        function()
            -- Line: 121
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.shownMakeupReleasePrompt = true

            pcall(function()
                -- Line: 45
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMakeupFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end

    return {
        shouldShowMakeupMax6LayersPrompt = function() -- Line: 62; upvalues: FFlagAXSkipMakeupFTUX (upval), getStorage (upval), u39 (upval)
            if FFlagAXSkipMakeupFTUX then
                return false
            end

            local v1 = getStorage()
            local v2 = not v1.hideMakeupMax6LayersPrompt

            if v2 then
                v2 = true

                if v1.seenMakeupMax6LayersCount ~= nil then
                    v2 = v1.seenMakeupMax6LayersCount < u39
                end
            end

            return v2
        end,
        hideMakeupMax6LayersPrompt = function()
            -- Line: 75
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.hideMakeupMax6LayersPrompt = true

            pcall(function()
                -- Line: 45
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMakeupFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
        shouldShowMakeupLayeringTooltip = v1,
        markMakeupLayeringTooltipSeen = v2,
        shouldShowMakeupReleasePrompt = v3,
        setShownMakeupReleasePrompt = v4,
        incrementSeenMakeupMax6LayersPrompt = function()
            -- Line: 53
            -- upvalues: getStorage (upval), HttpService (upval), SafeAppStorageService (upval), u25 (upval)
            local u1 = getStorage()
            u1.seenMakeupMax6LayersCount = if u1.seenMakeupMax6LayersCount ~= nil then
                u1.seenMakeupMax6LayersCount + 1
            else
                1

            pcall(function()
                -- Line: 45
                -- upvalues: HttpService (upval), u1 (val), SafeAppStorageService (upval), u25 (upval)
                local v1 = HttpService:JSONEncode(u1)
                SafeAppStorageService.setItem("AXCatalogMakeupFTUX", v1, u25)
                SafeAppStorageService.flush()
            end)
        end,
    }
end