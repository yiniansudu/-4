using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Text;

internal static class StartGame
{
    private const string StableGameFile = "game-f8cb5205db64823b.swf";
    private const string ExplorerGameFile = "game-a8094f3a99e03941.swf";
    private const string RuntimeRoot = @"D:\Codex\Tools\AIR-Runtime-30.0.0.107";

    [STAThread]
    private static void Main(string[] args)
    {
        Console.OutputEncoding = new UTF8Encoding(false);
        Console.Title = "造梦西游4独立开发版启动器";
        string projectRoot = AppDomain.CurrentDomain.BaseDirectory;
        string appRoot = Path.Combine(projectRoot, "造梦西游4");
        string selection = args.Length == 0 ? "explore" : args[0].ToLowerInvariant();
        string gameFile = selection == "stable" ? StableGameFile : ExplorerGameFile;
        string versionLabel = selection == "stable" ? "正式版" : "探索版";

        try
        {
            Console.WriteLine("正在启动造梦西游4" + versionLabel + "：" + gameFile);
            if (args.Length > 1 || (selection != "stable" && selection != "explore"))
            {
                throw new InvalidOperationException("用法：Start-Game.exe [explore|stable]，默认启动探索版。");
            }

            string adlPath = Path.Combine(RuntimeRoot, "bin", "adl.exe");
            string runtimePath = Path.Combine(RuntimeRoot, "runtime");
            string descriptorPath = Path.Combine(appRoot, "ZaomengDev.xml");
            string gamePath = Path.Combine(appRoot, gameFile);
            string sessionsPath = Path.Combine(appRoot, "sessions");
            string savePath = Path.Combine(appRoot, "test-data");

            string[] requiredPaths =
            {
                adlPath,
                runtimePath,
                descriptorPath,
                gamePath,
                Path.Combine(appRoot, "launcher.swf"),
                Path.Combine(appRoot, "config"),
                Path.Combine(appRoot, "assets")
            };

            foreach (string path in requiredPaths)
            {
                if (!File.Exists(path) && !Directory.Exists(path))
                {
                    throw new FileNotFoundException("缺少游戏或 AIR 运行文件。", path);
                }
            }

            Directory.CreateDirectory(sessionsPath);
            Directory.CreateDirectory(savePath);
            string sessionName = "run-" + Guid.NewGuid().ToString("N").Substring(0, 12);
            string sessionPath = Path.Combine(sessionsPath, sessionName);
            Directory.CreateDirectory(sessionPath);
            Console.WriteLine("会话记录目录：" + sessionPath);

            string[] childArguments =
            {
                "-runtime", runtimePath,
                "-nodebug",
                descriptorPath,
                appRoot,
                "--",
                sessionName,
                gameFile,
                "play",
                "[]"
            };

            ProcessStartInfo startInfo = new ProcessStartInfo();
            startInfo.FileName = adlPath;
            startInfo.Arguments = JoinArguments(childArguments);
            startInfo.WorkingDirectory = appRoot;
            startInfo.UseShellExecute = false;

            using (Process process = Process.Start(startInfo))
            {
                if (process == null)
                {
                    throw new InvalidOperationException("Windows 未能启动 AIR 运行器。");
                }

                Console.WriteLine("AIR 运行器已启动。游戏运行期间请保留此窗口。等待游戏退出……");
                process.WaitForExit();
                if (process.ExitCode != 0)
                {
                    throw new InvalidOperationException(
                        "AIR 运行器退出码为 " + process.ExitCode +
                        "。本次会话记录：" + sessionPath);
                }
            }

            Console.WriteLine("游戏已退出。按 Enter 关闭此窗口。");
            Console.ReadLine();
        }
        catch (Exception error)
        {
            Console.Error.WriteLine();
            Console.Error.WriteLine("启动失败：" + error.Message);
            Console.WriteLine("按 Enter 关闭此窗口。");
            Console.ReadLine();
        }
    }

    private static string JoinArguments(IEnumerable<string> arguments)
    {
        StringBuilder result = new StringBuilder();
        foreach (string argument in arguments)
        {
            if (result.Length > 0)
            {
                result.Append(' ');
            }
            result.Append(QuoteArgument(argument));
        }
        return result.ToString();
    }

    private static string QuoteArgument(string value)
    {
        StringBuilder result = new StringBuilder();
        result.Append('"');
        int backslashes = 0;

        foreach (char character in value)
        {
            if (character == '\\')
            {
                backslashes++;
            }
            else if (character == '"')
            {
                result.Append('\\', backslashes * 2 + 1);
                result.Append('"');
                backslashes = 0;
            }
            else
            {
                result.Append('\\', backslashes);
                result.Append(character);
                backslashes = 0;
            }
        }

        result.Append('\\', backslashes * 2);
        result.Append('"');
        return result.ToString();
    }
}
