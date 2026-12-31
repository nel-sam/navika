/// A single skill that a question or a drill can test.
enum TestedAbility {
  // Cases: which word was declined
  caseNominativeNoun('case_nominative_noun'),
  caseNominativeAdjective('case_nominative_adjective'),
  caseNominativePronoun('case_nominative_pronoun'),
  caseGenitiveNoun('case_genitive_noun'),
  caseGenitiveAdjective('case_genitive_adjective'),
  caseGenitivePronoun('case_genitive_pronoun'),
  caseDativeNoun('case_dative_noun'),
  caseDativeAdjective('case_dative_adjective'),
  caseDativePronoun('case_dative_pronoun'),
  caseAccusativeNoun('case_accusative_noun'),
  caseAccusativeAdjective('case_accusative_adjective'),
  caseAccusativePronoun('case_accusative_pronoun'),
  caseVocativeNoun('case_vocative_noun'),
  caseVocativeAdjective('case_vocative_adjective'),
  caseLocativeNoun('case_locative_noun'),
  caseLocativeAdjective('case_locative_adjective'),
  caseLocativePronoun('case_locative_pronoun'),
  caseInstrumentalNoun('case_instrumental_noun'),
  caseInstrumentalAdjective('case_instrumental_adjective'),
  caseInstrumentalPronoun('case_instrumental_pronoun'),

  // Cases: singular or plural
  caseNominativeSingular('case_nominative_singular'),
  caseNominativePlural('case_nominative_plural'),
  caseGenitiveSingular('case_genitive_singular'),
  caseGenitivePlural('case_genitive_plural'),
  caseDativeSingular('case_dative_singular'),
  caseDativePlural('case_dative_plural'),
  caseAccusativeSingular('case_accusative_singular'),
  caseAccusativePlural('case_accusative_plural'),
  caseVocativeSingular('case_vocative_singular'),
  caseVocativePlural('case_vocative_plural'),
  caseLocativeSingular('case_locative_singular'),
  caseLocativePlural('case_locative_plural'),
  caseInstrumentalSingular('case_instrumental_singular'),
  caseInstrumentalPlural('case_instrumental_plural'),

  // Verbs, present (one per person)
  verbPresent1sg('verb_present_1sg'),
  verbPresent2sg('verb_present_2sg'),
  verbPresent3sg('verb_present_3sg'),
  verbPresent1pl('verb_present_1pl'),
  verbPresent2pl('verb_present_2pl'),
  verbPresent3pl('verb_present_3pl'),

  // Verbs, past (one per ending)
  verbPastMasculineSingular('verb_past_masculine_singular'),
  verbPastFeminineSingular('verb_past_feminine_singular'),
  verbPastNeuterSingular('verb_past_neuter_singular'),
  verbPastMasculinePlural('verb_past_masculine_plural'),
  verbPastFemininePlural('verb_past_feminine_plural'),
  verbPastNeuterPlural('verb_past_neuter_plural'),

  // Counting
  countingOne('counting_one'),
  countingTwoToFour('counting_two_to_four'),
  countingFivePlus('counting_five_plus'),

  // Prepositions (one per preposition)
  prepositionKod('preposition_kod'),
  prepositionOd('preposition_od'),
  prepositionIz('preposition_iz'),
  prepositionDo('preposition_do'),
  prepositionBez('preposition_bez'),
  prepositionIza('preposition_iza'),
  prepositionIspred('preposition_ispred'),
  prepositionAfter('preposition_after'),
  prepositionPrema('preposition_prema'),
  prepositionUnatoc('preposition_unatoc'),
  prepositionNasuprot('preposition_nasuprot'),
  prepositionZahvaljujuci('preposition_zahvaljujuci'),
  prepositionUAccusative('preposition_u_accusative'),
  prepositionNaAccusative('preposition_na_accusative'),
  prepositionZa('preposition_za'),
  prepositionKroz('preposition_kroz'),
  prepositionULocative('preposition_u_locative'),
  prepositionNaLocative('preposition_na_locative'),
  prepositionO('preposition_o'),
  prepositionPo('preposition_po'),
  prepositionS('preposition_s'),
  prepositionPod('preposition_pod'),
  prepositionNad('preposition_nad'),
  prepositionMedu('preposition_medu'),

  // Cyrillic
  cyrillicWriting('cyrillic_writing'),

  // Only in Coach questions: verbs
  verbPresentNegative('verb_present_negative'),
  verbPastAuxiliary('verb_past_auxiliary'),
  verbPastNegative('verb_past_negative'),
  verbFuture1sg('verb_future_1sg'),
  verbFuture3pl('verb_future_3pl'),
  verbFutureNegative('verb_future_negative'),
  verbConditional1sg('verb_conditional_1sg'),
  verbImperative2sg('verb_imperative_2sg'),
  verbImperativeNegative('verb_imperative_negative'),
  verbReflexiveSe('verb_reflexive_se'),
  verbModalWithSecondVerb('verb_modal_with_second_verb'),
  verbAspectChoice('verb_aspect_choice'),

  // Only in Coach questions: word order and questions
  cliticOrder('clitic_order'),
  questionLi('question_li'),
  questionWords('question_words'),

  // Only in Coach questions: nouns, adjectives and numbers
  accusativeAnimateMasculine('accusative_animate_masculine'),
  possessiveAgreement('possessive_agreement'),
  demonstrativeAgreement('demonstrative_agreement'),
  adjectiveComparative('adjective_comparative'),
  adjectiveSuperlative('adjective_superlative'),
  ordinalNumbers('ordinal_numbers'),
  relativeKoji('relative_koji');

  const TestedAbility(this.id);

  /// Saved with results, so never change it.
  final String id;
}
