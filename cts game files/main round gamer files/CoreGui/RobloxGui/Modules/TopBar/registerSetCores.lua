-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.registerSetCores
-- Decompile time: 1.42 ms

local StarterGui = game:GetService("StarterGui")
local CorePackages = game:GetService("CorePackages")
local FFlagTopBarSignalizeSetCores = (require(CorePackages.Workspace.Packages.InExperienceTopBar)).Flags.FFlagTopBarSignalizeSetCores
local SetTopBarEnabled = require(script.Parent.Actions.SetTopBarEnabled)

if FFlagTopBarSignalizeSetCores then
    return nil
end

return function(a1) -- Line: 12; upvalues: StarterGui (val), SetTopBarEnabled (val)
    StarterGui:RegisterSetCore(
        "TopbarEnabled",
        function(a1_2) -- Line: 13; upvalues: a1 (val), SetTopBarEnabled (upval)
            if type(a1_2) == "boolean" then
                a1:dispatch((SetTopBarEnabled(a1_2)))
                return
            end

            error("SetCore TopbarEnabled argument must be a boolean", 2)
        end
    )

    StarterGui:RegisterGetCore(
        "TopbarEnabled",
        function() -- Line: 21; upvalues: a1 (val)
            return a1:getState().displayOptions.topbarEnabled
        end
    )
end