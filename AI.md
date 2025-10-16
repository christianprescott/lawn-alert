I'm building this project with the assistance of generative AI. This is my first time using LLMs beyond simple web search-like queries. Claude Code has a low entry barrier and the CLI makes it easy to use independent of my editor. The yes/no prompts increase visibility into the tool's actions and inspire confidence.

```sh
docker run --rm -it -v "${PWD}:/rails" node bash -c "cd /rails && npm install -g @anthropic-ai/claude-code && claude"
```

I am attempting to record Claude's output by committing its changes separately from any fixes I make myself. See commit titles. Doing this manually so it's a little fuzzy.

It seemed wise to use a familiar language and framework for this exercise so I can review and evaluate the result.

I am keeping a tight leash on Claude. Reviewing each output and making any fixes before moving on to next task. I am being pretty specific with my instructions, treating it like I would a junior developer. "Add X to the Y controller." This works well and usually produces the expected result. It's really a delight to watch it think and be rewarded with a block of code in the right place.

Really suprising results for UI changes. I would think these would be most complicated of all but it seems to interpret my instructions for UI behaviors well enough (e.g. "place this in the top right") and has more knowledge of the CSS framework's available classes than I ever could.

It often hallucinates versions or API params that simply don't exist. e.g. "How do I fix X problem? Use the --disable-x CLI option." I wonder if there's some instruction I can give it to better verify results using online documentation.

I'm not working with any tests yet. I wonder how Claude interacts with tests present.

I think I'm still thinking pretty small. If I want to test out all the superpowers the influencers describe then I'll have to branch out. Next steps:
Utilize context/memory features better
Allow Claude access to more commands unsupervised
Add tests and ensure Claude abides by them
Use with a new, unfamiliar language
Use on a larger, legacy project
