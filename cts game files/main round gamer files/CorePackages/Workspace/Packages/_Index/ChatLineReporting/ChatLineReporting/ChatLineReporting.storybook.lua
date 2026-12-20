-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting["ChatLineReporting.storybook"]
-- Decompile time: 1.04 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local MockProviders = require(script.Parent.MockProviders)
local Dictionary = Cryo.Dictionary

return {
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 14; upvalues: Dictionary (val), React (val), MockProviders (val)
        return function(a1_2)
            -- Line: 15
            -- upvalues: Dictionary (upval), React (upval), MockProviders (upval), a1 (val)
            return React.createElement(
                MockProviders,
                {},
                {
                    story = React.createElement(
                        a1,
                        (Dictionary.union(
                            a1_2,
                            a1_2.definition and a1_2.definition.props or {}
                        ))
                    ),
                }
            )
        end
    end,
    storyRoots = {ChatLineReporting},
}