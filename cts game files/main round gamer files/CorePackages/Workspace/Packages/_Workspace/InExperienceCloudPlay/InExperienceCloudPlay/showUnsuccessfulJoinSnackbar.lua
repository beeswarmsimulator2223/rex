-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.showUnsuccessfulJoinSnackbar
-- Decompile time: 2.21 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local Foundation = require(Parent.Foundation)

require(Parent.InExperienceLocales)

local TransientUIOverlay = require(Parent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local DefaultLoadingScreen = require(InExperienceCloudPlay.DefaultLoadingScreen)
local UnsuccessfulJoin = require(InExperienceCloudPlay.UnsuccessfulJoin)
local u29 = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarSeconds", 7)

return function(a1)
    -- Line: 15
    -- upvalues: UnsuccessfulJoin (val), TransientUIOverlay (val), Foundation (val), u29 (val), CloudPlayTelemetry (val)
    -- upvalues: DefaultLoadingScreen (val)
    local v1, u4 = UnsuccessfulJoin.consumeUnsuccessfulJoin()

    if not v1 then
        return
    end

    local function show()
        -- Line: 23
        -- upvalues: TransientUIOverlay (upval), a1 (val), Foundation (upval), u29 (upval), CloudPlayTelemetry (upval)
        -- upvalues: u4 (val)
        TransientUIOverlay.displaySnackbar(
            {
                kind = "snackbar",
                title = a1:Format("Feature.CloudClient.Label.CloudPlayJoinFailed"),
                icon = Foundation.Enums.IconName.TriangleExclamation,
            },
            u29
        )

        CloudPlayTelemetry.logUnsuccessfulJoinSnackbarShown(u4, "connection_failure")
    end

    if DefaultLoadingScreen.isRemoved() then
        show()
        return
    end

    local u11 = nil
    u11 = (DefaultLoadingScreen.subscribeRemoved(function() -- Line: 37; upvalues: u11 (ref), show (val)
        u11()
        show()
    end))
end