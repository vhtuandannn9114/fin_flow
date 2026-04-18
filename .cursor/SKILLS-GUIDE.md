# How Skills Work in Cursor

## ⚠️ Important: Skills vs Rules

**In Cursor, skills don't auto-activate like in Claude Code.** Here's how they work:

### Rules (Auto-active) ✅
Files in `.cursor/rules/` are **automatically loaded** by Cursor:
- `dart-coding-style.md`
- `dart-patterns.md`
- `dart-security.md`
- etc.

Cursor follows these rules without being told.

### Skills (Manual reference) 📖
Files in `.cursor/skills/` are **knowledge bases** that Cursor references when needed.

---

## 🎯 How to Activate Skills

### Method 1: Via .cursorrules (Automatic)

The `.cursorrules` file tells Cursor to consult skills. It works like:

```
User asks: "How do I implement authentication?"

Cursor (internally):
1. Checks .cursorrules
2. Sees instruction to read flutter-dart skill
3. Reads .cursor/skills/flutter-dart/SKILL.md
4. Applies patterns from skill
5. Responds with architecture guidance
```

**You don't need to do anything** — the `.cursorrules` file handles this automatically.

### Method 2: Explicit Reference in Prompts

Each prompt in `.cursor/prompts/` already references skills:

```markdown
## Reference

Consult `.cursor/skills/flutter-dart/SKILL.md` for patterns.
```

When you use `@flutter-feature`, Cursor automatically reads the skill.

### Method 3: Direct Request (Manual)

You can explicitly tell Cursor to use a skill:

```
User: "Using the flutter-dart skill, show me how to implement Bloc"

Cursor: [Reads .cursor/skills/flutter-dart/SKILL.md]
        [Extracts Bloc patterns]
        [Provides answer based on skill]
```

---

## 🔍 Verification: Is It Working?

### Test 1: Ask Architecture Question

```
You: "How should I structure a Flutter feature?"

Expected: Cursor should mention:
- Feature-first structure
- Domain/Data/Presentation layers
- Clean architecture

This means it read the skill! ✅
```

### Test 2: Check Response Source

When Cursor answers Flutter questions, it should mention patterns that match the skill content (Bloc, Riverpod, Repository pattern, etc.)

### Test 3: Prompts

```
You: @flutter-feature

Expected: Cursor follows the step-by-step process from the prompt,
which references the skill for patterns.
```

---

## 📝 How It All Connects

```
┌─────────────────┐
│  .cursorrules   │ ← Main entry point (auto-loaded)
└────────┬────────┘
         │
         ├──→ Tells Cursor to read skills when needed
         │
         ├──→ Loads rules from .cursor/rules/
         │
         └──→ References prompts in .cursor/prompts/
                    │
                    └──→ Prompts reference skills
                              │
                              └──→ .cursor/skills/flutter-dart/SKILL.md
```

**Flow:**
1. Cursor loads `.cursorrules` automatically
2. `.cursorrules` tells Cursor about skills
3. When you ask a Flutter question, Cursor consults the skill
4. OR when you use a prompt like `@flutter-feature`, the prompt tells Cursor to read the skill

---

## 🛠️ Customizing Skill Activation

### Make Skills More Prominent

Edit `.cursorrules` to be more explicit:

```markdown
## IMPORTANT: Always Read Skills

Before answering ANY Flutter/Dart question:
1. Read `.cursor/skills/flutter-dart/SKILL.md`
2. Apply patterns from the skill
3. Reference the skill in your answer

Example: "According to the flutter-dart skill, here's how..."
```

### Add Skill Triggers

In `.cursorrules`, add specific triggers:

```markdown
When user mentions:
- "authentication", "login" → Read skill for Bloc + Repository pattern
- "state management" → Read skill for Bloc vs Riverpod
- "testing" → Read skill for test patterns
- "architecture" → Read skill for clean architecture
```

---

## 💡 Best Practices

### For Users

**Do:**
- Use prompts (`@flutter-feature`) — they automatically activate skills
- Ask domain-specific questions — triggers skill consultation
- Trust that `.cursorrules` is working in the background

**Don't:**
- Try to "load" skills manually — they're always available
- Expect magic — skills guide Cursor, but you review output

### For Skill Content

**Skills should be:**
- Detailed and comprehensive
- Well-organized with clear sections
- Referenced in `.cursorrules` or prompts
- Updated when Flutter patterns change

---

## 🔧 Troubleshooting

### "Cursor doesn't seem to use skills"

**Check:**
1. `.cursorrules` exists in project root
2. `.cursor/skills/flutter-dart/SKILL.md` exists
3. Restart Cursor IDE

**Try:**
```
You: "Using the flutter-dart skill, explain state management options"
```

If Cursor responds with Bloc/Riverpod details matching the skill → it's working! ✅

### "Responses don't match skill content"

This can happen if:
- Skill file has errors (check syntax)
- `.cursorrules` doesn't mention the skill
- Question is too general (be specific)

**Solution:**
```
You: "According to .cursor/skills/flutter-dart/SKILL.md, how do I structure features?"
```

Explicitly mentioning the file path forces Cursor to read it.

---

## 📊 Summary

| Component | Auto-active? | Purpose |
|-----------|--------------|---------|
| `.cursorrules` | ✅ Yes | Main config, tells Cursor about skills |
| `.cursor/rules/*.md` | ✅ Yes | Standards applied automatically |
| `.cursor/skills/*.md` | ⚠️ Conditional | Knowledge base, read when referenced |
| `.cursor/prompts/*.md` | ⚠️ On-demand | Workflows, activated with `@` |
| `.cursor/hooks/*.js` | ✅ Yes | Automatic checks on events |

**Bottom line:** Skills ARE active — they just work differently than in Claude Code. The `.cursorrules` file ensures Cursor knows about them and references them appropriately.
