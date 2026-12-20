-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.MovementTooltipEvent
-- Decompile time: 1.13 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

require(script.Parent.Parent.EventType)

local Roact = require(CorePackages.Packages.Roact)
local VRFTUXToolTips = require(script.Parent.Parent.Parent.Components.Tooltips.VRFTUXToolTips)
local renderWithCoreScriptsStyleProvider = require(script.Parent.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local v1 = {Name = "MovementTooltipEvent"}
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
                            Text = "Turn",
                            Controller = Enum.UserCFrame.RightHand,
                            ButtonKeycode = Enum.KeyCode.ButtonR3,
                        },
                        {
                            Text = "Move",
                            Controller = Enum.UserCFrame.LeftHand,
                            ButtonKeycode = Enum.KeyCode.ButtonL3,
                        },
                        {
                            Text = "Jump",
                            Controller = Enum.UserCFrame.RightHand,
                            ButtonKeycode = Enum.KeyCode.ButtonA,
                        },
                    },
                }
            )),
        }),
        CoreGui:FindFirstChild("FTUXMenu"),
        "MovementTooltip"
    )
end

function v1.StopEvent() -- Line: 58; upvalues: u39 (ref), Roact (val)
    if u39 then
        Roact.unmount(u39)
    end
end

return v1