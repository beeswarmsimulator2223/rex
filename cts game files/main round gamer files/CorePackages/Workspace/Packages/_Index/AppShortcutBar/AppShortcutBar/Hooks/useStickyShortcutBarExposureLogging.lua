-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Hooks.useStickyShortcutBarExposureLogging
-- Decompile time: 1.49 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local React = require(Parent.React)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local logUnifyShortcutBarExposureLogged = require(AppShortcutBar.Telemetry.logUnifyShortcutBarExposureLogged)
local FFlagEnableStickyShortcutBarOnAllPlatforms = require(Parent.SharedFlags).FFlagEnableStickyShortcutBarOnAllPlatforms
local FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer = require(AppShortcutBar.Flags).FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer
local FFlagUnifyShortcutBarExposureTelemetry = (require(AppShortcutBar.Flags)).FFlagUnifyShortcutBarExposureTelemetry
local u29 = false

return function(a1)
    -- Line: 17
    -- upvalues: React (val), u29 (ref), FFlagUnifyShortcutBarExposureTelemetry (val)
    -- upvalues: logUnifyShortcutBarExposureLogged (val), FFlagEnableStickyShortcutBarOnAllPlatforms (val)
    -- upvalues: IXPServiceWrapper (val), FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer (val)
    -- types: a1: boolean
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 18
            -- upvalues: u29 (upval), a1 (val), FFlagUnifyShortcutBarExposureTelemetry (upval)
            -- upvalues: logUnifyShortcutBarExposureLogged (upval), FFlagEnableStickyShortcutBarOnAllPlatforms (upval)
            -- upvalues: IXPServiceWrapper (upval), FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer (upval)
            if not u29 and a1 then
                u29 = true

                if FFlagUnifyShortcutBarExposureTelemetry then
                    logUnifyShortcutBarExposureLogged(FFlagEnableStickyShortcutBarOnAllPlatforms)
                end

                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer)
            end
        end,
        v1
    )
end