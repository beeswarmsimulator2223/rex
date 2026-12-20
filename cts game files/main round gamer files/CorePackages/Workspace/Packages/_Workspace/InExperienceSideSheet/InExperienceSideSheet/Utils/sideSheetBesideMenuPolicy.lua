-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy
-- Decompile time: 7.34 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Chrome = require(Parent.Chrome)
local Display = require(Parent.Display)
local InGameMenu = require(Parent.CoreScriptsCommon).Constants.InGameMenu

require(Parent.InExperienceSideSheetStore.Types)
require(Parent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome.Enums.SideSheetOpenBehavior
local u63 = Vector2.new(InGameMenu.HubBarWidth + InGameMenu.HubPaddingX * 2, InGameMenu.PageMaxHeight + InGameMenu.HubBarHeight + InGameMenu.HubPaddingBottom)

local function centerMenuInArea(a1, a2) -- Line: 67; types: a2: userdata
    local v1 = math.min(a1.size.X, a2.X)
    local v2 = math.min(a1.size.Y, a2.Y)

    return {
        position = Vector2.new(a1.position.X + (a1.size.X - v1) / 2, a1.position.Y + (a1.size.Y - v2) / 2),
        size = Vector2.new(v1, v2),
    }
end

local function getAreaBesideSideSheet(a1, a2, a3)
    -- Line: 84
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), getSideSheetVisibility (val), getHasRoomForPeoplePage (val)
    -- upvalues: getSideSheetDrawerWidth (val), Constants (val), Display (val), centerMenuInArea (val), u63 (val)
    -- types: a1: number, a2: number
    local v1 = if not FFlagKeepSideSheetOpenBesideMenu then false else if a3 == nil then false else a3
    local v2 = if not FFlagKeepSideSheetOpenBesideMenu then
        getSideSheetVisibility()
    else
        getSideSheetVisibility(v1)

    if v2 and getHasRoomForPeoplePage(v1, a1) then
        local NominalSideSheetWidth = getSideSheetDrawerWidth(v1)

        if NominalSideSheetWidth <= 0 then
            NominalSideSheetWidth = Constants.NominalSideSheetWidth
        end

        local v3 = Display.GetDisplayStore(v1).getDeviceSafePadding(v1)
        local v4 = NominalSideSheetWidth
            + math.max(0, Constants.MenuScreenMargin - v3.left)
        local v5 = math.max(0, Constants.MenuScreenMargin - v3.right)
        local v6 = math.max(0, Constants.MenuScreenMargin - v3.top)

        return (centerMenuInArea(
            {
                position = Vector2.new(v4, v6),
                size = Vector2.new(math.max(0, a1 - v4 - v5), (math.max(0, a2 - v6 - (math.max(0, Constants.MenuScreenMargin - v3.bottom))))),
            },
            u63
        ))
    end

    return nil
end

return {
    doesMenuPageCloseSideSheet = doesMenuPageCloseSideSheet,
    doesMenuStayOpenAloneOnSideSheetRelease = function(a1, a2, a3)
        -- Line: 38
        -- upvalues: doesMenuPageCloseSideSheet (val), getHasRoomForPeoplePage (val)
        -- types: a1: boolean, a2: string?, a3: number?
        if not a1 then
            return false
        end

        if doesMenuPageCloseSideSheet(a2) then
            return true
        end

        local v1 = not getHasRoomForPeoplePage(false)

        if not v1 then
            v1 = false

            if a3 ~= nil then
                v1 = false

                if a3 > 0 then
                    v1 = not getHasRoomForPeoplePage(false, a3)
                end
            end
        end

        return v1
    end,
    getAreaBesideSideSheet = getAreaBesideSideSheet,
    getBesideSideSheetWindowArea = function(a1)
        -- Line: 118
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), Display (val), getAreaBesideSideSheet (val)
        local v1 = if not FFlagKeepSideSheetOpenBesideMenu then false else if a1 == nil then false else a1
        local v2 = Display.GetDisplayStore(v1).getViewportSize(v1)

        return (getAreaBesideSideSheet(v2.X, v2.Y, v1))
    end,
    getInGameMenuMaxSize = function() -- Line: 61; upvalues: u63 (val)
        return u63
    end,
    getWindowPositionBesideSideSheet = function(a1, a2, a3, a4)
        -- Line: 126
        -- upvalues: SideSheetOpenBehavior (val), getAreaBesideSideSheet (val)
        -- types: a2: Vector2, a3: userdata, a4: userdata
        if not (a1 == SideSheetOpenBehavior.WindowBesideSheet) then
            return a2
        end

        local v1 = getAreaBesideSideSheet(a4.X, a4.Y)

        if v1 == nil then
            return a2
        end

        return UDim2.fromOffset(v1.position.X, v1.position.Y)
    end,
    isWindowBesideSideSheet = function(a1) -- Line: 34; upvalues: SideSheetOpenBehavior (val)
        return a1 == SideSheetOpenBehavior.WindowBesideSheet
    end,
    shouldCloseSideSheetOnItemActivated = function(a1) -- Line: 24; upvalues: getHasRoomForPeoplePage (val), SideSheetOpenBehavior (val)
        if not getHasRoomForPeoplePage() or a1 == nil then
            return true
        end

        return a1 == SideSheetOpenBehavior.CloseSheet
    end,
}