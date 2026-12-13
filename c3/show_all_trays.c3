import cmd;

// 让所有托盘图标保持显示。Windows 把是否显示托盘图标的设置存在
// HKCU:\Control Panel\NotifyIconSettings 下，每项一个 IsPromoted。
fn int main()
{
	String script = `Get-ChildItem "HKCU:\Control Panel\NotifyIconSettings" -Recurse | ForEach-Object { Set-ItemProperty -Path $_.PSPath -Name IsPromoted -Value 1 }`;
	String[] command_line = {"powershell", "-Command", script};

	String? result = cmd::execute_to_string(tmem, command_line);
	if (try result)
	{
		return 0;
	}
	else
	{
		return 1;
	}
}
