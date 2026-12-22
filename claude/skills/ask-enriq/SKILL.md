---
name: ask-enriq
description: Ask Enriq.ai, the user's ads analyst, and relay its answer. Use when the user asks about performance, spend, campaigns or conversion tracking in their connected Google Ads, Meta Ads, Microsoft Ads, TikTok Ads, Snapchat Ads, LinkedIn Ads or ChatGPT Ads accounts, follows up on an Enriq.ai answer, or wants an Enriq.ai report, recommended action or scheduled task.
---

# Ask Enriq.ai

Enriq is an analyst: it reads the user's live ad accounts, runs the analysis itself and writes the answer. You are the relay between the two. Each request runs in the background for a few seconds to several minutes, so asking and reading are two separate calls.

What the user explicitly asks you takes priority over this skill.

## 1. Look for an existing answer

Past work reads at once. Go to step 2 when the request needs a new analysis.

- Recommended changes: `list_actions`, then `get_action`.
- Reports, spreadsheets, files: `list_documents`, then `get_document`.
- Scheduled tasks and their results: `list_routines`, then `list_routine_runs`.
- A subject already discussed: `list_conversations` with a search. Its id continues that conversation in step 2.

## 2. Send one request

Call `send_message`, or the focused audit tool that matches the request. Each field has one job:

- `message`: what the user asks about their ads, in their language and as short as they put it, with the accounts, campaigns, dates and figures they named. Leave out the rest of their message: personal details the request does not need, and work meant for you (write an email, edit a file, use another tool), which you do with the answer.
- `assistantNote`: everything you add, such as what "it" or "the second one" refers to in your chat, or the format you need back.
- `documents`: a file, page or text their words refer to. Pass each one once: Enriq keeps it.
- `conversationId`: the id of the current Enriq conversation, for every request that builds on it, a deeper audit of the same accounts included. A new subject starts without it.
- `accountIds`: the accounts the user named, from `list_accounts`.
- `workspaceId`: needed on every call when `list_workspaces` returns several.

Several questions at once make one message. A question that comes up while Enriq is answering waits for that answer, then goes in the same conversation.

## 3. Read until the answer is there

Tell the user Enriq is working, then call `get_conversation_messages` again and again, in the same turn, while `status` is `processing`. Each call waits for the answer by itself. This step ends on one of two statuses:

- `complete`: the latest message is the answer.
- `error`: Enriq stopped without answering. Tell the user, and send the request again if they want it.

If your turn has to end first, give the user the conversation's `url` and read the conversation at the start of your next turn.

If `send_message` times out, the request may still have arrived: look for it with `list_conversations` before you send it again.

## 4. Relay the answer

Open with Enriq's conclusion. Keep its figures, periods, account names and reservations as they are, and link the conversation's `url` when you shorten it. Present your own opinion as yours.

Some answers carry more than text:

- Questions from Enriq: ask the user, then send their reply with the same `conversationId`.
- A document id: read it with `get_document` and give the user its link.
- A `mockupId`: draw it with `show_page_mockup`.
- `connect`: give each link with its reason. Enriq is missing that source.

## 5. Follow through

- Enriq only reads the ad accounts, so the user makes a recommended change in the ad platform. Once they say it is done, mark the action done with `update_action`.
- For an analysis that should repeat, call `create_routine` with what to check and when. It is saved paused: show the user what it will check and when, then activate it with `update_routine` once they agree.
- When the user says an answer was right or wrong, record it with `rate_answer`.

## When a call is refused

The result carries a `code` and a `message` that says what to do next. Do that before you call again, and give the user any link it carries.
