-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.RhodiumHelpers.testOnActivated
-- Decompile time: 1.50 ms

local CoreGui = game:GetService("CoreGui")
local Packages = script:FindFirstAncestor("Packages")
local Rhodium = require(Packages.Dev.Rhodium)
local Roact = require(Packages.Roact)
local Element = Rhodium.Element
local XPath = Rhodium.XPath
local mockStyle = require(script.Parent.Parent.UnitTestHelpers.mockStyle)

return function(a1) -- Line: 11; upvalues: Roact (val), mockStyle (val), CoreGui (val), XPath (val), Element (val)
    local u1 = false
    local v1 = Roact.mount(
        mockStyle(
            (Roact.createElement(
                "ScreenGui",
                {},
                {
                    buttonElement = Roact.createElement(
                        a1,
                        {
                            onActivated = function() -- Line: 16; upvalues: u1 (ref)
                                u1 = true
                            end,
                        }
                    ),
                }
            ))
        ),
        CoreGui,
        "TestRoot"
    )
    local v2 = Element.new((XPath.new("game.CoreGui.Children.buttonElement")))

    assert(v2:getRbxInstance() ~= nil, "button was nil")
    v2:click()
    wait(0)
    assert(if u1 then true else false, "button was not activated")
    Roact.unmount(v1)
end