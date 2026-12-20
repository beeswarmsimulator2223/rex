-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.PerspectiveTooltipEvent
-- Decompile time: 0.94 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

require(script.Parent.Parent.EventType)

local Roact = require(CorePackages.Packages.Roact)
local VRFTUXToolTips = require(script.Parent.Parent.Parent.Components.Tooltips.VRFTUXToolTips)
local renderWithCoreScriptsStyleProvider = require(script.Parent.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local v1 = {Name = "PerspectiveTooltipEvent"}
local u39 = nil

function v1.StartEvent()
    -- Line: 27
    -- upvalues: Roact (val), VRFTUXToolTips (val), renderWithCoreScriptsStyleProvider (val), u39 (ref), CoreGui (val)
    u39 = Roact.mount(
        renderWithCoreScriptsStyleProvider({
            (Roact.createElement(
                VRFTUXToolTips,
                {
                    tooltipButtons = {
                        {
                            Text = "Press",
                            Controller = Enum.UserCFrame.RightHand,
                            ButtonKeycode = Enum.KeyCode.ButtonR3,
                        },
                    },
                }
            )),
        }),
        CoreGui:FindFirstChild("FTUXMenu"),
        "PerspectiveTooltip"
    )
end

function v1.StopEvent() -- Line: 48; upvalues: u39 (ref), Roact (val)
    if u39 then
        Roact.unmount(u39)
    end
end

return v1