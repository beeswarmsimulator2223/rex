-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.getOdpCheckpointDeepLinkRoute
-- Decompile time: 0.94 ms

local AppPage = require(script.Parent.Parent.RobloxAppEnums).AppPage
return function(a1) -- Line: 4; upvalues: AppPage (val); types: a1: table
    local odpSessionId = a1.odpSessionId

    if type(odpSessionId) == "string"
        and string.match(odpSessionId, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
        return {
            {
                {
                    name = AppPage.AmpV2Wizard,
                    extraProps = {
                        surface = "OdpWebViewHandoff",
                        flow = {name = "OdpCheckpointResume", props = {odpSessionId = odpSessionId}},
                    },
                },
            },
        }
    end

    return nil
end