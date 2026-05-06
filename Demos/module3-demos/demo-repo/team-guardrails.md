# Team Guardrails for Gemini CLI Usage

## Security Guidelines

### 1. Environment Variables
- ✅ Always use `.env` files for secrets
- ✅ Add `.env` to `.gitignore`
- ✅ Commit `.env.example` as a template
- ❌ Never commit `.env` files
- ❌ Never hardcode secrets in code

### 2. File Access Boundaries
- ✅ Allow access to project files only
- ❌ Never expose system files
- ❌ Never expose parent directories
- ✅ Use `.gitignore` to protect sensitive files

### 3. Code Review Requirements
- ✅ Always review agent changes before committing
- ✅ Verify no secrets are exposed
- ✅ Check that tests pass
- ✅ Ensure code follows team standards

### 4. Quota Management
- ✅ Monitor usage with `/stats` command
- ✅ Set up quota alerts if available
- ✅ Use efficient prompts to reduce token usage
- ✅ Share quota information with team

### 5. Logging and Privacy
- ✅ Understand what gets logged
- ✅ Don't expose user data
- ✅ Don't expose production credentials
- ✅ Review logs periodically

## Checklist Before Using Gemini CLI

- [ ] `.env` file is in `.gitignore`
- [ ] No secrets in code files
- [ ] Sensitive files are protected
- [ ] Team knows quota limits
- [ ] Review process is established

## Emergency Procedures

If secrets are accidentally exposed:
1. Rotate all exposed credentials immediately
2. Review git history for accidental commits
3. Update `.gitignore` if needed
4. Inform team members
5. Document the incident

