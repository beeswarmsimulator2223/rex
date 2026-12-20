-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.ScreenSizeConnector
-- Decompile time: 3.98 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local SetScreenSize = require(Parent.Actions.SetScreenSize)
local EventConnection = require(script.Parent.EventConnection)
local v1 = Roact.PureComponent:extend("ScreenSizeConnector")

function v1.init(a1) -- Line: 15; upvalues: Roact (val)
    a1.state = {}
    a1.folderRef = Roact.createRef()
end

function v1.render(a1) -- Line: 23; upvalues: Roact (val), EventConnection (val)
    if a1.state.layerCollector then
        local AbsoluteSize = a1.state.layerCollector.AbsoluteSize
        a1.props.setScreenSize(AbsoluteSize.X, AbsoluteSize.Y)

        return (Roact.createElement(
            EventConnection,
            {
                event = a1.state.layerCollector:GetPropertyChangedSignal("AbsoluteSize"),
                callback = function() -- Line: 29; upvalues: AbsoluteSize (ref), a1 (val)
                    AbsoluteSize = a1.state.layerCollector.AbsoluteSize
                    a1.props.setScreenSize(AbsoluteSize.X, AbsoluteSize.Y)
                end,
            }
        ))
    end

    local createElement_2 = Roact.createElement
    local v1 = {}
    v1[Roact.Ref] = a1.folderRef

    return createElement_2("Folder", v1)
end

function v1:watchFolderAncestery() -- Line: 41
    if self.folderRef.current and self.ancesteryConnection == nil then
        local u9 = self.folderRef.current:FindFirstAncestorWhichIsA("LayerCollector")

        if not u9 then
            self.ancesteryConnection = self.folderRef.current.AncestryChanged:Connect(function()
                -- Line: 49
                -- upvalues: self (val), u9 (ref)
                if self.folderRef.current then
                    u9 = self.folderRef.current:FindFirstAncestorWhichIsA("LayerCollector")

                    if u9 then
                        self:setState({layerCollector = u9})
                    end
                end
            end)
        else
            self:setState({layerCollector = u9})
        end
    end
end

function v1.didMount(a1) -- Line: 63
    a1:watchFolderAncestery()
end

function v1.didUpdate(a1) -- Line: 67
    if not a1.state.layerCollector then
        a1:watchFolderAncestery()
        return
    end

    if a1.ancesteryConnection then
        a1.ancesteryConnection:Disconnect()

        a1.ancesteryConnection = nil
    end
end

function v1.willUnmount(a1) -- Line: 76
    if a1.ancesteryConnection then
        a1.ancesteryConnection:Disconnect()

        a1.ancesteryConnection = nil
    end
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 83; upvalues: SetScreenSize (val)
        return {
            setScreenSize = function(a1_2, a2) -- Line: 85; upvalues: a1 (val), SetScreenSize (upval)
                return a1(SetScreenSize(a1_2, a2))
            end,
        }
    end
)(v1)