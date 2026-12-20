-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getHasRoomForPeoplePage
-- Decompile time: 3.52 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Display = require(Parent.Display)

require(Parent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local getSideSheetDrawerWidth = require(script.Parent.getSideSheetDrawerWidth)
local hasRoomForPeoplePage = require(script.Parent.hasRoomForPeoplePage)
local FFlagClosePeoplePageWhenNoRoomBesideSideSheet = Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu

return function(a1, a2)
    -- Line: 16
    -- upvalues: getSideSheetDrawerWidth (val), Constants (val), FFlagKeepSideSheetOpenBesideMenu (val), Display (val)
    -- upvalues: FFlagClosePeoplePageWhenNoRoomBesideSideSheet (val), hasRoomForPeoplePage (val)
    -- types: a2: number?
    local v1, v2, v3
    local NominalSideSheetWidth = getSideSheetDrawerWidth(if a1 ~= nil then a1 else false)

    if NominalSideSheetWidth <= 0 then
        NominalSideSheetWidth = Constants.NominalSideSheetWidth
    end

    if FFlagKeepSideSheetOpenBesideMenu then
        v2 = Display.GetDisplayStore(v1)
        v3 = v2.getDeviceSafePadding(v1)
        local X = if a2 == nil then v2.getViewportSize(v1).X else a2
        local v4 = NominalSideSheetWidth
            + math.max(0, Constants.MenuScreenMargin - v3.left)
        local v5 = math.max(0, Constants.MenuScreenMargin - v3.right)

        return Constants.MinMenuWidthBesideSideSheet
            * (NominalSideSheetWidth / Constants.NominalSideSheetWidth)
            <= X - v4 - v5
    end

    if not FFlagClosePeoplePageWhenNoRoomBesideSideSheet or a2 == nil then
        v3 = Display.GetDisplayStore(v1)
        local v6 = v3.getDeviceSafePadding(v1)
        v2 = v3.getViewportSize(v1).X - v6.left - v6.right
    else
        v2 = a2
    end

    return hasRoomForPeoplePage(v2, NominalSideSheetWidth)
end