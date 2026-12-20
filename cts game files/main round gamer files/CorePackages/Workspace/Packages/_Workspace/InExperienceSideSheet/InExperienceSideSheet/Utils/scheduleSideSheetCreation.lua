-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.scheduleSideSheetCreation
-- Decompile time: 3.18 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Signals = require(Parent.Signals)
local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local SideSheetLoadBehavior = Constants.SideSheetLoadBehavior
local FIntSideSheetLoadBehavior = Flags.FIntSideSheetLoadBehavior
local u24 = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.Startup
local u29 = FIntSideSheetLoadBehavior == SideSheetLoadBehavior.AfterGameLoaded
local u30 = {}

local function getGameLoadState() -- Line: 25
    return {
        isLoaded = function() -- Line: 27
            return game:IsLoaded()
        end,
        loaded = game.Loaded,
    }
end

return function(a1, a2)
    -- Line: 34
    -- upvalues: u24 (val), u29 (val), u30 (val), Signals (val), getSideSheetVisibility (val)
    -- types: a1: function, a2: table?
    local createOnce
    local v1 = a2
        or {
            isLoaded = function() -- Line: 27
                return game:IsLoaded()
            end,
            loaded = game.Loaded,
        }

    if u24 then
        a1()
        return
    end

    if u29 and v1.isLoaded() then
        a1()
        return
    end

    local u12 = false
    local u13 = nil
    local u14 = nil

    function createOnce()
        -- Line: 46
        -- upvalues: u12 (ref), u30 (upval), createOnce (val), u13 (ref), u14 (ref), a1 (val)
        if u12 then
            return
        end

        u12 = true
        u30[createOnce] = nil

        if u13 then
            u13()

            u13 = nil
        end

        if u14 then
            u14:Disconnect()

            u14 = nil
        end

        a1()
    end

    u30[createOnce] = true
    u13 = (Signals.createEffect(function(a1) -- Line: 67; upvalues: getSideSheetVisibility (upval), createOnce (val)
        if getSideSheetVisibility(a1) then
            task.defer(createOnce)
        end
    end))

    if u29 then
        u14 = (v1.loaded:Once(createOnce))
    end
end