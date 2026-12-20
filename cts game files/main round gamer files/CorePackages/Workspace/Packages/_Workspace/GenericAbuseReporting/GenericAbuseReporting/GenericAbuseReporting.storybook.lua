-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting["GenericAbuseReporting.storybook"]
-- Decompile time: 2.55 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local FoundationProvider = Foundation.FoundationProvider
local MockProviders = require(script.Parent.MockProviders)
local Dictionary = Cryo.Dictionary
local Logger = require(GenericAbuseReporting.Logger)

Logger:addSink({
    maxLevel = Logger.Levels.fromString("trace"),
    log = function(a1, a2, a3) -- Line: 17
        print((("[%*] %*"):format(a3.loggerName, a2)))
    end,
})

return {
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 25; upvalues: Dictionary (val), React (val), MockProviders (val), FoundationProvider (val)
        return function(a1_2)
            -- Line: 26
            -- upvalues: Dictionary (upval), React (upval), MockProviders (upval), FoundationProvider (upval), a1 (val)
            return React.createElement(
                MockProviders,
                {},
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {
                            colorMode = "Dark",
                            preferences = a1_2.settings,
                            overlayGui = a1_2.focus,
                        },
                        {
                            story = React.createElement(
                                a1,
                                (Dictionary.union(
                                    a1_2,
                                    a1_2.definition and a1_2.definition.props or {}
                                ))
                            ),
                        }
                    ),
                }
            )
        end
    end,
    storyRoots = {GenericAbuseReporting},
}