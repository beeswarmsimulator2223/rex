-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask
-- Decompile time: 0.55 ms

local _script = script
local WebTaskPage = require(_script.WebTaskPage)
local isAvailable = require(_script.isAvailable)
local openWebTask = require(_script.openWebTask)

return {
    Page = {AccountInfo = WebTaskPage.AccountInfo},
    isAvailable = isAvailable,
    openWebTask = function(a1, a2) -- Line: 22; upvalues: openWebTask (val)
        return openWebTask(a1, a2)
    end,
}