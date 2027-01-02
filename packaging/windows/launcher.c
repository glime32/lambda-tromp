/* lambda-tromp.exe: starts runtime\python.exe -m lambda_tromp with the same arguments. */
#include <windows.h>
#include <stdio.h>
#include <wchar.h>

static BOOL WINAPI leave_ctrl_c_to_python(DWORD event)
{
    return event == CTRL_C_EVENT || event == CTRL_BREAK_EVENT;
}

static const wchar_t *skip_program_name(const wchar_t *line)
{
    if (*line == L'"') {
        line = wcschr(line + 1, L'"');
        return line ? line + 1 : L"";
    }
    while (*line && *line != L' ' && *line != L'\t')
        line++;
    return line;
}

int wmain(void)
{
    static wchar_t dir[32768], command[65536];
    STARTUPINFOW startup = { .cb = sizeof startup };
    PROCESS_INFORMATION child;
    DWORD code = 1, length = GetModuleFileNameW(NULL, dir, 32768);
    wchar_t *slash = wcsrchr(dir, L'\\');

    if (!length || length == 32768 || !slash)
        return 1;
    *slash = 0;
    if (_snwprintf(command, 65535, L"\"%ls\\runtime\\python.exe\" -m lambda_tromp%ls",
                   dir, skip_program_name(GetCommandLineW())) < 0)
        return 1;
    SetConsoleCtrlHandler(leave_ctrl_c_to_python, TRUE);
    if (!CreateProcessW(NULL, command, NULL, NULL, TRUE, 0, NULL, NULL, &startup, &child)) {
        fputws(L"lambda-tromp: the runtime folder must stay next to lambda-tromp.exe\n", stderr);
        return 1;
    }
    WaitForSingleObject(child.hProcess, INFINITE);
    GetExitCodeProcess(child.hProcess, &code);
    return (int)code;
}
