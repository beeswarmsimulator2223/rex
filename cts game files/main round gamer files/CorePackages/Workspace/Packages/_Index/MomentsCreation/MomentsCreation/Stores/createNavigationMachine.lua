-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createNavigationMachine
-- Decompile time: 3.29 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local createSignal = Signals.createSignal
local Gallery = CreationFlowState.Gallery
local Preview = CreationFlowState.Preview
local Music = CreationFlowState.Music
local TextOverlay = CreationFlowState.TextOverlay
local Trimming = CreationFlowState.Trimming
local Description = CreationFlowState.Description
local StickerOverlay = CreationFlowState.StickerOverlay
local Voice = CreationFlowState.Voice
local Reframe = CreationFlowState.Reframe
local u27 = {[Gallery] = {[Preview] = true}}
u27[Preview] = {
    [Gallery] = true,
    [Trimming] = true,
    [Music] = true,
    [TextOverlay] = true,
    [Voice] = true,
    [Description] = true,
    [StickerOverlay] = true,
}
u27[Trimming] = {[Preview] = true}
u27[Music] = {[Preview] = true}
u27[TextOverlay] = {[Preview] = true}
u27[Voice] = {[Preview] = true}
u27[Description] = {[Preview] = true}
u27[StickerOverlay] = {[Preview] = true}

if FFlagMomentsReframeTool then
    u27[Preview][Reframe] = true
    u27[Reframe] = {[Preview] = true}
end

return function(a1) -- Line: 67; upvalues: createSignal (val), Gallery (val), u27 (val)
    local u6, u7 = createSignal(a1 or Gallery)
    return {
        getStep = u6,
        canNavigate = function(a1) -- Line: 70; upvalues: u6 (val), u27 (upval)
            local v1 = u6(false)

            if v1 == a1 then
                return true
            end

            local v2 = u27[v1]
            local v3 = false

            if v2 ~= nil then
                v3 = v2[a1] == true
            end

            return v3
        end,
        navigate = function(a1) -- Line: 79; upvalues: u6 (val), u27 (upval), u7 (val)
            local v1
            local v2 = u6(false)

            if v2 ~= a1 then
                local v3 = u27[v2]
                v1 = false

                if v3 ~= nil then
                    v1 = v3[a1] == true
                end
            else
                v1 = true
            end

            if not v1 then
                return false
            end

            u7(a1)

            return true
        end,
        reset = function(a1) -- Line: 89; upvalues: u7 (val)
            u7(a1)
        end,
    }
end