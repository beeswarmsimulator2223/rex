-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PageContainer
-- Decompile time: 7.62 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Otter = InGameMenuDependencies.Otter
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local BlurredModalPortal = require(script.Parent.BlurredModalPortal)
local Pages = require(script.Parent.Pages)
local Constants = require(script.Parent.Parent.Resources.Constants)
local u38 = {}

for k, v in pairs(Pages.pagesByKey) do
    u38[k] = (require(v.component))
end

local withLocalization = require(Parent.Localization.withLocalization)
local v1 = Roact.PureComponent:extend("PageContainer")
v1.validateProps = t.strictInterface({
    currentPage = t.string,
    visible = t.boolean,
    controllerBarHeight = t.number,
    controllerBarCount = t.number,
})

function v1.init(a1, a2) -- Line: 34; upvalues: GuiService (val), Pages (val), Roact (val), Otter (val)
    local v1, v2, v3

    function a1.onContainerRendered(a1_2, a2) -- Line: 35; upvalues: a1 (val), GuiService (upval)
        if a1_2 then
            local v1 = a1.getSelectionParentNameFromKey(a2)
            GuiService:RemoveSelectionGroup(v1)
            GuiService:AddSelectionParent(v1, a1_2)
        end
    end

    function a1.getSelectionParentNameFromKey(a1) -- Line: 43
        return a1 .. "_IGMPageSelectionGroup"
    end

    local v4 = {}
    local u47 = {}
    local v5 = {}
    a1.pagePositions = {}
    a1.pageVisibilities = {}

    for k, v in pairs(Pages.pagesByKey) do
        v2, v3 = Roact.createBinding(if a2.currentPage ~= k then 0 else 1)
        v4[k] = v2
        u47[k] = v3
        v5[k] = v1
        a1.pagePositions[k] = (v4[k]:map(function(a1) -- Line: 55
            return UDim2.new(a1 - 1, 0, 0, 0)
        end))
        a1.pageVisibilities[k] = (v4[k]:map(function(a1) -- Line: 60
            if a1 ~= 0 and a1 ~= 1.25 then
                return true
            end

            return false
        end))
    end

    a1.pageMotor = Otter.createGroupMotor(v5)
    a1.pageMotor:onStep(function(a1) -- Line: 69; upvalues: u47 (val)
        for k, v in pairs(a1) do
            u47[k](v)
        end
    end)
end

function v1.render(a1)
    -- Line: 76
    -- upvalues: Pages (val), withLocalization (val), Roact (val), u38 (val), BlurredModalPortal (val), Constants (val)
    local v1
    local v2 = {}

    for k, v in pairs(Pages.pagesByKey) do
        local u51 = a1.pageVisibilities[k]
        v1 = withLocalization({title = v.title})
        v2[k] = (v1(function(a1_2)
            -- Line: 84
            -- upvalues: v (val), Roact (upval), a1 (val), k (val), u51 (val), u38 (upval), BlurredModalPortal (upval)
            if v.isModal then
                return Roact.createElement(
                    BlurredModalPortal,
                    {Enabled = a1.props.currentPage == k},
                    {
                        ModalPageContent = Roact.createElement(
                            u38[k],
                            {pageTitle = a1_2.title}
                        ),
                    }
                )
            end

            local createElement = Roact.createElement
            local v1 = {
                Size = UDim2.new(1, 0, 1, 0),
                Position = a1.pagePositions[k],
                BackgroundTransparency = 1,
                ZIndex = v.navigationDepth,
                Visible = u51,
            }

            v1[Roact.Ref] = function(a1_2) -- Line: 92; upvalues: a1 (upval), k (upval)
                a1.onContainerRendered(a1_2, k)
            end

            local v2 = {}
            local createElement_2 = Roact.createElement
            local v3 = u38[k]
            local v4 = {}
            local title = v.title and a1_2.title
            v4.pageTitle = title
            v2.Page = createElement_2(v3, v4)

            return createElement("Frame", v1, v2)
        end))
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(0, 400, 1, 0 < a1.props.controllerBarCount and -1 * Constants.ControllerBarHeight or nil),
            Position = UDim2.new(0, 64, 0, 0),
            Visible = a1.props.visible,
        },
        v2
    )
end

function v1.didUpdate(a1, a2, a3) -- Line: 122; upvalues: Pages (val), Otter (val)
    local currentPage = a2.currentPage
    local currentPage_2 = a1.props.currentPage

    if currentPage == currentPage_2 then
        return
    end

    local isModal = Pages.pagesByKey[currentPage_2].isModal
    local isModal_2 = Pages.pagesByKey[currentPage].isModal

    if not isModal and not isModal_2 then
        local v1

        if not (Pages.pagesByKey[currentPage].navigationDepth
            < Pages.pagesByKey[currentPage_2].navigationDepth) then
            if Pages.pagesByKey[currentPage].navigationDepth
                ~= Pages.pagesByKey[currentPage_2].navigationDepth then
                local v2 = {}
                local parentPage = currentPage

                while parentPage ~= nil do
                    if parentPage == currentPage_2 then
                        break
                    end

                    v2[parentPage] = (Otter.spring(
                        0,
                        {frequency = 3.5}
                    ))
                    parentPage = Pages.pagesByKey[parentPage].parentPage
                end

                a1.pageMotor:setGoal(v2)
            else
                local pageMotor_2 = a1.pageMotor
                v1 = {}
                v1[currentPage] = (Otter.spring(
                    0,
                    {frequency = 2.5}
                ))

                pageMotor_2:setGoal(v1)
            end
        elseif not isModal then
            local pageMotor = a1.pageMotor
            v1 = {}
            v1[currentPage] = (Otter.spring(
                1.25,
                {frequency = 2.5}
            ))

            pageMotor:setGoal(v1)
        end

        local pageMotor_3 = a1.pageMotor
        v1 = {}
        v1[currentPage_2] = (Otter.spring(
            1,
            {frequency = 2.5}
        ))

        pageMotor_3:setGoal(v1)
    end
end

function v1.willUnmount(a1) -- Line: 165; upvalues: Pages (val), GuiService (val)
    for k, v in pairs(Pages.pagesByKey) do
        if not v.isModal then
            GuiService:RemoveSelectionGroup((a1.getSelectionParentNameFromKey(k)))
        end
    end
end

return RoactRodux.UNSTABLE_connect2(function(a1) -- Line: 174
    return {
        currentPage = a1.menuPage,
        visible = a1.isMenuOpen,
        controllerBarHeight = a1.controllerBarHeight,
        controllerBarCount = a1.controllerBarCount,
    }
end)(v1)