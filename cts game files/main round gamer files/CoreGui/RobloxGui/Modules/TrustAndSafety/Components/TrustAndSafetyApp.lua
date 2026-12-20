-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Components.TrustAndSafetyApp
-- Decompile time: 3.22 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local Parent = script.Parent.Parent
local SetScreenSize = require(Parent.Actions.SetScreenSize)
local ReportMenu = require(Parent.Components.ReportMenu)
local ReportDialog = require(Parent.Components.ReportDialog)
local ReportCategoryDialog = require(Parent.Components.ReportCategoryDialog)
local ReportSentDialog = require(Parent.Components.ReportSentDialog)
local Toast = require(Parent.Components.Toast)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local v1 = Roact.PureComponent:extend("TrustAndSafetyApp")
v1.validateProps = t.strictInterface({setScreenSize = t.callback})

function v1.init(a1) -- Line: 29
end

function v1.render(a1)
    -- Line: 31
    -- upvalues: Roact (val), VoiceStateContext (val), ReportCategoryDialog (val), ReportMenu (val), ReportDialog (val)
    -- upvalues: ReportSentDialog (val), Toast (val), renderWithCoreScriptsStyleProvider (val)
    local createElement = Roact.createElement
    local Provider = VoiceStateContext.Provider
    local v1 = {}
    local createElement_2 = Roact.createElement
    local v2 = {
        AutoLocalize = false,
        DisplayOrder = 8,
        IgnoreGuiInset = true,
        OnTopOfCoreBlur = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    v2[Roact.Change.AbsoluteSize] = a1.props.setScreenSize
    v1.Gui = createElement_2(
        "ScreenGui",
        v2,
        {
            Content = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    ReportCategoryDialog = Roact.createElement(ReportCategoryDialog),
                    ReportMenu = Roact.createElement(ReportMenu),
                    ReportDialog = Roact.createElement(ReportDialog),
                    ReportSentDialog = Roact.createElement(ReportSentDialog),
                    Toast = Roact.createElement(Toast),
                }
            ),
        }
    )

    return renderWithCoreScriptsStyleProvider({
        VoiceStateContextProvider = createElement(
            Provider,
            {},
            v1
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 58; upvalues: SetScreenSize (val)
        return {
            setScreenSize = function(a1_2) -- Line: 60; upvalues: a1 (val), SetScreenSize (upval)
                a1(SetScreenSize(a1_2.AbsoluteSize))
            end,
        }
    end
)(v1)