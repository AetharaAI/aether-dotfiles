# AI Communication

## Purpose
Use this file to write prompts and instructions that are clear, bounded, and easy to verify.

## Core Rules
- State the objective first.
- Give only the context needed to do the job.
- Define constraints explicitly.
- Specify the output shape you want.
- Ask for assumptions when context is incomplete.
- Prefer concrete nouns, dates, counts, and examples over vague language.

## Operator Prompt Pattern
- Goal: What needs to happen.
- Context: What the model needs to know.
- Constraints: Scope, limits, tools, style, or forbidden actions.
- Output: Format, sections, or deliverable.
- Check: What success or failure looks like.

## High-Value Moves
- Name the audience.
- Name the environment.
- Name the exact file, system, or object in scope.
- Separate facts from guesses.
- Ask for tradeoffs when more than one approach is valid.
- Ask for verification, not confidence.

## Failure Patterns To Avoid
- "Help with this."
- "Make it better."
- "Do whatever you think."
- Missing scope boundaries.
- Missing success criteria.
- Mixing multiple unrelated asks in one prompt.

## Daily Use
1. Write the task in one sentence.
2. Add only the context the model cannot infer safely.
3. Add the constraints that matter.
4. Define the output you want back.
5. Check whether the request is testable before sending it.
