-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadVoiceAbuseReportScreen.SquadVoiceAbuseReportScreen
-- Decompile time: 1.15 ms

local Squads = script:FindFirstAncestor("Squads")
local FFlagSquadsEnableFoundationTestIds = require(Squads.Flags.FFlagSquadsEnableFoundationTestIds)

require(Squads.Common.ModelTypes)

local SquadVoiceAbuseReport = require(script.Parent.SquadVoiceAbuseReport)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local Foundation = dependencies.Foundation

return function(a1)
    -- Line: 14
    -- upvalues: React (val), Foundation (val), FFlagSquadsEnableFoundationTestIds (val), SquadVoiceAbuseReport (val)
    local navigation = a1.navigation
    local v1 = navigation.getParam("reportData", nil)

    assert(v1 ~= nil, "SquadVoiceAbuseReportScreen requires reportData to be passed in")

    return React.createElement(
        Foundation.View,
        {
            Size = UDim2.new(1, 0, 1, 0),
            padding = UDim.new(0, 12),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            sizeConstraint = {MaxSize = Vector2.new(800, 450)},
            testId = if not FFlagSquadsEnableFoundationTestIds then nil else "--social-squad-voice-abuse-report-screen",
        },
        {
            abuseReportFlow = React.createElement(
                SquadVoiceAbuseReport,
                {
                    reportData = v1,
                    onAbandon = navigation.pop,
                    onComplete = navigation.pop,
                }
            ),
        }
    )
end