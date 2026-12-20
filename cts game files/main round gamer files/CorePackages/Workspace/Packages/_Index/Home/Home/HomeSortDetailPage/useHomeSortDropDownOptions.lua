-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.useHomeSortDropDownOptions
-- Decompile time: 0.71 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local buildHomeSortDropDownOptions = require(Home.HomeSortDetailPage.buildHomeSortDropDownOptions)
local HomeConstants = require(Home.HomeConstants)

return function()
    -- Line: 10
    -- upvalues: SduiSharedUtilities (val), HomeConstants (val), React (val), buildHomeSortDropDownOptions (val)
    local u6 = SduiSharedUtilities.useInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
    return React.useMemo(
        function() -- Line: 12; upvalues: buildHomeSortDropDownOptions (upval), u6 (val)
            return buildHomeSortDropDownOptions(u6)
        end,
        {u6}
    )
end