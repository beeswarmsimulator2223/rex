-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.SheetContext
-- Decompile time: 1.03 ms

local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local React = require(Parent.React)

require(script.Parent.SheetType)

return React.createContext({
    hasFullBleed = false,
    hasRadius = true,
    setSheetHeightAvailable = function(a1) -- Line: 11; types: a1: number
        error("No SheetContext available")
    end,
    setActionsHeight = function(a1) -- Line: 15; types: a1: number
        error("No SheetContext available")
    end,
    setHasActionsDivider = function(a1) -- Line: 19; types: a1: boolean
        error("No SheetContext available")
    end,
    setSheetContentHeight = function(a1) -- Line: 23; types: a1: number
        error("No SheetContext available")
    end,
    setInnerScrollY = function(a1) -- Line: 30; types: a1: number
        error("No SheetContext available")
    end,
    setHasHeader = function(a1) -- Line: 34; types: a1: boolean
        error("No SheetContext available")
    end,
    setFullBleedHeight = function(a1) -- Line: 39; types: a1: number
        error("No SheetContext available")
    end,
    setContentStartRef = function(a1) -- Line: 49
    end,
})