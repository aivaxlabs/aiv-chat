using Photino.NET;

namespace AivChat
{
    internal class Program
    {
        [STAThread]
        static void Main(string[] args)
        {
            PhotinoWindow window = new PhotinoWindow
            {
                UseOsDefaultSize = false,
                Size = new System.Drawing.Size(790, 815),
                Centered = true,
                DevToolsEnabled = true,
                ContextMenuEnabled = true,
                FileSystemAccessEnabled = false,
                GrantBrowserPermissions = true,
                Title = "AivChat",
                IconFile = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "assets", "aivchat.ico")
            };

            window.Load("https://console.aivax.net/miniapp");
            window.WaitForClose();
        }
    }
}
