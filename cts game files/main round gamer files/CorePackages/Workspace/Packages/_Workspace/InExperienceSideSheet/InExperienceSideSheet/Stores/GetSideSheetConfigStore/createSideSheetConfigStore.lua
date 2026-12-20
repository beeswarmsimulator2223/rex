-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Stores.GetSideSheetConfigStore.createSideSheetConfigStore
-- Decompile time: 3.17 ms

local GuiService = game:GetService("GuiService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Signals = require(Parent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu
local u23 = game:DefineFastInt("MaxIGMBackgroundTransparencyPercent", 30)

return function()
    -- Line: 32
    -- upvalues: Signals (val), FFlagKeepSideSheetOpenBesideMenu (val), Parent (val), GuiService (val), u23 (val)
    local getWindowShownBesideSideSheet, setWindowShownBesideSideSheet, v1, v2
    local v3, u4 = Signals.createSignal(0)
    local v4, v5 = Signals.createSignal(0)
    local v6, v7 = Signals.createSignal(false)
    local v8, v9 = Signals.createSignal(false)

    if not FFlagKeepSideSheetOpenBesideMenu then
        v1 = nil
        v2 = nil
        getWindowShownBesideSideSheet = nil
        setWindowShownBesideSideSheet = nil
    else
        local v10, v11 = Signals.createSignal(false)
        v1 = v10
        v2 = v11
        v11 = require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false)
        getWindowShownBesideSideSheet = v11.getWindowShownBesideSideSheet
        setWindowShownBesideSideSheet = v11.setWindowShownBesideSideSheet
    end

    local function updateBackgroundTransparency() -- Line: 54; upvalues: u4 (val), GuiService (upval), u23 (upval)
        return u4(GuiService.PreferredTransparency * u23 / 100)
    end

    u4(GuiService.PreferredTransparency * u23 / 100)

    local u63 = (GuiService:GetPropertyChangedSignal("PreferredTransparency")):Connect(function()
        -- Line: 63
        -- upvalues: u4 (val), GuiService (upval), u23 (upval)
        u4(GuiService.PreferredTransparency * u23 / 100)
    end)

    return {
        getBackgroundTransparency = v3,
        getSideSheetDrawerWidth = v4,
        setSideSheetDrawerWidth = v5,
        getIsPeoplePageOpen = v6,
        setIsPeoplePageOpen = v7,
        getDidSideSheetOpenWithPeoplePage = v8,
        setDidSideSheetOpenWithPeoplePage = v9,
        getIsMenuShownBesideSideSheet = v1,
        setIsMenuShownBesideSideSheet = v2,
        getWindowShownBesideSideSheet = getWindowShownBesideSideSheet,
        setWindowShownBesideSideSheet = setWindowShownBesideSideSheet,
        cleanUp = function() -- Line: 67; upvalues: u63 (val)
            u63:Disconnect()
        end,
    }
end