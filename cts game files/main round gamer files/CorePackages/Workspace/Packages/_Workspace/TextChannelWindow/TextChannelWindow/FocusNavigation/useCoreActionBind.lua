-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.FocusNavigation.useCoreActionBind
-- Decompile time: 4.64 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
local React = require(Parent.React)

require(script.Parent.SelectionInputs)

local u19 = 0

return function(a1) -- Line: 35; upvalues: ContextActionService (val), React (val), u19 (ref); types: a1: table
    local contextActionService = a1.contextActionService

    if not contextActionService then
        contextActionService = ContextActionService
    end

    local v1 = React.useRef(nil)

    if v1.current == nil then
        u19 = u19 + 1
        v1.current = u19
    end

    local u19_2 = a1.actionNamePrefix .. "_" .. tostring(v1.current)
    local enabled = a1.enabled
    local active = a1.active
    local inputs = a1.inputs
    local onAction = a1.onAction
    local shouldBind = a1.shouldBind
    local rebindSignal = a1.rebindSignal
    local v2 = {
        enabled,
        active,
        inputs,
        onAction,
        shouldBind,
        rebindSignal,
        contextActionService,
        u19_2,
    }

    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: enabled (val), active (val), onAction (val), shouldBind (val), contextActionService (val)
            -- upvalues: u19_2 (val), inputs (val), rebindSignal (val)
            if enabled and active then
                local function handler(a1, a2) -- Line: 58; upvalues: onAction (upval); types: a1: string
                    return onAction(a2)
                end

                local u30 = nil

                if not shouldBind then
                    contextActionService:BindCoreAction(u19_2, handler, false, (table.unpack(inputs)))
                else
                    if not shouldBind() then
                        contextActionService:UnbindCoreAction(u19_2)
                    else
                        contextActionService:BindCoreAction(u19_2, handler, false, (table.unpack(inputs)))
                    end

                    if rebindSignal then
                        u30 = rebindSignal:Connect(function()
                            -- Line: 64
                            -- upvalues: shouldBind (upval), contextActionService (upval), u19_2 (upval), handler (val)
                            -- upvalues: inputs (upval)
                            if shouldBind() then
                                contextActionService:BindCoreAction(u19_2, handler, false, (table.unpack(inputs)))
                                return
                            end

                            contextActionService:UnbindCoreAction(u19_2)
                        end)
                    end
                end

                return function() -- Line: 79; upvalues: u30 (ref), contextActionService (upval), u19_2 (upval)
                    if u30 then
                        u30:Disconnect()
                    end

                    contextActionService:UnbindCoreAction(u19_2)
                end
            end
        end,
        v2
    )
end