-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.getModalPlacement
-- Decompile time: 0.69 ms

local MODAL_POSITION_OFFSET = require(script.Parent.MODAL_POSITION_OFFSET)
return function(a1, a2) -- Line: 10; upvalues: MODAL_POSITION_OFFSET (val); types: a1: number, a2: boolean?
    if a2 then
        return {
            position = UDim2.new(0.5, 0, 0.5, a1 / 2),
            anchorPoint = Vector2.new(0.5, 0.5),
        }
    end

    return {
        position = UDim2.new(0.5, 0, 0, a1 + MODAL_POSITION_OFFSET),
        anchorPoint = Vector2.new(0.5, 0),
    }
end