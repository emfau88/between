# Logic And Scoring

## Status
The logic exists in implementation, but this document stays conceptual where the system is still subject to change.

## Input System
The app collects:
- two names
- optional birthdays
- current concern
- relationship type
- relationship-type-specific questions

Implemented relationship types:
- talking stage
- situationship
- dating
- relationship
- breakup/ex
- crush
- undefined

## Conceptual Dimensions
The system computes base numeric profile values:
- attraction
- emotional alignment
- tension
- trust friction
- future pull
- imbalance

It also computes categorical bands depending on relationship type.

### Crush bands
- visibility
- signal strength
- blockade
- direction

### Talking stage bands
- initiative
- interest quality
- consistency
- blockade
- direction

### Situationship bands
- clarity
- avoidance
- emotional balance
- stay reason
- direction

### Breakup bands
- who ended it
- current contact
- unresolved layer
- emotional stance
- direction

### Relationship bands
- stability
- conflict handling
- closeness
- doubt
- direction

## How Answers Map To Output
High-level pattern:
1. base `SignalProfileGenerator` creates numeric dimensions
2. `CurrentScanDraftFactory` applies relationship-type-specific band mapping
3. `InsightTeaserAssembler` and `TeaserLineGenerators` turn profile + input into copy
4. premium report assembler expands the interpretation into deeper sections

## Output Structure
Free teaser:
- headline
- tension line
- potential line
- locked hook

Premium report:
- core dynamic
- attraction glue
- friction
- hidden imbalance
- timing outlook
- guidance / summary

## Important Constraints
- Non-matching relationship types clear irrelevant bands
- Serialization uses enum `.name` patterns across input/profile/history
- Existing tests cover mapping flows, teaser output behavior, and stale-field clearing

## What Is Still TO BE DEFINED
- long-term stability of numeric scoring formulas
- how much future versions should personalize beyond current templates
- whether model output remains fully deterministic/template-driven or becomes partially adaptive
- whether certain dimensions should have user-visible explanations
