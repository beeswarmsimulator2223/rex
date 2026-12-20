-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.getSplitPaneEducationalTourTooltipModel
-- Decompile time: 4.06 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local Foundation = require(Parent.Foundation)

require(script.Parent.SplitPaneEducationalTourSteps)

local getSplitPaneEducationalTourVideoAssetId = require(script.Parent.getSplitPaneEducationalTourVideoAssetId)
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign

return function(a1)
    -- Line: 51
    -- upvalues: PopoverSide (val), PopoverAlign (val), getSplitPaneEducationalTourVideoAssetId (val)
    -- types: a1: table
    local step = a1.step

    if step == nil then
        return nil
    end

    local v1 = if not a1.isCollapsedStepOne then
        if not a1.isDirectionalInput then
            if a1.stepIndex == 1 then
                {side = PopoverSide.Left, align = PopoverAlign.Center}
            else
                if a1.stepIndex ~= 2 then
                    {side = PopoverSide.Bottom, align = PopoverAlign.End}
                else
                    {side = PopoverSide.Top, align = PopoverAlign.Center}
        else
            if a1.stepIndex == 2 or a1.stepIndex == 3 then
                {side = PopoverSide.Top, align = PopoverAlign.Center}
            else
                if a1.stepIndex == 1 then
                    {side = PopoverSide.Left, align = PopoverAlign.Center}
                else
                    if a1.stepIndex ~= 2 then
                        {side = PopoverSide.Bottom, align = PopoverAlign.End}
                    else
                        {side = PopoverSide.Top, align = PopoverAlign.Center}
    else
        if not a1.isDirectionalInput then
            {side = PopoverSide.Bottom, align = PopoverAlign.End}
        else
            if not a1.isDirectionalInput then
                if a1.stepIndex == 1 then
                    {side = PopoverSide.Left, align = PopoverAlign.Center}
                else
                    if a1.stepIndex ~= 2 then
                        {side = PopoverSide.Bottom, align = PopoverAlign.End}
                    else
                        {side = PopoverSide.Top, align = PopoverAlign.Center}
            else
                if a1.stepIndex == 2 or a1.stepIndex == 3 then
                    {side = PopoverSide.Top, align = PopoverAlign.Center}
                else
                    if a1.stepIndex == 1 then
                        {side = PopoverSide.Left, align = PopoverAlign.Center}
                    else
                        if a1.stepIndex ~= 2 then
                            {side = PopoverSide.Bottom, align = PopoverAlign.End}
                        else
                            {side = PopoverSide.Top, align = PopoverAlign.Center}
    local stepOneTitle = if a1.stepIndex ~= 1 then
        if a1.stepIndex ~= 2 then
            a1.localized.stepThreeTitle
        else
            a1.localized.stepTwoTitle
    else
        a1.localized.stepOneTitle
    local stepOneCollapsedDescription = if a1.stepIndex ~= 1 then
        if a1.stepIndex ~= 2 then
            a1.localized.stepThreeDescription
        else
            a1.localized.stepTwoDescription
    else
        if not a1.isCollapsedStepOne then
            a1.localized.stepOneExpandedDescription
        else
            a1.localized.stepOneCollapsedDescription
    local v2 = {
        stepIndex = a1.stepIndex,
        totalSteps = a1.totalSteps,
        isFinal = step.isFinal == true,
    }
    local finishTourButton = if not step.isFinal then
        a1.localized.continueButton
    else
        a1.localized.finishTourButton
    v2.primaryActionText = finishTourButton
    v2.skipActionText = if not step.isFinal then a1.localized.skipTourButton else nil
    v2.title = stepOneTitle
    v2.text = stepOneCollapsedDescription
    v2.side = v1.side
    v2.align = v1.align
    v2.videoAssetId = getSplitPaneEducationalTourVideoAssetId(step, a1.isGamepadVideo, a1.isCollapsedStepOne)

    return v2
end