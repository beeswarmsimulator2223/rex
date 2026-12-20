-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Actions.SetGameProductInfo
-- Decompile time: 1.92 ms

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local Rodux = require(Parent.Rodux)
local ArgCheck = require(Parent.ArgCheck)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "table", "SetGameProductInfo action expects productInfo to be a table")
        return {productInfo = a1}
    end
)