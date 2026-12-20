-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InExperienceSideSheet.SideSheetTraversalButtonContainer
-- Decompile time: 1.38 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local BackButtonController = require(RobloxGui.Modules.Settings.BackButtonController)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local SideSheetTraversalButton = InExperienceSideSheet.SideSheetTraversalButton
local FFlagAddTraversalBackButton = CoreScriptsRoactCommon.Traversal.Flags.FFlagAddTraversalBackButton
local InGameMenuBackButton = Enum.AdTeleportMethod.InGameMenuBackButton

if not FFlagAddTraversalBackButton
    and BackButtonController.hasReturnUniverse()
    and SideSheetTraversalButton ~= nil then
    return (React.memo(function(a1)
        -- Line: 26
        -- upvalues: React (val), BackButtonController (val), SideSheetTraversalButton (val), InGameMenuBackButton (val)
        -- types: a1: table
        local v1, u7 = React.useState(BackButtonController.getTooltipText())
        React.useEffect(
            function() -- Line: 29; upvalues: BackButtonController (upval), u7 (val)
                local u0 = true
                BackButtonController.onTooltipTextReady(function()
                    -- Line: 31
                    -- upvalues: u0 (ref), u7 (upval), BackButtonController (upval)
                    if u0 then
                        u7(BackButtonController.getTooltipText())
                    end
                end)

                return function() -- Line: 37; upvalues: u0 (ref)
                    u0 = false
                end
            end,
            {}
        )

        if SideSheetTraversalButton == nil then
            return nil
        end

        return React.createElement(
            SideSheetTraversalButton,
            {
                layoutOrder = a1.layoutOrder,
                text = v1,
                onActivated = function() -- Line: 49; upvalues: BackButtonController (upval), InGameMenuBackButton (upval)
                    BackButtonController.initiateBackButtonTeleport(InGameMenuBackButton)
                end,
            }
        )
    end))
end

return nil