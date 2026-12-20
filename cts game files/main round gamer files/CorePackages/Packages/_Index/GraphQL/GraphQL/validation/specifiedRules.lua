-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.specifiedRules
-- Decompile time: 10.43 ms

local rules = script.Parent.rules
local ExecutableDefinitionsRule_3 = (require(rules.ExecutableDefinitionsRule)).ExecutableDefinitionsRule
local UniqueOperationNamesRule_3 = (require(rules.UniqueOperationNamesRule)).UniqueOperationNamesRule
local LoneAnonymousOperationRule_3 = (require(rules.LoneAnonymousOperationRule)).LoneAnonymousOperationRule
local SingleFieldSubscriptionsRule_3 = (require(rules.SingleFieldSubscriptionsRule)).SingleFieldSubscriptionsRule
local KnownTypeNamesRule = require(rules.KnownTypeNamesRule).KnownTypeNamesRule
local FragmentsOnCompositeTypesRule_3 = (require(rules.FragmentsOnCompositeTypesRule)).FragmentsOnCompositeTypesRule
local VariablesAreInputTypesRule_3 = (require(rules.VariablesAreInputTypesRule)).VariablesAreInputTypesRule
local ScalarLeafsRule_3 = (require(rules.ScalarLeafsRule)).ScalarLeafsRule
local FieldsOnCorrectTypeRule_3 = (require(rules.FieldsOnCorrectTypeRule)).FieldsOnCorrectTypeRule
local UniqueFragmentNamesRule_3 = (require(rules.UniqueFragmentNamesRule)).UniqueFragmentNamesRule
local KnownFragmentNamesRule_3 = (require(rules.KnownFragmentNamesRule)).KnownFragmentNamesRule
local NoUnusedFragmentsRule_3 = (require(rules.NoUnusedFragmentsRule)).NoUnusedFragmentsRule
local PossibleFragmentSpreadsRule_3 = (require(rules.PossibleFragmentSpreadsRule)).PossibleFragmentSpreadsRule
local NoFragmentCyclesRule_3 = (require(rules.NoFragmentCyclesRule)).NoFragmentCyclesRule
local UniqueVariableNamesRule_3 = (require(rules.UniqueVariableNamesRule)).UniqueVariableNamesRule
local NoUndefinedVariablesRule_3 = (require(rules.NoUndefinedVariablesRule)).NoUndefinedVariablesRule
local NoUnusedVariablesRule_3 = (require(rules.NoUnusedVariablesRule)).NoUnusedVariablesRule
local KnownDirectivesRule = require(rules.KnownDirectivesRule).KnownDirectivesRule
local UniqueDirectivesPerLocationRule = require(rules.UniqueDirectivesPerLocationRule).UniqueDirectivesPerLocationRule
local KnownArgumentNamesRule = require(rules.KnownArgumentNamesRule)
local KnownArgumentNamesRule_2 = KnownArgumentNamesRule.KnownArgumentNamesRule
local KnownArgumentNamesOnDirectivesRule = KnownArgumentNamesRule.KnownArgumentNamesOnDirectivesRule
local UniqueArgumentNamesRule = require(rules.UniqueArgumentNamesRule).UniqueArgumentNamesRule
local ValuesOfCorrectTypeRule_3 = (require(rules.ValuesOfCorrectTypeRule)).ValuesOfCorrectTypeRule
local ProvidedRequiredArgumentsRule = require(rules.ProvidedRequiredArgumentsRule)
local ProvidedRequiredArgumentsRule_2 = ProvidedRequiredArgumentsRule.ProvidedRequiredArgumentsRule
local ProvidedRequiredArgumentsOnDirectivesRule = ProvidedRequiredArgumentsRule.ProvidedRequiredArgumentsOnDirectivesRule
local VariablesInAllowedPositionRule_3 = (require(rules.VariablesInAllowedPositionRule)).VariablesInAllowedPositionRule
local OverlappingFieldsCanBeMergedRule_3 = (require(rules.OverlappingFieldsCanBeMergedRule)).OverlappingFieldsCanBeMergedRule
local UniqueInputFieldNamesRule = require(rules.UniqueInputFieldNamesRule).UniqueInputFieldNamesRule

return {
    specifiedRules = {
        ExecutableDefinitionsRule_3,
        UniqueOperationNamesRule_3,
        LoneAnonymousOperationRule_3,
        SingleFieldSubscriptionsRule_3,
        KnownTypeNamesRule,
        FragmentsOnCompositeTypesRule_3,
        VariablesAreInputTypesRule_3,
        ScalarLeafsRule_3,
        FieldsOnCorrectTypeRule_3,
        UniqueFragmentNamesRule_3,
        KnownFragmentNamesRule_3,
        NoUnusedFragmentsRule_3,
        PossibleFragmentSpreadsRule_3,
        NoFragmentCyclesRule_3,
        UniqueVariableNamesRule_3,
        NoUndefinedVariablesRule_3,
        NoUnusedVariablesRule_3,
        KnownDirectivesRule,
        UniqueDirectivesPerLocationRule,
        KnownArgumentNamesRule_2,
        UniqueArgumentNamesRule,
        ValuesOfCorrectTypeRule_3,
        ProvidedRequiredArgumentsRule_2,
        VariablesInAllowedPositionRule_3,
        OverlappingFieldsCanBeMergedRule_3,
        UniqueInputFieldNamesRule,
    },
    specifiedSDLRules = {
        (require(rules.LoneSchemaDefinitionRule)).LoneSchemaDefinitionRule,
        (require(rules.UniqueOperationTypesRule)).UniqueOperationTypesRule,
        (require(rules.UniqueTypeNamesRule)).UniqueTypeNamesRule,
        (require(rules.UniqueEnumValueNamesRule)).UniqueEnumValueNamesRule,
        (require(rules.UniqueFieldDefinitionNamesRule)).UniqueFieldDefinitionNamesRule,
        (require(rules.UniqueDirectiveNamesRule)).UniqueDirectiveNamesRule,
        KnownTypeNamesRule,
        KnownDirectivesRule,
        UniqueDirectivesPerLocationRule,
        (require(rules.PossibleTypeExtensionsRule)).PossibleTypeExtensionsRule,
        KnownArgumentNamesOnDirectivesRule,
        UniqueArgumentNamesRule,
        UniqueInputFieldNamesRule,
        ProvidedRequiredArgumentsOnDirectivesRule,
    },
}