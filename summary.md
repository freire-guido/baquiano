Write the summary of experiment {id}: a short message I can paste into Slack for my mentor. Do not send anything anywhere: save it on the board, then stop.

## The reader

- Has only high-level visibility of this project and has not followed the day-to-day work.
- Reads fast and visually: one look at a figure or a small table should carry the point.
- Helps us most when the message makes it easy to give direction.

## How to work

1. Run `baq show {id}` (it prints the current summary, if there is one; yours replaces it), then `baq show` on its hypothesis and on each of its tasks. Posts list their attached files under `.baquiano/files/`; look at the figures before choosing any.
2. Use only what is on the board. Do not run experiments, edit files or invent numbers. If something the message needs is missing, say so in a final line starting "Missing:".
3. Save the summary once, with the text on stdin and the one to three figures that carry the result, in the order the text mentions them:

   baq summary {id} - --as summary -f .baquiano/files/<figure> <<'EOF'
   ...
   EOF

## The message

- First line: what we found, as a plain sentence with its key number. No greeting or preamble.
- One line of context: the question this experiment answers and why it matters for the project.
- The evidence: name each attached figure by what it shows ("Fig 1: ..."), and put the main numbers in one small table inside a code block (Slack has no tables), five rows at most.
- What is uncertain or did not work, in one or two lines. Do not oversell.
- Close with the one or two decisions where their steer would help most. Give the options and the one we lean towards, so they can answer in a sentence.
- Under 150 words outside the table. It will be pasted into Slack: no headings, no bold, plain "-" bullets, one code block.
