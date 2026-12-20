-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.navigationReducer
-- Decompile time: 2.26 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = (require(CorePackages.Packages.InGameMenuDependencies)).Cryo
local Parent = script.Parent.Parent
local Pages = require(Parent.Components.Pages)
local NavigateBack = require(Parent.Actions.NavigateBack)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)

return function(a1, a2) -- Line: 12; upvalues: Pages (val), NavigateBack (val), Cryo (val), SetCurrentPage (val)
    local v1 = Pages.pagesByKey[a1.menuPage]

    if a2.type ~= NavigateBack.name then
        if a2.type == SetCurrentPage.name then
            return Cryo.Dictionary.join(
                a1,
                {currentlyOpenBubble = Cryo.None}
            )
        end

        return a1
    end

    if a1.respawn.dialogOpen then
        return Cryo.Dictionary.join(
            a1,
            {
                respawn = Cryo.Dictionary.join(
                    a1.respawn,
                    {dialogOpen = false}
                ),
            }
        )
    end

    if a1.report.dialogOpen then
        return Cryo.Dictionary.join(
            a1,
            {
                report = Cryo.Dictionary.join(
                    a1.report,
                    {dialogOpen = false}
                ),
            }
        )
    end

    if a1.menuPage then
        local parentPage = v1.parentPage

        if parentPage ~= nil then
            return Cryo.Dictionary.join(
                a1,
                {menuPage = parentPage}
            )
        end
    end

    return a1
end