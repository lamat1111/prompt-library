# 🌐 Setting Up Shared Prompt Library

Your prompt library has been moved to `D:\.prompt-library\` for multi-user access!

## ✅ What's Done:

1. ✅ Code modified to support `PROMPT_LIBRARY_PATH` environment variable
2. ✅ CLI rebuilt and reinstalled globally
3. ✅ Library moved to `D:\.prompt-library\`
4. ✅ All 14 prompts copied

---

## 🚀 Next Step: Set Environment Variable

Choose **ONE** of these options:

### **Option 1: System-Wide (All Users)** ⭐ Recommended

Run this PowerShell script **as Administrator**:

```powershell
# Right-click PowerShell → Run as Administrator
cd D:\GitHub\prompt-library
.\set-env-system.ps1
```

**Benefits:**
- ✅ Works for ALL users on the machine
- ✅ Everyone shares the same prompt library
- ✅ Central management

---

### **Option 2: Current User Only**

Run this PowerShell script (no admin needed):

```powershell
cd D:\GitHub\prompt-library
.\set-env-user.ps1
```

**Benefits:**
- ✅ No admin rights needed
- ⚠️ Only works for your user account
- ⚠️ Other users need to run this script too

---

## 🔄 After Setting Environment Variable:

**IMPORTANT:** Restart your terminal/PowerShell!

Then verify:

```powershell
# Check the variable is set
echo $env:PROMPT_LIBRARY_PATH
# Should show: D:\.prompt-library

# Test the CLI
prompt-library-cli prompt list
# Should show all 14 prompts
```

---

## 📁 Final Structure:

```
D:\.prompt-library\              ← Shared location
├── prompts\                     ← 14 prompts
│   ├── git_commit_message_agent/
│   ├── software_dev_expert_agent/
│   └── ... (12 more)
├── fragments\                   ← Reusable snippets
└── .config\
    ├── config.json
    └── prompts.sqlite           ← Database

D:\GitHub\prompt-library\        ← Source code (keep for updates)
├── src\
├── set-env-system.ps1          ← Run this!
└── set-env-user.ps1            ← Or this!
```

---

## 🎯 Usage After Setup:

From **any** directory, **any** user:

```powershell
prompt-library-cli menu
prompt-library-cli prompt list
prompt-library-cli execute -p software_dev_expert_agent
```

---

## 🔧 Troubleshooting:

### CLI still uses old location?
- Make sure you **restarted** your terminal
- Check: `echo $env:PROMPT_LIBRARY_PATH`
- Should show: `D:\.prompt-library`

### Permission denied on D:\.prompt-library?
- Ensure all users have read/write access to `D:\.prompt-library\`
- Right-click folder → Properties → Security → Edit

### Want to change location later?
- Just set `PROMPT_LIBRARY_PATH` to a different path
- Move the library contents there
- No rebuild needed!

---

## 🗑️ Optional: Clean Up Old Location

Once confirmed working, you can delete:
```powershell
Remove-Item -Recurse "C:\Users\Niccolò Angeli\.prompt-library"
```

---

## 📝 Summary:

1. ✅ Library is at `D:\.prompt-library\`
2. ⏭️ **Run:** `.\set-env-system.ps1` (as Admin) OR `.\set-env-user.ps1`
3. 🔄 **Restart** your terminal
4. ✅ **Test:** `prompt-library-cli prompt list`
5. 🎉 **Done!** Works for all users from any directory!
