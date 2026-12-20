-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.RCCProfilerDataCompleteListener
-- Decompile time: 1.67 ms

local CorePackages = game:GetService("CorePackages")
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Actions = script.Parent.Parent.Parent.Actions
local AppendRecentDumpPath = require(Actions.AppendRecentDumpPath)
local SetRCCProfilerState = require(Actions.SetRCCProfilerState)
local v1 = Roact.Component:extend("RCCProfilerDataCompleteListener")

function v1.didMount(a1) -- Line: 13; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 then
        a1.completeSignal = v1.RCCProfilerDataComplete:Connect(function(a1_2, a2) -- Line: 16; upvalues: a1 (val)
            if a1.props.waitingForRecording then
                if not a1_2 then
                    warn(a2)
                    a1.props.dispatchSetRCCProfilerState(false)

                    return
                end

                a1.props.dispatchSetRCCProfilerState(false, a2)
                a1.props.dispatchAppendRecentDumpPath(a2)
            end
        end)
    end
end

function v1.willUnmount(a1) -- Line: 30
    if a1.completeSignal then
        a1.completeSignal:Disconnect()

        a1.completeSignal = nil
    end
end

function v1.render(a1) -- Line: 37
    return nil
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 41
        return {waitingForRecording = a1.MicroProfiler.waitingForRecording}
    end,
    function(a1) -- Line: 47; upvalues: AppendRecentDumpPath (val), SetRCCProfilerState (val)
        return {
            dispatchAppendRecentDumpPath = function(a1_2) -- Line: 49; upvalues: a1 (val), AppendRecentDumpPath (upval); types: a1_2: string
                a1(AppendRecentDumpPath(a1_2))
            end,
            dispatchSetRCCProfilerState = function(a1_2, a2) -- Line: 52; upvalues: a1 (val), SetRCCProfilerState (upval)
                a1(SetRCCProfilerState(a1_2, a2))
            end,
        }
    end
)(v1)