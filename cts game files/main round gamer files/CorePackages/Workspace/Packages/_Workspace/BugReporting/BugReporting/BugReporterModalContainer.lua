-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterModalContainer
-- Decompile time: 0.86 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Parent.SystemInfoProtocol)
require(Parent.AppCommonLib)

local BugReporterModal = require(script.Parent.BugReporterModal)
local useBugReporterModalProps = require(script.Parent.useBugReporterModalProps)

require(script.Parent.BugReporterTypes)

local u38 = game:DefineFastInt("InAppBugReporterMinCommentLength", 15)

return function(a1)
    -- Line: 35
    -- upvalues: useBugReporterModalProps (val), Dash (val), u38 (val), React (val), BugReporterModal (val)
    -- types: a1: table
    return React.createElement(
        BugReporterModal,
        (useBugReporterModalProps(
            Dash.assign(
                a1,
                {minCommentLength = u38}
            )
        ))
    )
end