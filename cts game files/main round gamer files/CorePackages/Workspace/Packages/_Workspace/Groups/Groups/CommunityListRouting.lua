-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.CommunityListRouting
-- Decompile time: 2.43 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Display = require(Parent.Display)
local Responsive = require(Parent.Responsive)

require(Parent.Signals)

local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableLuaCommunityList = SharedFlags.FFlagEnableLuaCommunityList
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane

local function getIsCompactTouch(a1) -- Line: 11; upvalues: Display (val), Responsive (val)
    return Responsive.getIsCompactTouch(Display.GetDisplayStore(false).getViewportSize(a1), (Responsive.GetInputModeStore(false).getPreferredInputType(a1)))
end

local function getIsDirectionalInput() -- Line: 19; upvalues: Responsive (val)
    return (Responsive.GetInputModeStore(false).getPreferredInputType(false))
        == Responsive.Input.Directional
end

return {
    getIsCompactTouch = getIsCompactTouch,
    getShouldOpenGroupOverviewPane = function() -- Line: 37; upvalues: FFlagEnableGroupOverviewPane (val), Responsive (val), getIsCompactTouch (val)
        if not FFlagEnableGroupOverviewPane
            or (Responsive.GetInputModeStore(false).getPreferredInputType(false))
                == Responsive.Input.Directional then
            return false
        end

        return getIsCompactTouch(false)
    end,
    getShouldUseLuaCommunityList = function()
        -- Line: 23
        -- upvalues: FFlagEnableLuaCommunityList (val), Responsive (val), FFlagEnableGroupOverviewPane (val)
        -- upvalues: getIsCompactTouch (val)
        if not FFlagEnableLuaCommunityList
            or (Responsive.GetInputModeStore(false).getPreferredInputType(false))
                == Responsive.Input.Directional then
            return false
        end

        if FFlagEnableGroupOverviewPane then
            return true
        end

        return getIsCompactTouch(false)
    end,
    isValidGroupId = function(a1) -- Line: 50; upvalues: Groups (val)
        return require(Groups.Common.getGroupSduiPageConfig).isValidGroupId(a1)
    end,
}